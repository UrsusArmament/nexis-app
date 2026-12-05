// MeshCore Open TAK - team layer on the map: members, trails, pins, SALUTE
// reports, TAK units, alerts, plus the SOS button and Bloodhound panel.

import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import '../vox/image_message_bubble.dart' show voxRgbToUiImage;
import '../vox/voice_message_bubble.dart';
import '../vox/voice_service.dart';
import '../vox/voice_wire.dart';
import 'map_highlights.dart';
import 'quick_reply_ui.dart';
import 'road_directions.dart';
import 'road_directions_ui.dart';
import 'role_icon_library.dart';
import 'tak/cot.dart';
import 'tak/tak_service.dart';
import 'team_casevac_ui.dart';
import 'team_draw.dart';
import 'team_forms.dart';
import 'team_screen.dart';
import 'team_service.dart';
import 'team_wire.dart';
import 'team_wire_atak.dart';
import 'watch_feed.dart';

// ------------------------------------------------------------------ styling

IconData teamRoleIcon(TeamRole r) => switch (r) {
  TeamRole.member => Icons.person,
  TeamRole.lead => Icons.star,
  TeamRole.medic => Icons.medical_services,
  TeamRole.navigator => Icons.explore,
  TeamRole.comms => Icons.cell_tower,
  TeamRole.driver => Icons.directions_car,
  TeamRole.security => Icons.shield_outlined,
  TeamRole.observer => Icons.visibility,
  TeamRole.command => Icons.account_balance,
  TeamRole.press => Icons.videocam_outlined,
};

/// Role [roleId]'s icon: the team's choice from the icon library, else the
/// role's own (a badge for an added role).
IconData teamRoleIconFor(TeamService team, int roleId) {
  final chosen = roleIconById(team.roleIconId(roleId));
  if (chosen != null) return chosen.icon;
  return roleId < teamFirstAddedRole
      ? teamRoleIcon(TeamRole.fromIndex(roleId))
      : Icons.badge_outlined;
}

IconData markerKindIcon(MarkerKind k) => switch (k) {
  MarkerKind.point => Icons.place,
  MarkerKind.lastKnown => Icons.person_pin_circle,
  MarkerKind.staging => Icons.star,
  MarkerKind.clue => Icons.search,
  MarkerKind.hazard => Icons.warning_amber,
  MarkerKind.landingZone => Icons.flight_land,
  MarkerKind.medical => Icons.add,
  MarkerKind.subjectFound => Icons.emoji_people,
  MarkerKind.water => Icons.water_drop,
  MarkerKind.searched => Icons.check_circle_outline,
  MarkerKind.contact => Icons.gps_fixed,
  MarkerKind.rally => Icons.flag,
  MarkerKind.objective => Icons.diamond,
  MarkerKind.observationPost => Icons.visibility,
};

Color markerKindColor(MarkerKind k) => Color(takMarkerArgb(k));

/// A pin kind's symbol. Casualty is a red cross on white.
Widget markerKindSymbol(MarkerKind k, {double size = 24}) {
  if (k != MarkerKind.medical) {
    return Icon(markerKindIcon(k), size: size, color: markerKindColor(k));
  }
  return Container(
    width: size,
    height: size,
    decoration: const BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
    ),
    child: Icon(
      markerKindIcon(k),
      size: size,
      color: const Color(0xFFD50000),
    ),
  );
}

Color affiliationColor(TeamAffiliation a) => switch (a) {
  TeamAffiliation.hostile => const Color(0xFFE53935),
  TeamAffiliation.unknown => const Color(0xFFFDD835),
  TeamAffiliation.neutral => const Color(0xFF43A047),
  TeamAffiliation.friendly => const Color(0xFF1E88E5),
};

Color urgencyColor(TeamUrgency u) => switch (u) {
  TeamUrgency.critical => const Color(0xFFE53935),
  TeamUrgency.active => const Color(0xFFFDD835),
  TeamUrgency.observed => const Color(0xFF43A047),
  TeamUrgency.other => const Color(0xFF1E88E5),
};

String teamAgo(DateTime t) {
  final d = DateTime.now().difference(t);
  if (d.inSeconds < 60) return '${max(0, d.inSeconds)}s ago';
  if (d.inMinutes < 60) return '${d.inMinutes} min ago';
  if (d.inHours < 24) return '${d.inHours} h ago';
  return '${d.inDays} d ago';
}

/// Envelope for a pin/report attachment, so the voice/photo bubble can fetch
/// and show it.
VoxVoiceEnvelope? teamAttachmentEnvelope(TeamAttachment a) {
  final mode = VoxVoiceMode.fromWireId(a.modeWireId);
  if (mode == null) return null;
  return VoxVoiceEnvelope(
    sessionId: a.sessionId,
    mode: mode,
    totalPackets: a.packets,
    durationSeconds: a.extra,
  );
}

String? _rangeFromMe(TeamService t, double lat, double lon) {
  final f = t.fix;
  if (f == null) return null;
  return teamRangeBearing(
    teamDistanceMeters(f.lat, f.lon, lat, lon),
    teamBearingDeg(f.lat, f.lon, lat, lon),
  );
}

/// Signed 32-bit ARGB (as CoT and the wire carry it) to a Color.
Color _argb(int v) => Color(v & 0xFFFFFFFF);

Widget _label(String text, {Color? color}) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
  decoration: BoxDecoration(
    color: Colors.black.withValues(alpha: 0.65),
    borderRadius: BorderRadius.circular(4),
  ),
  child: Text(
    text,
    maxLines: 1,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(color: color ?? Colors.white, fontSize: 10),
  ),
);

// --------------------------------------------------------------- the layer

/// Polylines and markers for the team. Put it in FlutterMap's children.
class TeamMapLayer extends StatelessWidget {
  const TeamMapLayer({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    // Rebuilt when a new point's highlight runs out (or its time changes).
    listenable: MapHighlights.instance,
    builder: (context, _) => _layer(context),
  );

  /// Pulsing rings under points that appeared in the last few minutes.
  List<Marker> _auras(TeamService team, List<WatchItem> watched) {
    final hl = MapHighlights.instance;
    if (hl.minutes == 0) return const [];
    return [
      for (final p in highlightPointsOf(team, watched))
        if (hl.isNew(p.key, itemTime: p.time))
          Marker(
            point: LatLng(p.lat, p.lon),
            width: 76,
            height: 76,
            child: IgnorePointer(
              child: NewPointAura(
                color: p.argb == null ? newPointAuraColor : Color(p.argb!),
              ),
            ),
          ),
    ];
  }

  Widget _layer(BuildContext context) {
    final team = context.watch<TeamService>();
    final tak = context.watch<TakService>();
    final watch = context.watch<WatchFeedService>();
    final watched = watch.mapItems;
    final shared = team.points;
    final atakShapes = team.atakShapes;
    if (!team.enabled &&
        team.bloodhound == null &&
        tak.entities.isEmpty &&
        watched.isEmpty &&
        team.shapes.isEmpty &&
        shared.isEmpty &&
        atakShapes.isEmpty) {
      return const SizedBox.shrink();
    }
    final shapes = team.shapes;
    final takShapes = [
      for (final e in tak.entities)
        if ((e.event.isShape || e.event.isRoute) &&
            (e.event.linkPoints.isNotEmpty || e.event.isCircle))
          e.event,
    ];
    final nav = team.navRoute;
    final fix = team.fix;
    final hound = team.bloodhound;

    final myTrack = team.showTracks && team.enabled
        ? team.myTrack
        : const <(double, double, DateTime)>[];
    final lines = <Polyline>[
      if (myTrack.length > 1)
        Polyline(
          points: [for (final p in myTrack) LatLng(p.$1, p.$2)],
          color: Color(team.color.argb).withValues(alpha: 0.6),
          strokeWidth: 3,
          pattern: StrokePattern.dotted(spacingFactor: 2),
        ),
      for (final m in team.mapMembers)
        if (team.showTracks && m.trail.length > 1)
          Polyline(
            points: [for (final p in m.trail) LatLng(p.$1, p.$2)],
            color: Color(
              m.position.color.argb,
            ).withValues(alpha: m.freshness == TeamFreshness.live ? 0.7 : 0.3),
            strokeWidth: 3,
          ),
      for (final sh in shapes)
        if (!sh.kind.closed && sh.points.length > 1)
          Polyline(
            points: [for (final p in sh.points) LatLng(p.$1, p.$2)],
            color: Color(sh.color.argb),
            strokeWidth: sh.kind == ShapeKind.route ? 5 : 3,
            borderColor: Colors.black54,
            borderStrokeWidth: sh.kind == ShapeKind.route ? 1.5 : 0,
          ),
      for (final e in takShapes)
        if (!e.isClosedShape && e.linkPoints.length > 1)
          Polyline(
            points: [for (final p in e.linkPoints) LatLng(p.$1, p.$2)],
            color: _takStroke(e),
            strokeWidth: e.isRoute ? 5 : 3,
          ),
      for (final s in atakShapes)
        if (s.kind == TeamShapeKind.polyline)
          Polyline(
            points: [for (final p in s.points) LatLng(p.$1, p.$2)],
            color: _argb(s.strokeArgb).withValues(alpha: 0.9),
            strokeWidth: s.strokeWidth.clamp(2, 8).toDouble(),
          ),
      for (final s in atakShapes)
        if (s.kind == TeamShapeKind.route)
          Polyline(
            points: [for (final p in s.points) LatLng(p.$1, p.$2)],
            color: _argb(s.strokeArgb).withValues(alpha: 0.9),
            strokeWidth: s.strokeWidth.clamp(2, 8).toDouble(),
            pattern: StrokePattern.dashed(segments: const [10, 6]),
          ),
      // A watched report's second position (a drone's operator).
      for (final w in watched)
        if (w.hasSecondPosition)
          Polyline(
            points: [LatLng(w.lat!, w.lon!), LatLng(w.lat2!, w.lon2!)],
            color: Color(w.level.argb).withValues(alpha: 0.8),
            strokeWidth: 2,
            pattern: StrokePattern.dashed(segments: const [8, 6]),
          ),
      // Road directions to Bloodhound's target (road_directions.dart).
      if (team.roadRoute != null)
        Polyline(
          points: [for (final p in team.roadRoute!.shape) LatLng(p.$1, p.$2)],
          color: const Color(0xFF2979FF),
          strokeWidth: 6,
          borderColor: Colors.black54,
          borderStrokeWidth: 1.5,
        ),
      if (hound != null && fix != null && team.roadRoute == null)
        Polyline(
          points: [LatLng(fix.lat, fix.lon), LatLng(hound.lat, hound.lon)],
          color: const Color(0xFFFF6D00),
          strokeWidth: 3,
          pattern: StrokePattern.dashed(segments: const [12, 8]),
        ),
    ];

    final polygons = <Polygon>[
      for (final sh in shapes)
        if (sh.kind.closed &&
            sh.kind != ShapeKind.circle &&
            sh.points.length > 2)
          Polygon(
            points: [for (final p in sh.points) LatLng(p.$1, p.$2)],
            color: Color(sh.color.argb).withValues(alpha: 0.15),
            borderColor: Color(sh.color.argb),
            borderStrokeWidth: sh.isGeofence ? 3 : 2,
            pattern: sh.isGeofence
                ? StrokePattern.dashed(segments: const [14, 8])
                : const StrokePattern.solid(),
          ),
      for (final e in takShapes)
        if (e.isClosedShape && !e.isCircle && e.linkPoints.length > 2)
          Polygon(
            points: [for (final p in e.linkPoints) LatLng(p.$1, p.$2)],
            color: _takStroke(e).withValues(alpha: 0.12),
            borderColor: _takStroke(e),
            borderStrokeWidth: 2,
          ),
      for (final s in atakShapes)
        if ((s.kind == TeamShapeKind.polygon ||
                s.kind == TeamShapeKind.rectangle) &&
            s.points.length > 2)
          Polygon(
            points: [for (final p in s.points) LatLng(p.$1, p.$2)],
            color: s.fillArgb != null
                ? _argb(s.fillArgb!)
                : _argb(s.strokeArgb).withValues(alpha: 0.15),
            borderColor: _argb(s.strokeArgb),
            borderStrokeWidth: s.strokeWidth.clamp(1, 8).toDouble(),
          ),
    ];
    final circles = <CircleMarker>[
      for (final sh in shapes)
        if (sh.kind == ShapeKind.circle && sh.points.isNotEmpty)
          CircleMarker(
            point: LatLng(sh.points.first.$1, sh.points.first.$2),
            radius: sh.radiusM.toDouble(),
            useRadiusInMeter: true,
            color: Color(sh.color.argb).withValues(alpha: 0.15),
            borderColor: Color(sh.color.argb),
            borderStrokeWidth: sh.isGeofence ? 3 : 2,
          ),
      for (final e in takShapes)
        if (e.isCircle)
          CircleMarker(
            point: LatLng(e.lat, e.lon),
            radius: e.ellipseMajor!,
            useRadiusInMeter: true,
            color: _takStroke(e).withValues(alpha: 0.12),
            borderColor: _takStroke(e),
            borderStrokeWidth: 2,
          ),
      for (final s in atakShapes)
        if (s.kind == TeamShapeKind.circle && s.points.isNotEmpty)
          CircleMarker(
            point: LatLng(s.points.first.$1, s.points.first.$2),
            radius: s.radiusM.toDouble(),
            useRadiusInMeter: true,
            color: s.fillArgb != null
                ? _argb(s.fillArgb!)
                : _argb(s.strokeArgb).withValues(alpha: 0.15),
            borderColor: _argb(s.strokeArgb),
            borderStrokeWidth: s.strokeWidth.clamp(1, 8).toDouble(),
          ),
    ];

    final markers = <Marker>[
      // Under everything: rings round what appeared in the last minutes.
      ..._auras(team, watched),
      for (final sh in shapes) ..._shapeMarkers(context, sh, nav),
      // Watch-feed reports and TAK units sit under the mesh team.
      // The one the search lit up last, so it draws over its neighbours.
      for (final w in [
        ...watched.where((w) => w.key != watch.mapFocusKey),
        ...watched.where((w) => w.key == watch.mapFocusKey),
      ]) ...[
        if (w.hasSecondPosition) _watchSecondMarker(context, w),
        _watchMarker(
          context,
          w,
          course: watch.courseOf(w),
          lit: w.key == watch.mapFocusKey,
        ),
      ],
      for (final s in atakShapes)
        if (s.label.isNotEmpty && s.points.isNotEmpty)
          Marker(
            point: LatLng(s.points.first.$1, s.points.first.$2),
            width: 110,
            height: 22,
            child: GestureDetector(
              onTap: () => showSharedShapeSheet(context, s),
              child: Center(child: _label(s.label)),
            ),
          ),
      for (final p in shared) _sharedPointMarker(context, p),
      for (final e in tak.entities) _takMarker(context, e),
      for (final r in team.reports) _reportMarker(context, r),
      for (final c in team.casevacs) _casevacMarker(context, c),
      for (final m in team.markers) _pinMarker(context, team, m),
      for (final m in team.mapMembers) _memberMarker(context, m),
      for (final a in team.activeAlerts)
        if (a.lat != null && a.lon != null)
          Marker(
            point: LatLng(a.lat!, a.lon!),
            width: 120,
            height: 120,
            child: IgnorePointer(child: _AlertPulse(label: a.type.label)),
          ),
      if (fix != null && team.enabled)
        Marker(
          point: LatLng(fix.lat, fix.lon),
          width: 34,
          height: 34,
          child: IgnorePointer(
            child: _SelfDot(
              heading: fix.heading,
              color: Color(team.color.argb),
              sos: team.activeOwnAlert != null,
            ),
          ),
        ),
    ];

    return Stack(
      children: [
        if (polygons.isNotEmpty) PolygonLayer(polygons: polygons),
        if (circles.isNotEmpty) CircleLayer(circles: circles),
        if (lines.isNotEmpty) PolylineLayer(polylines: lines),
        MarkerLayer(markers: markers),
      ],
    );
  }

  static Color _takStroke(CotEvent e) {
    final v = e.strokeArgb ?? e.colorArgb;
    return v == null ? const Color(0xFFFFFFFF) : Color(v & 0xFFFFFFFF);
  }

  /// Label (and route checkpoints) for a shape.
  List<Marker> _shapeMarkers(
    BuildContext context,
    TeamShape sh,
    TeamShape? nav,
  ) {
    if (sh.points.isEmpty) return const [];
    final c = Color(sh.color.argb);
    final (alat, alon) = sh.anchor;
    final navigating = nav != null && nav.key == sh.key;
    return [
      if (sh.kind == ShapeKind.route)
        for (var i = 0; i < sh.points.length; i++)
          Marker(
            point: LatLng(sh.points[i].$1, sh.points[i].$2),
            width: 24,
            height: 24,
            child: GestureDetector(
              onTap: () => showTeamShapeSheet(context, sh),
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  shape: BoxShape.circle,
                  border: Border.all(color: c, width: 2),
                ),
                child: Text(
                  '${i + 1}',
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),
            ),
          ),
      Marker(
        point: LatLng(alat, alon),
        width: 130,
        height: 26,
        alignment: sh.kind == ShapeKind.route
            ? const Alignment(0, -2.2)
            : Alignment.center,
        child: GestureDetector(
          onTap: () => showTeamShapeSheet(context, sh),
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: navigating ? const Color(0xFFFF6D00) : c,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    shapeKindIcon(sh.kind, geofence: sh.isGeofence),
                    size: 12,
                    color: c,
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      sh.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontSize: 10),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ];
  }

  Marker _casevacMarker(BuildContext context, TeamCasevac c) => Marker(
    point: LatLng(c.lat, c.lon),
    width: 120,
    height: 62,
    child: GestureDetector(
      onTap: () => showCasevacSheet(context, c),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: casevacColor(c), width: 3),
            ),
            child: Icon(Icons.local_hospital, color: casevacColor(c), size: 20),
          ),
          const SizedBox(height: 2),
          _label('🚑 ${c.precedenceLabel} ${c.totalPatients}'),
        ],
      ),
    ),
  );

  Marker _sharedPointMarker(BuildContext context, TeamPoint p) {
    final color = switch (p.affiliationLetter) {
      'h' => const Color(0xFFE53935),
      'n' => const Color(0xFF43A047),
      'u' => const Color(0xFFFDD835),
      'f' => const Color(0xFF1E88E5),
      _ => p.argb != null ? _argb(p.argb!) : Colors.white,
    };
    final env = p.attachment == null
        ? null
        : teamAttachmentEnvelope(p.attachment!);
    final unit = p.cotType.startsWith('a-');
    return Marker(
      point: LatLng(p.lat, p.lon),
      width: 110,
      height: env != null && env.isImage ? 116 : 58,
      alignment: Alignment.topCenter,
      child: GestureDetector(
        onTap: () => showSharedPointSheet(context, p),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (env != null && env.isImage)
              _PinThumb(envelope: env, authorKey4: p.authorKey4),
            Transform.rotate(
              angle: unit && p.affiliationLetter == 'h' ? pi / 4 : 0,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: color,
                  border: Border.all(color: Colors.black87, width: 2),
                  shape: unit ? BoxShape.rectangle : BoxShape.circle,
                ),
                child: unit
                    ? null
                    : const Icon(Icons.place, size: 14, color: Colors.black),
              ),
            ),
            const SizedBox(height: 2),
            _label(p.callsign.isEmpty ? 'ATAK point' : p.callsign),
          ],
        ),
      ),
    );
  }

  Marker _memberMarker(BuildContext context, TeamMember m) {
    final p = m.position;
    final color = Color(p.color.argb);
    final fade = switch (m.freshness) {
      TeamFreshness.live => 1.0,
      TeamFreshness.stale => 0.6,
      TeamFreshness.lost => 0.35,
    };
    return Marker(
      point: LatLng(p.lat, p.lon),
      width: 96,
      height: 64,
      child: GestureDetector(
        onTap: () => showTeamMemberSheet(context, m.key4),
        child: Opacity(
          opacity: fade,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 40,
                height: 40,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (p.headingDeg != null)
                      Transform.rotate(
                        angle: p.headingDeg! * pi / 180,
                        child: const Align(
                          alignment: Alignment.topCenter,
                          child: Icon(
                            Icons.navigation,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: p.sosActive ? Colors.red : Colors.black87,
                          width: p.sosActive ? 3 : 2,
                        ),
                      ),
                      child: Icon(
                        teamRoleIconFor(context.read<TeamService>(), p.roleId),
                        size: 16,
                        color: color.computeLuminance() > 0.5
                            ? Colors.black
                            : Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              _label(
                p.relayed ? '${m.callsign} (TAK)' : m.callsign,
                color: m.freshness == TeamFreshness.live
                    ? null
                    : Colors.white70,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Marker _pinMarker(BuildContext context, TeamService team, TeamMarker m) {
    final c = markerKindColor(m.kind);
    final env = m.attachment == null
        ? null
        : teamAttachmentEnvelope(m.attachment!);
    return Marker(
      point: LatLng(m.lat, m.lon),
      width: 110,
      height: env != null && env.isImage ? 120 : 62,
      alignment: Alignment.topCenter,
      child: GestureDetector(
        onTap: () => showTeamPinSheet(context, m),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (env != null && env.isImage)
              _PinThumb(envelope: env, authorKey4: m.authorKey4),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: c, width: 2),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  markerKindSymbol(m.kind, size: 18),
                  if (env != null && !env.isImage)
                    Icon(
                      env.isVideo ? Icons.videocam : Icons.mic,
                      color: Colors.white70,
                      size: 12,
                    ),
                ],
              ),
            ),
            _label(m.label.isEmpty ? m.kind.label : m.label),
          ],
        ),
      ),
    );
  }

  Marker _reportMarker(BuildContext context, TeamReport r) {
    final c = affiliationColor(r.affiliation);
    return Marker(
      point: LatLng(r.lat, r.lon),
      width: 110,
      height: 60,
      child: GestureDetector(
        onTap: () => showTeamReportSheet(context, r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.rotate(
              angle: pi / 4,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: c,
                  border: Border.all(color: urgencyColor(r.urgency), width: 3),
                ),
              ),
            ),
            const SizedBox(height: 4),
            _label(
              r.isGeneral
                  ? '${r.urgency.dot} ${r.text.isEmpty ? 'Report' : r.text}'
                  : '${r.urgency.dot} ${r.countsLabel.isEmpty ? 'SALUTE' : r.countsLabel}',
            ),
          ],
        ),
      ),
    );
  }

  /// The Watch tab, scrolled to this report and highlighted.
  void _openWatch(BuildContext context, WatchItem w) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              TeamScreen(initialTab: 1, watchFocusKey: w.key, fromMap: true),
        ),
      );

  /// A watched report's second position, e.g. a drone's operator.
  Marker _watchSecondMarker(BuildContext context, WatchItem w) => Marker(
    point: LatLng(w.lat2!, w.lon2!),
    width: 110,
    height: 50,
    child: GestureDetector(
      onTap: () => _openWatch(context, w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: Color(w.level.argb), width: 2),
            ),
            child: const Icon(Icons.person, size: 14, color: Colors.black),
          ),
          _label(w.isDrone ? 'Operator' : (w.label2 ?? '')),
        ],
      ),
    ),
  );

  /// [lit]: the report the Watch search sent the map to, ringed and pulsing.
  Marker _watchMarker(
    BuildContext context,
    WatchItem w, {
    double? course,
    bool lit = false,
  }) {
    final c = Color(w.level.argb);
    Widget dot(Widget d, double size) =>
        lit ? WatchFocusRing(size: size, child: d) : d;
    if (w.isDrone) {
      return Marker(
        point: LatLng(w.lat!, w.lon!),
        width: 170,
        height: 54,
        child: GestureDetector(
          onTap: () => _openWatch(context, w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              dot(
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black87, width: 2),
                  ),
                  // Pointing where it is heading, when that is known.
                  child: Transform.rotate(
                    angle: (w.bearing ?? course ?? 0) * pi / 180,
                    child: const Icon(
                      Icons.flight,
                      size: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
                26,
              ),
              _label(w.droneLabel(course)),
            ],
          ),
        ),
      );
    }
    final quake = w.isQuake
        ? (14 + (w.magnitude! - 2).clamp(0, 6) * 4).toDouble()
        : 0.0;
    return Marker(
      point: LatLng(w.lat!, w.lon!),
      width: 140,
      height: w.isQuake ? 64 : 50,
      child: GestureDetector(
        onTap: () => _openWatch(context, w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (w.isQuake)
              // An earthquake: a ringed dot that grows with the magnitude.
              dot(
                Container(
                  width: quake,
                  height: quake,
                  decoration: BoxDecoration(
                    color: c.withValues(alpha: 0.55),
                    shape: BoxShape.circle,
                    border: Border.all(color: c, width: 3),
                  ),
                  child: const Icon(Icons.waves, size: 12, color: Colors.black),
                ),
                quake,
              )
            else
              dot(
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black87, width: 2),
                  ),
                ),
                16,
              ),
            _label(w.mapLabel),
          ],
        ),
      ),
    );
  }

  Marker _takMarker(BuildContext context, TakEntity t) {
    final e = t.event;
    final color = e.colorArgb != null
        ? Color(e.colorArgb! & 0xFFFFFFFF)
        : Color(teamColorFromTakGroup(e.groupName).argb);
    final hostile = e.type.startsWith('a-h');
    return Marker(
      point: LatLng(e.lat, e.lon),
      width: 96,
      height: 56,
      child: GestureDetector(
        onTap: () => showTakEntitySheet(context, t),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                color: hostile ? Colors.red : color,
                border: Border.all(color: Colors.black87, width: 2),
                shape: e.isUnit ? BoxShape.rectangle : BoxShape.circle,
              ),
              child: Icon(
                e.isAlert
                    ? Icons.sos
                    : e.isCasevac
                    ? Icons.local_hospital
                    : e.isRoute
                    ? Icons.route
                    : e.isShape
                    ? Icons.draw
                    : (e.isUnit ? Icons.person : Icons.place),
                size: 14,
                color: Colors.black,
              ),
            ),
            _label('${e.callsign ?? e.uid} · TAK'),
          ],
        ),
      ),
    );
  }
}

class _SelfDot extends StatelessWidget {
  final double? heading;
  final Color color;
  final bool sos;
  const _SelfDot({
    required this.heading,
    required this.color,
    required this.sos,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        if (heading != null)
          Transform.rotate(
            angle: heading! * pi / 180,
            child: const Icon(
              Icons.navigation,
              size: 34,
              color: Color(0x992196F3),
            ),
          ),
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: const Color(0xFF2196F3),
            shape: BoxShape.circle,
            border: Border.all(color: sos ? Colors.red : color, width: 3),
          ),
        ),
      ],
    );
  }
}

/// The ring for a new team point (pins, points, reports); watched reports
/// and teammates ring in their own color.
const Color newPointAuraColor = Color(0xFF00E5FF);

/// A new point's highlight: a ring that swells and fades, over and over.
class NewPointAura extends StatefulWidget {
  final Color color;
  const NewPointAura({super.key, required this.color});
  @override
  State<NewPointAura> createState() => _NewPointAuraState();
}

class _NewPointAuraState extends State<NewPointAura>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.color;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) {
        final v = Curves.easeOut.transform(_c.value);
        return Center(
          child: Container(
            width: 24 + 50 * v,
            height: 24 + 50 * v,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: c.withValues(alpha: 0.28 * (1 - v)),
              border: Border.all(
                color: c.withValues(alpha: 1 - 0.8 * v),
                width: 3,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AlertPulse extends StatefulWidget {
  final String label;
  const _AlertPulse({required this.label});
  @override
  State<_AlertPulse> createState() => _AlertPulseState();
}

class _AlertPulseState extends State<_AlertPulse>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) => Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 40 + 70 * _c.value,
            height: 40 + 70 * _c.value,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.red.withValues(alpha: 0.35 * (1 - _c.value)),
              border: Border.all(color: Colors.red, width: 2),
            ),
          ),
          _label(widget.label, color: Colors.redAccent),
        ],
      ),
    );
  }
}

/// A pin's photo shown on the map once it has been downloaded.
class _PinThumb extends StatefulWidget {
  final VoxVoiceEnvelope envelope;
  final String authorKey4;
  const _PinThumb({required this.envelope, required this.authorKey4});
  @override
  State<_PinThumb> createState() => _PinThumbState();
}

class _PinThumbState extends State<_PinThumb> {
  ui.Image? _img;
  VoxVoiceService? _voice;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final v = context.read<VoxVoiceService>();
    if (v != _voice) {
      _voice?.removeListener(_check);
      _voice = v..addListener(_check);
      final team = context.read<TeamService>();
      unawaited(
        v
            .warmUp(
              widget.envelope,
              sender: v.contactByKeyPrefix(widget.authorKey4),
              channelIndex: team.teamChannel?.index,
            )
            .then((_) => _check()),
      );
    }
  }

  void _check() {
    final v = _voice;
    if (v == null || _img != null || !mounted) return;
    if (v.stateFor(widget.envelope).status != VoxClipStatus.complete) return;
    unawaited(() async {
      final rgb = await v.imageFor(widget.envelope);
      if (rgb == null || !mounted) return;
      final img = await voxRgbToUiImage(rgb);
      if (!mounted) {
        img.dispose();
        return;
      }
      setState(() => _img = img);
    }());
  }

  @override
  void dispose() {
    _voice?.removeListener(_check);
    _img?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final img = _img;
    return Container(
      width: 64,
      height: 52,
      margin: const EdgeInsets.only(bottom: 2),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: img == null
          ? const Icon(Icons.photo_camera, color: Colors.white70, size: 20)
          : RawImage(image: img, fit: BoxFit.cover),
    );
  }
}

// ------------------------------------------------------------------ sheets

Widget _attachmentView(
  BuildContext context,
  TeamAttachment a,
  String authorKey4,
) {
  final env = teamAttachmentEnvelope(a);
  if (env == null) return const SizedBox.shrink();
  final voice = context.read<VoxVoiceService>();
  final team = context.read<TeamService>();
  return VoxVoiceMessageContent(
    envelope: env,
    isOutgoing: authorKey4 == team.selfKey4,
    textColor: Theme.of(context).colorScheme.onSurface,
    sender: voice.contactByKeyPrefix(authorKey4),
    channelIndex: team.teamChannel?.index,
  );
}

Widget _houndButton(BuildContext context, VoidCallback start) =>
    FilledButton.tonalIcon(
      icon: const Icon(Icons.track_changes),
      label: const Text('Bloodhound'),
      onPressed: () {
        start();
        Navigator.pop(context);
      },
    );

Future<void> showTeamMemberSheet(
  BuildContext context,
  String key4,
) => showModalBottomSheet<void>(
  context: context,
  builder: (context) {
    final team = context.watch<TeamService>();
    final m = team.memberByKey(key4);
    if (m == null) return const SizedBox(height: 120);
    final p = m.position;
    final range = p.hasPosition ? _rangeFromMe(team, p.lat, p.lon) : null;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Color(p.color.argb),
                    child: Icon(
                      teamRoleIconFor(team, p.roleId),
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          m.callsign,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          '${team.roleName(p.roleId)} · ${p.color.label} team'
                          '${p.relayed ? ' · via TAK' : ''}',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (p.sosActive)
                const Text(
                  'SOS ACTIVE',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              if (p.status != TeamStatus.none)
                Text('Status: ${p.status.label}'),
              for (final al in team.activeAlerts)
                if (al.senderKey4 == key4)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: QuickReplySection(
                      entries: teamReplyEntries(
                        context,
                        team.repliesFor(
                          teamReplyRefKey(TeamReplyRef.alert, key4, al.alertId),
                        ),
                      ),
                      codes: teamAlertReplies,
                      onPick: (code, arg) => unawaited(
                        team.sendReply(
                          ref: TeamReplyRef.alert,
                          toKey4: key4,
                          refId: al.alertId,
                          code: code,
                          arg: arg,
                        ),
                      ),
                    ),
                  ),
              Text(
                'Heard ${teamAgo(m.heard)}${p.fromRadio ? ' · radio GPS' : ''}',
              ),
              if (range != null) Text('From you: $range'),
              if (p.speedMps != null && p.speedMps! > 0.3)
                Text(
                  'Moving ${(p.speedMps! * 3.6).toStringAsFixed(1)} km/h, '
                  'heading ${p.headingDeg!.round()}°',
                ),
              if (p.altitudeM != null) Text('Altitude ${p.altitudeM} m'),
              if (p.batteryPct != null) Text('Battery ${p.batteryPct}%'),
              if (p.hasPosition)
                Text(
                  '${p.lat.toStringAsFixed(5)}, ${p.lon.toStringAsFixed(5)}'
                  '${p.accuracyM > 0 ? ' ±${p.accuracyM} m' : ''}',
                )
              else
                const Text('No position: no GPS fix or location set'),
              const SizedBox(height: 12),
              if (p.hasPosition)
                _houndButton(context, () => team.houndMember(key4)),
              // Teammates are kept for a day across restarts; one who left
              // the team can go sooner.
              if (m.freshness != TeamFreshness.live)
                TextButton.icon(
                  icon: const Icon(Icons.person_remove_outlined),
                  label: const Text('Remove from the team list'),
                  onPressed: () {
                    Navigator.pop(context);
                    team.forgetMember(key4);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  },
);

Future<void> showTeamPinSheet(
  BuildContext context,
  TeamMarker m,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  builder: (context) {
    final team = context.watch<TeamService>();
    final author =
        team.memberByKey(m.authorKey4)?.callsign ??
        (team.isMine(m) ? 'You' : m.authorKey4.toUpperCase());
    final range = _rangeFromMe(team, m.lat, m.lon);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                markerKindSymbol(m.kind, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    m.label.isEmpty ? m.kind.label : m.label,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            Text('${m.kind.label} · by $author · ${teamAgo(m.time)}'),
            if (range != null) Text('From you: $range'),
            Text('${m.lat.toStringAsFixed(5)}, ${m.lon.toStringAsFixed(5)}'),
            if (m.note.isNotEmpty) ...[const SizedBox(height: 8), Text(m.note)],
            if (m.attachment != null) ...[
              const SizedBox(height: 12),
              _attachmentView(context, m.attachment!, m.authorKey4),
            ],
            const SizedBox(height: 12),
            QuickReplySection(
              entries: teamReplyEntries(
                context,
                team.repliesFor(
                  teamReplyRefKey(TeamReplyRef.pin, m.authorKey4, m.markerId),
                ),
              ),
              codes: teamReportReplies,
              canReply: !team.isMine(m),
              onPick: (code, arg) => unawaited(
                team.sendReply(
                  ref: TeamReplyRef.pin,
                  toKey4: m.authorKey4,
                  refId: m.markerId,
                  code: code,
                  arg: arg,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _houndButton(
                  context,
                  () => team.houndPoint(
                    m.lat,
                    m.lon,
                    m.label.isEmpty ? m.kind.label : m.label,
                  ),
                ),
                if (team.isMine(m))
                  OutlinedButton.icon(
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                    onPressed: () {
                      Navigator.pop(context);
                      showTeamPinEditor(
                        context,
                        lat: m.lat,
                        lon: m.lon,
                        existing: m,
                      );
                    },
                  ),
                OutlinedButton.icon(
                  icon: Icon(
                    team.isMine(m)
                        ? Icons.delete_outline
                        : Icons.visibility_off_outlined,
                  ),
                  label: Text(
                    team.isMine(m) ? 'Delete for team' : 'Hide on my map',
                  ),
                  onPressed: () {
                    unawaited(team.deleteMarker(m));
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  },
);

/// The condensed SALUTE card (also used in lists).
class TeamReportCard extends StatelessWidget {
  final TeamReport report;
  const TeamReportCard({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final r = report;
    final lines = r.condensedLines();
    final t = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: urgencyColor(r.urgency),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(r.urgency.label, style: t.titleMedium),
            const Spacer(),
            if (!r.isGeneral)
              Text(
                r.affiliation.label,
                style: TextStyle(color: affiliationColor(r.affiliation)),
              ),
          ],
        ),
        for (final l in lines.skip(1)) Text(l, style: t.bodyLarge),
      ],
    );
  }
}

Future<void> showTeamReportSheet(
  BuildContext context,
  TeamReport r,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  builder: (context) {
    final team = context.watch<TeamService>();
    final author =
        team.memberByKey(r.authorKey4)?.callsign ??
        (r.authorKey4 == team.selfKey4 ? 'You' : r.authorKey4.toUpperCase());
    final range = _rangeFromMe(team, r.lat, r.lon);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(r.title, style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 6),
            TeamReportCard(report: r),
            const SizedBox(height: 8),
            Text('By $author${range == null ? '' : ' · $range from you'}'),
            if (r.attachment != null) ...[
              const SizedBox(height: 12),
              _attachmentView(context, r.attachment!, r.authorKey4),
            ],
            const SizedBox(height: 12),
            QuickReplySection(
              entries: teamReplyEntries(
                context,
                team.repliesFor(
                  teamReplyRefKey(
                    TeamReplyRef.report,
                    r.authorKey4,
                    r.reportId,
                  ),
                ),
              ),
              codes: teamReportReplies,
              canReply: !team.isMyReport(r),
              onPick: (code, arg) => unawaited(
                team.sendReply(
                  ref: TeamReplyRef.report,
                  toKey4: r.authorKey4,
                  refId: r.reportId,
                  code: code,
                  arg: arg,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                _houndButton(
                  context,
                  () => team.houndPoint(
                    r.lat,
                    r.lon,
                    '${r.title} @${r.placeLabel}',
                  ),
                ),
                OutlinedButton.icon(
                  icon: Icon(
                    team.isMyReport(r)
                        ? Icons.delete_outline
                        : Icons.visibility_off_outlined,
                  ),
                  label: Text(
                    team.isMyReport(r) ? 'Delete for team' : 'Hide on my map',
                  ),
                  onPressed: () {
                    unawaited(team.deleteReport(r));
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  },
);

Future<void> showTakEntitySheet(
  BuildContext context,
  TakEntity t,
) => showModalBottomSheet<void>(
  context: context,
  builder: (context) {
    final team = context.read<TeamService>();
    final e = t.event;
    final range = _rangeFromMe(team, e.lat, e.lon);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                e.callsign ?? e.uid,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                'From TAK · ${e.type}${e.groupRole == null ? '' : ' · ${e.groupRole}'}'
                '${e.groupName == null ? '' : ' · ${e.groupName}'}',
              ),
              Text('Updated ${teamAgo(e.time)}'),
              if (range != null) Text('From you: $range'),
              if (e.emergencyType != null)
                Text(
                  'Alert: ${e.emergencyType}',
                  style: const TextStyle(color: Colors.red),
                ),
              if ((e.remarks ?? '').isNotEmpty) Text(e.remarks!),
              const SizedBox(height: 12),
              _houndButton(
                context,
                () => team.houndPoint(e.lat, e.lon, e.callsign ?? 'TAK'),
              ),
            ],
          ),
        ),
      ),
    );
  },
);

/// Long-press on the map with team mode on.
Future<void> showTeamMapActions(
  BuildContext context,
  LatLng at, {
  required VoidCallback shareMarker,
}) => showModalBottomSheet<void>(
  context: context,
  builder: (context) {
    final team = context.read<TeamService>();
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(team.formatCoord(at.latitude, at.longitude)),
              subtitle: Text(
                _rangeFromMe(team, at.latitude, at.longitude) ?? '',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.add_location_alt),
              title: const Text('Drop tactical pin'),
              onTap: () {
                Navigator.pop(context);
                showTeamPinEditor(context, lat: at.latitude, lon: at.longitude);
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_note),
              title: const Text('Report here'),
              onTap: () {
                Navigator.pop(context);
                showGeneralReportForm(
                  context,
                  lat: at.latitude,
                  lon: at.longitude,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.report_outlined),
              title: const Text('SALUTE report here'),
              onTap: () {
                Navigator.pop(context);
                showSaluteForm(context, lat: at.latitude, lon: at.longitude);
              },
            ),
            ListTile(
              leading: const Icon(Icons.local_hospital, color: casevacRed),
              title: const Text('CASEVAC 9-line here'),
              onTap: () {
                Navigator.pop(context);
                showCasevacForm(context, lat: at.latitude, lon: at.longitude);
              },
            ),
            ListTile(
              leading: const Icon(Icons.track_changes),
              title: const Text('Bloodhound to here'),
              onTap: () {
                team.houndPoint(at.latitude, at.longitude, 'Map point');
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.share_location),
              title: const Text('Share as chat marker'),
              onTap: () {
                Navigator.pop(context);
                shareMarker();
              },
            ),
          ],
        ),
      ),
    );
  },
);

// ---------------------------------------------------------------- overlay

/// SOS button, active-alert banner, Bloodhound readout and team button,
/// drawn over the map.
class TeamMapOverlay extends StatelessWidget {
  const TeamMapOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final team = context.watch<TeamService>();
    // Bloodhound works without a team (a repeater, a watched report): then
    // only its cards show.
    if (!team.enabled && team.bloodhound == null)
      return const SizedBox.shrink();
    final own = team.enabled ? team.activeOwnAlert : null;
    final hound = team.bloodhound;
    final fix = team.fix;
    // Spoken prompts speak the app's language.
    team.voiceWords = roadVoiceWordsOf(context);
    team.voiceLanguage = Localizations.localeOf(context).toLanguageTag();
    // The tactical status and coordinates sit at the bottom centre, clear of
    // the map's control rail (left, from 96 px up) and its buttons (right):
    // in the SOS row when there's room, else just above it.
    Widget? pills;
    if (team.enabled) {
      pills = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StatusPill(team: team),
          if (fix != null) ...[
            const SizedBox(height: 4),
            _CoordPill(team: team, fix: fix),
          ],
        ],
      );
    }
    return Positioned(
      left: 12,
      bottom: 16,
      right: 12,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final inRow = width >= _pillsInRowWidth;
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 76),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (own != null)
                      Material(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                        child: InkWell(
                          onTap: () => _confirmCancel(context, team),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${own.type.label.toUpperCase()} ACTIVE · tap to cancel',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                // Teammates' answers, as they come in.
                                QuickReplyList(
                                  onColor: true,
                                  entries: teamReplyEntries(
                                    context,
                                    team.repliesFor(
                                      teamReplyRefKey(
                                        TeamReplyRef.alert,
                                        team.selfKey4,
                                        own.alertId,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    if (hound != null && team.roadMode != null)
                      RoadDirectionsCard(team: team),
                    if (hound != null)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (fix != null)
                                Transform.rotate(
                                  angle:
                                      (teamBearingDeg(
                                            fix.lat,
                                            fix.lon,
                                            hound.lat,
                                            hound.lon,
                                          ) -
                                          (fix.heading ?? 0)) *
                                      pi /
                                      180,
                                  child: const Icon(
                                    Icons.navigation,
                                    color: Color(0xFFFF6D00),
                                  ),
                                ),
                              const SizedBox(width: 8),
                              Flexible(
                                child: Text(
                                  fix == null
                                      ? '${hound.label}: waiting for your position'
                                      : team.navRoute != null
                                      // A shared route: the next turn, as standalone radios show it.
                                      ? '${hound.label}\n${routeTurnText(context, routeNextTurn(team.navRoute!.points, team.navIndex, fix.lat, fix.lon))}'
                                      : '${hound.label}\n${teamRangeBearing(teamDistanceMeters(fix.lat, fix.lon, hound.lat, hound.lon), teamBearingDeg(fix.lat, fix.lon, hound.lat, hound.lon))}${fix.heading == null ? ' (arrow: north up)' : ''}',
                                ),
                              ),
                              if (team.navRoute != null) ...[
                                RoadVoiceButton(team: team),
                                IconButton(
                                  icon: const Icon(Icons.skip_previous),
                                  tooltip: 'Previous checkpoint',
                                  onPressed: team.navIndex > 0
                                      ? () => team.skipCheckpoint(-1)
                                      : null,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.skip_next),
                                  tooltip: 'Next checkpoint',
                                  onPressed:
                                      team.navIndex <
                                          team.navRoute!.points.length - 1
                                      ? () => team.skipCheckpoint(1)
                                      : null,
                                ),
                              ],
                              if (team.navRoute == null &&
                                  team.roadMode == null)
                                RoadSignButton(
                                  tooltip: context.l10n.road_directions,
                                  onPressed: () =>
                                      showRoadDirectionsSheet(context, team),
                                ),
                              IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: team.stopHound,
                                tooltip: team.navRoute != null
                                    ? 'Stop navigating'
                                    : 'Stop Bloodhound',
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (pills != null && !inRow) ...[
                const SizedBox(height: 6),
                Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: max(0.0, width - 2 * _pillsSideClearance),
                    ),
                    child: pills,
                  ),
                ),
              ],
              if (team.enabled) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    _SosButton(team: team),
                    const SizedBox(width: 10),
                    FloatingActionButton.small(
                      heroTag: 'tak-quick',
                      tooltip: 'Pin, report or status',
                      onPressed: () => _quickActions(context, team),
                      child: const Icon(Icons.add),
                    ),
                    if (pills != null && inRow) ...[
                      const SizedBox(width: 12),
                      Expanded(child: Center(child: pills)),
                      // The map's filter and live-traffic buttons.
                      const SizedBox(width: 76),
                    ],
                  ],
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  /// From this width (the overlay's, inside its 12 px margins) the pills fit
  /// in the SOS row between the SOS and + buttons and the map's buttons.
  static const double _pillsInRowWidth = 560;

  /// Kept clear on each side when the pills sit above the SOS row: the
  /// control rail on the left and the map's buttons on the right.
  static const double _pillsSideClearance = 64;

  Future<void> _quickActions(BuildContext context, TeamService team) {
    final fix = team.fix;
    return showModalBottomSheet<void>(
      context: context,
      builder: (c) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('At my position'),
                subtitle: Text(
                  fix == null
                      ? 'No position yet. Long-press the map to place things there.'
                      : '${fix.lat.toStringAsFixed(5)}, ${fix.lon.toStringAsFixed(5)}'
                            '${fix.source == TeamFixSource.radio ? ' (radio GPS)' : ''}',
                ),
              ),
              ListTile(
                enabled: fix != null,
                leading: const Icon(Icons.add_location_alt),
                title: const Text('Drop tactical pin'),
                onTap: () {
                  Navigator.pop(c);
                  showTeamPinEditor(context, lat: fix!.lat, lon: fix.lon);
                },
              ),
              ListTile(
                enabled: fix != null,
                leading: const Icon(Icons.edit_note),
                title: const Text('Report'),
                onTap: () {
                  Navigator.pop(c);
                  showGeneralReportForm(context, lat: fix!.lat, lon: fix.lon);
                },
              ),
              ListTile(
                enabled: fix != null,
                leading: const Icon(Icons.assignment_outlined),
                title: const Text('SALUTE report'),
                onTap: () {
                  Navigator.pop(c);
                  showSaluteForm(context, lat: fix!.lat, lon: fix.lon);
                },
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final st in TeamStatus.values.skip(1))
                      ChoiceChip(
                        label: Text(st.label),
                        selected: team.status == st,
                        onSelected: (sel) {
                          unawaited(team.setStatus(sel ? st : TeamStatus.none));
                          Navigator.pop(c);
                        },
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}

/// Your position in the chosen format (tap to switch Decimal/DMS/MGRS).
/// A bright ring that pulses out from a map dot: the watched report the
/// Watch search sent the map to.
class WatchFocusRing extends StatefulWidget {
  final double size;
  final Widget child;
  const WatchFocusRing({super.key, required this.size, required this.child});

  @override
  State<WatchFocusRing> createState() => _WatchFocusRingState();
}

class _WatchFocusRingState extends State<WatchFocusRing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    const glow = Color(0xFFFFEB3B);
    return SizedBox(
      width: s,
      height: s,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          IgnorePointer(
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (_, _) {
                final v = _pulse.value;
                final d = s + 10 + 34 * v;
                return OverflowBox(
                  maxWidth: s + 60,
                  maxHeight: s + 60,
                  child: Container(
                    width: d,
                    height: d,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: glow.withValues(alpha: 1 - v),
                        width: 4,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          IgnorePointer(
            child: OverflowBox(
              maxWidth: s + 20,
              maxHeight: s + 20,
              child: Container(
                width: s + 10,
                height: s + 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: glow, width: 3),
                  boxShadow: const [
                    BoxShadow(color: Colors.black54, blurRadius: 6),
                  ],
                ),
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _CoordPill extends StatelessWidget {
  final TeamService team;
  final TeamFix fix;
  const _CoordPill({required this.team, required this.fix});

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.black.withValues(alpha: 0.7),
    borderRadius: BorderRadius.circular(8),
    child: InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => team.setCoordFormat(team.coordFormat.next),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Text(
          [
            team.formatCoord(fix.lat, fix.lon),
            if (fix.accuracy > 0) '±${fix.accuracy.round()} m',
            if (fix.altitude != null && fix.source == TeamFixSource.phone)
              '${fix.altitude!.round()} m',
            if ((fix.speed ?? 0) > 0.5)
              '${(fix.speed! * 3.6).toStringAsFixed(0)} km/h',
          ].join(' · '),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontFeatures: [ui.FontFeature.tabularFigures()],
          ),
        ),
      ),
    ),
  );
}

/// NEXIS: asks before cancelling your own alert, from the red banner or the
/// SOS button.
Future<void> _confirmCancel(BuildContext context, TeamService team) async {
  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('Cancel your alert?'),
      content: const Text('Your team will be told you no longer need help.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: const Text('Keep it'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: const Text('Cancel alert'),
        ),
      ],
    ),
  );
  if (ok == true) await team.cancelAlert();
}

/// Hold for 1.5 s to raise an alert (avoids pocket presses). While your alert
/// is active, a tap cancels it.
class _SosButton extends StatefulWidget {
  final TeamService team;
  const _SosButton({required this.team});
  @override
  State<_SosButton> createState() => _SosButtonState();
}

class _SosButtonState extends State<_SosButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _hold =
      AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1500),
      )..addStatusListener((s) {
        if (s == AnimationStatus.completed) {
          _hold.reset();
          unawaited(_choose());
        }
      });

  Future<void> _choose() async {
    final type = await showModalBottomSheet<TeamAlertType>(
      context: context,
      builder: (c) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const ListTile(title: Text('Send an alert to your team')),
              for (final t in const [
                TeamAlertType.sos,
                TeamAlertType.inContact,
                TeamAlertType.ringTheBell,
              ])
                ListTile(
                  leading: Icon(
                    t == TeamAlertType.sos
                        ? Icons.sos
                        : t == TeamAlertType.inContact
                        ? Icons.warning
                        : Icons.notifications_active,
                    color: Colors.red,
                  ),
                  title: Text(t.label),
                  subtitle: Text(switch (t) {
                    TeamAlertType.sos => 'Emergency: I need help now',
                    TeamAlertType.inContact =>
                      'Encountered a threat or situation',
                    TeamAlertType.ringTheBell =>
                      'All team members: respond / regroup',
                    _ => '',
                  }),
                  onTap: () => Navigator.pop(c, t),
                ),
            ],
          ),
        ),
      ),
    );
    if (type != null) await widget.team.raiseAlert(type);
  }

  @override
  void dispose() {
    _hold.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.team.activeOwnAlert != null;
    return GestureDetector(
      onTapDown: (_) {
        if (!active) _hold.forward(from: 0);
      },
      onTapUp: (_) {
        if (active) {
          _hold.reset();
          unawaited(_confirmCancel(context, widget.team));
        } else if (_hold.isAnimating) {
          _hold.reset();
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(
            const SnackBar(
              content: Text('Hold the SOS button to send an alert'),
            ),
          );
        }
      },
      onTapCancel: () => _hold.reset(),
      child: AnimatedBuilder(
        animation: _hold,
        builder: (_, _) => Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 52,
              height: 52,
              child: CircularProgressIndicator(
                value: _hold.value,
                strokeWidth: 4,
                color: Colors.white,
              ),
            ),
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Text(
                'SOS',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "● Alpha · 3 live · GPS ±4 m". Tap for the Tactical screen.
class _StatusPill extends StatelessWidget {
  final TeamService team;
  const _StatusPill({required this.team});

  @override
  Widget build(BuildContext context) {
    final watch = context.watch<WatchFeedService>();
    final ch = team.teamChannel;
    final live = team.members
        .where((m) => m.freshness == TeamFreshness.live)
        .length;
    final fix = team.fix;
    final ok = team.active;
    final parts = [
      ch?.name ?? 'No team channel',
      '$live live',
      if (fix == null)
        'no GPS'
      else if (fix.source == TeamFixSource.phone)
        'GPS ±${fix.accuracy.round()} m'
      else if (fix.source == TeamFixSource.atak)
        'ATAK'
      else
        'radio GPS',
      if (watch.unseenCount > 0) '${watch.unseenCount} new',
    ];
    return Material(
      color: Colors.black.withValues(alpha: 0.72),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const TeamScreen(fromMap: true),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.circle,
                size: 10,
                color: ok ? Colors.greenAccent : Colors.orangeAccent,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  ok
                      ? parts.join(' · ')
                      : (team.inactiveReason ?? parts.join(' · ')),
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, size: 16, color: Colors.white70),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------- shared ATAK item sheets

Future<void> showSharedPointSheet(BuildContext context, TeamPoint p) =>
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        final team = context.read<TeamService>();
        final author =
            team.memberByKey(p.authorKey4)?.callsign ??
            p.authorKey4.toUpperCase();
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.callsign.isEmpty ? 'ATAK point' : p.callsign,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text('${p.cotType} · shared by $author · ${teamAgo(p.time)}'),
                  Text(
                    '${p.lat.toStringAsFixed(5)}, ${p.lon.toStringAsFixed(5)}'
                    '${p.haeM != null ? ' · ${p.haeM} m' : ''}',
                  ),
                  if (p.remarks.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(p.remarks),
                  ],
                  if (p.attachment != null) ...[
                    const SizedBox(height: 8),
                    _attachmentView(context, p.attachment!, p.authorKey4),
                  ],
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      _houndButton(
                        context,
                        () => team.houndPoint(
                          p.lat,
                          p.lon,
                          p.callsign.isEmpty ? 'ATAK point' : p.callsign,
                        ),
                      ),
                      TextButton.icon(
                        icon: const Icon(Icons.visibility_off),
                        label: const Text('Hide on this phone'),
                        onPressed: () {
                          team.dismissItem(p.key);
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

Future<void> showSharedShapeSheet(BuildContext context, TeamAtakShape s) =>
    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        final team = context.read<TeamService>();
        final author =
            team.memberByKey(s.authorKey4)?.callsign ??
            s.authorKey4.toUpperCase();
        var length = 0.0;
        for (var i = 1; i < s.points.length; i++) {
          length += teamDistanceMeters(
            s.points[i - 1].$1,
            s.points[i - 1].$2,
            s.points[i].$1,
            s.points[i].$2,
          );
        }
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.label.isEmpty ? s.kind.label : s.label,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    [
                      s.kind.label,
                      if (s.kind == TeamShapeKind.circle)
                        'radius ${s.radiusM} m'
                      else
                        '${s.points.length} points',
                      if (length > 0 &&
                          (s.kind == TeamShapeKind.route ||
                              s.kind == TeamShapeKind.polyline))
                        length >= 1000
                            ? '${(length / 1000).toStringAsFixed(1)} km'
                            : '${length.round()} m',
                      'shared by $author',
                      teamAgo(s.time),
                    ].join(' · '),
                  ),
                  if (s.note.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(s.note),
                  ],
                  const SizedBox(height: 12),
                  TextButton.icon(
                    icon: const Icon(Icons.visibility_off),
                    label: const Text('Hide on this phone'),
                    onPressed: () {
                      team.dismissItem(s.key);
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
