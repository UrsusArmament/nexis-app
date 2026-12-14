// MeshCore Open TAK - team awareness: positions, pins and alerts shared on
// one private team channel.

import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../nexis/location_warning.dart';
import '../connector/meshcore_connector.dart';
import '../helpers/reaction_helper.dart';
import '../models/channel.dart';
import '../models/channel_message.dart';
import '../services/image_chunk_transport.dart'
    show parseChannelDataFrame, respCodeChannelDataRecv;
import '../services/notification_service.dart';
import '../services/speech_service.dart';
import 'photo_mosaic_prefs.dart';
import 'road_directions.dart';
import 'road_voice.dart';
import 'team_compat_bridge.dart';
import 'team_coords.dart';
import 'team_wire.dart';
import 'team_wire_atak.dart';

/// One teammate (or this phone), as last heard.
class TeamMember {
  final String key4;
  final TeamPosition position;
  final DateTime heard;
  final List<(double, double, DateTime)> trail;

  /// The channel slot of another team this member was heard on. Null for
  /// members of the active team.
  final int? channelIndex;

  const TeamMember({
    required this.key4,
    required this.position,
    required this.heard,
    this.trail = const [],
    this.channelIndex,
  });

  String get callsign =>
      position.callsign.isEmpty ? key4.toUpperCase() : position.callsign;

  Duration get age => DateTime.now().difference(heard);

  /// ATAK-style freshness: live, stale, or lost. A member who isn't moving
  /// beacons every 2 minutes, so live covers three of those going missing
  /// (a busy mesh loses some) and stale 20 minutes.
  TeamFreshness get freshness => age < teamLiveFor
      ? TeamFreshness.live
      : age < teamStaleFor
      ? TeamFreshness.stale
      : TeamFreshness.lost;
}

enum TeamFreshness { live, stale, lost }

/// How long a teammate counts as live, then stale, after their last beacon
/// (Wadamesh TAK's TeamCore uses the same).
const Duration teamLiveFor = Duration(minutes: 6);
const Duration teamStaleFor = Duration(minutes: 20);

/// Where this phone's position comes from right now.
enum TeamFixSource { none, phone, radio, atak }

class TeamFix {
  final double lat, lon;
  final double? altitude, speed, heading;
  final double accuracy;
  final DateTime time;
  final TeamFixSource source;
  const TeamFix({
    required this.lat,
    required this.lon,
    required this.time,
    required this.source,
    this.altitude,
    this.speed,
    this.heading,
    this.accuracy = 0,
  });
}

/// Someone crossed a geofence.
class TeamGeofenceEvent {
  final DateTime time;
  final String fence;
  final String who;
  final bool entered;
  final double lat, lon;
  const TeamGeofenceEvent({
    required this.time,
    required this.fence,
    required this.who,
    required this.entered,
    required this.lat,
    required this.lon,
  });

  String get headline => '$who ${entered ? 'entered' : 'left'} $fence';
}

class TeamService extends ChangeNotifier implements TeamCompatHost {
  TeamService(this._connector) {
    _sub = _connector.receivedFrames.listen(_onFrame);
    _connector.teamCompatTextInterceptor = compat.onChannelText;
    PhotoMosaicPrefs.ownPosition = () {
      final f = fix;
      return f == null ? null : (f.lat, f.lon);
    };
    _connector.teamChannelHeardObserver = _onChannelHeard;
    _connector.addListener(_onConnectorChanged);
    unawaited(_load());
    _tick = Timer.periodic(const Duration(seconds: 10), (_) => _onTick());
  }

  final MeshCoreConnector _connector;
  late final StreamSubscription<Uint8List> _sub;

  /// MeshCore TEAM users on the team channel (team_compat_bridge.dart).
  late final TeamCompatBridge compat = TeamCompatBridge(this, _connector);
  late final Timer _tick;
  final _rng = Random.secure();

  // ------------------------------------------------------------- settings

  static const _kEnabled = 'team_enabled';
  static const _kChannelIdx = 'team_channel_index';
  static const _kChannelName = 'team_channel_name';
  static const _kChannelId = 'team_channel_id';
  static const _kCallsign = 'team_callsign';
  static const _kRole = 'team_role';
  static const _kColor = 'team_color';
  static const _kShare = 'team_share_position';
  static const _kStatus = 'team_status';
  static const _kRadioGpsOnly = 'nexis_radio_gps_only';
  static const _kMarkers = 'team_markers_v1';
  static const _kCoordFormat = 'team_coord_format';
  static const _kRecordTrack = 'team_record_track';
  static const _kShowTracks = 'team_show_tracks';
  static const _kToolChoices = 'team_tool_choices';
  static const _kMyTrack = 'team_my_track_v1';
  static const _kTrackKeep = 'team_track_keep_min';
  static const _kShownTeams = 'team_shown_channels';
  static const _kTeamColors = 'team_ring_colors';

  bool _enabled = false;
  int? _channelIndex;
  String? _channelName;
  String? _channelId; // the channel's storageId (from its key)
  Channel? _lastTeamChannel; // kept while the radio's channel list reloads
  String _callsign = '';
  int _roleId = 0;
  TeamColor _color = TeamColor.orange;
  bool _sharePosition = true;
  bool _radioGpsOnly = false;
  TeamStatus _status = TeamStatus.none;

  bool get enabled => _enabled;
  @override
  String get callsign =>
      _callsign.isNotEmpty ? _callsign : (_connector.selfName ?? 'Me');
  String get callsignSetting => _callsign;
  int get roleId => _roleId;
  TeamColor get color => _color;
  bool get sharePosition => _sharePosition;

  /// Your position comes only from the radio's GPS, never the phone's
  /// (or ATAK's on this phone).
  bool get radioGpsOnly => _radioGpsOnly;
  TeamStatus get status => _status;

  /// The team channel: the slot it was picked in, while that slot still holds
  /// it (by name, or by its key when renamed); else wherever its key is now
  /// (moved to another slot). While the radio's channel list is reloading it
  /// is the last one found, so beacons and teammates' traffic aren't lost
  /// meanwhile.
  Channel? get teamChannel {
    final i = _channelIndex;
    if (i == null) return null;
    final id = _channelId;
    Channel? found;
    for (final c in _connector.channels) {
      if (c.index == i &&
          ((_channelName != null && c.name == _channelName) ||
              (id != null && c.storageId == id) ||
              (_channelName == null && id == null))) {
        found = c;
        break;
      }
    }
    if (found == null && id != null) {
      for (final c in _connector.channels) {
        if (c.storageId == id) {
          found = c;
          break;
        }
      }
    }
    if (found != null) {
      _adoptChannel(found);
      return found;
    }
    final last = _lastTeamChannel;
    if (last != null &&
        last.index == i &&
        (_connector.isLoadingChannels || _connector.isSyncingChannels)) {
      return last;
    }
    return null;
  }

  /// Follows the team channel to its slot and name now, and learns its key.
  void _adoptChannel(Channel c) {
    _lastTeamChannel = c;
    if (_channelIndex == c.index &&
        _channelName == c.name &&
        _channelId == c.storageId) {
      return;
    }
    _channelIndex = c.index;
    _channelName = c.name;
    _channelId = c.storageId;
    final id = c.storageId;
    unawaited(
      _save((p) {
        p.setInt(_kChannelIdx, c.index);
        p.setString(_kChannelName, c.name);
        if (id != null) p.setString(_kChannelId, id);
      }),
    );
  }

  /// Channels that can be a team channel (private ones; public and hashtag
  /// channels would broadcast positions to strangers).
  List<Channel> get candidateChannels => [
    for (final c in _connector.channels)
      if (c.name.isNotEmpty && c.isPrivateChannel) c,
  ];

  /// Ready to send: enabled, connected, a team channel, channel data support.
  bool get active =>
      _enabled && teamChannel != null && _connector.supportsChannelData;

  String? get inactiveReason {
    if (!_enabled) return 'Team mode is off';
    if (teamChannel == null) return 'Pick a private team channel';
    if (!_connector.isConnected) return 'Radio not connected';
    if (!_connector.supportsChannelData) {
      return 'Radio firmware too old for team data (needs 1.15+)';
    }
    return null;
  }

  Future<void> _load() async {
    try {
      final p = await SharedPreferences.getInstance();
      _enabled = p.getBool(_kEnabled) ?? false;
      _channelIndex = p.getInt(_kChannelIdx);
      _channelName = p.getString(_kChannelName);
      _channelId = p.getString(_kChannelId);
      _callsign = nexisCallsign(p.getString(_kCallsign) ?? '');
      _roleId = (p.getInt(_kRole) ?? 0).clamp(0, teamMaxRoleId);
      for (final b64 in p.getStringList(_kRoles) ?? const <String>[]) {
        final d = TeamRoleDef.tryParse(base64Decode(b64));
        if (d != null) _roleDefs[d.roleId] = d;
      }
      _color = TeamColor.fromIndex(p.getInt(_kColor) ?? TeamColor.orange.index);
      _shownTeams = {
        for (final v in p.getStringList(_kShownTeams) ?? const <String>[])
          if (int.tryParse(v) != null) int.parse(v),
      };
      for (final v in p.getStringList(_kTeamColors) ?? const <String>[]) {
        final parts = v.split(':');
        final ch = parts.length == 2 ? int.tryParse(parts[0]) : null;
        final ci = parts.length == 2 ? int.tryParse(parts[1]) : null;
        if (ch != null && ci != null) _teamColors[ch] = ci;
      }
      _sharePosition = p.getBool(_kShare) ?? true;
      _radioGpsOnly = p.getBool(_kRadioGpsOnly) ?? false;
      _status = TeamStatus.fromIndex(p.getInt(_kStatus) ?? 0);
      _coordFormat = CoordFormat.fromIndex(p.getInt(_kCoordFormat) ?? 0);
      _recordTrack = p.getBool(_kRecordTrack) ?? true;
      _showTracks = p.getBool(_kShowTracks) ?? true;
      _toolChoices = {
        for (final e in p.getStringList(_kToolChoices) ?? const <String>[])
          if (e.contains('='))
            e.substring(0, e.lastIndexOf('=')): e.endsWith('=1'),
      };
      _routingServer = p.getString(_kRoutingServer) ?? '';
      _voice = p.getBool(_kRoadVoice) ?? true;
      _trackKeep = Duration(
        minutes: (p.getInt(_kTrackKeep) ?? 240).clamp(30, 1440),
      );
      _myTrack.addAll(decodeTeamTrack(p.getString(_kMyTrack) ?? ''));
      _pruneMyTrack();
      _loadMembers(p);
      _hidden.addAll(p.getStringList(_kHidden) ?? const <String>[]);
      for (final b64 in p.getStringList(_kMarkers) ?? const <String>[]) {
        final m = TeamMarker.tryParse(base64Decode(b64));
        if (m != null) _markers[m.key] = m;
      }
      for (final b64 in p.getStringList(_kReports) ?? const <String>[]) {
        final r = TeamReport.tryParse(base64Decode(b64));
        if (r != null) _reports[r.key] = r;
      }
      for (final b64 in p.getStringList(_kPoints) ?? const <String>[]) {
        final pt = TeamPoint.tryParse(base64Decode(b64));
        if (pt != null) _points[pt.key] = pt;
      }
      for (final b64 in p.getStringList(_kAtakShapes) ?? const <String>[]) {
        final sh = TeamAtakShape.tryParse(base64Decode(b64));
        if (sh != null) _atakShapes[sh.key] = sh;
      }
      for (final b64 in p.getStringList(_kShapes) ?? const <String>[]) {
        final sh = TeamShape.tryParse(base64Decode(b64));
        if (sh != null) _shapes[sh.key] = sh;
      }
      for (final b64 in p.getStringList(_kCasevacs) ?? const <String>[]) {
        final c = TeamCasevac.tryParse(base64Decode(b64));
        if (c != null) _casevacs[c.key] = c;
      }
    } catch (e) {
      debugPrint('Team settings load failed: $e');
    }
    notifyListeners();
    _updateGps();
  }

  Future<void> _save(void Function(SharedPreferences p) write) async {
    try {
      write(await SharedPreferences.getInstance());
    } catch (_) {}
  }

  /// A team channel and a callsign have been chosen.
  static bool isSetUp(SharedPreferences p) =>
      p.getInt(_kChannelIdx) != null &&
      (p.getString(_kCallsign) ?? '').isNotEmpty;

  Future<void> setRadioGpsOnly(bool value) async {
    _radioGpsOnly = value;
    if (value) {
      _phoneFix = null;
      _gpsProblem = null;
      // Turn the radio's GPS on if it has one that is off.
      if (_connector.currentCustomVars?['gps'] == '0') {
        unawaited(_connector.setCustomVar('gps:1'));
      }
    }
    _forceBeacon = true;
    notifyListeners();
    await _save((p) => p.setBool(_kRadioGpsOnly, value));
    _updateGps();
  }

  Future<void> configure({
    bool? enabled,
    Channel? channel,
    String? callsign,
    int? roleId,
    TeamColor? color,
    bool? sharePosition,
  }) async {
    final identityChanged =
        callsign != null || roleId != null || color != null || channel != null;
    if (enabled != null) _enabled = enabled;
    if (channel != null) {
      _channelIndex = channel.index;
      _channelName = channel.name;
      _channelId = channel.storageId;
      _lastTeamChannel = channel;
    }
    if (callsign != null) _callsign = nexisCallsign(callsign);
    if (roleId != null) _roleId = roleId.clamp(0, teamMaxRoleId);
    if (color != null) _color = color;
    if (sharePosition != null) _sharePosition = sharePosition;
    notifyListeners();
    await _save((p) {
      p.setBool(_kEnabled, _enabled);
      if (_channelIndex != null) p.setInt(_kChannelIdx, _channelIndex!);
      if (_channelName != null) p.setString(_kChannelName, _channelName!);
      if (_channelId != null) p.setString(_kChannelId, _channelId!);
      p.setString(_kCallsign, _callsign);
      p.setInt(_kRole, _roleId);
      p.setInt(_kColor, _color.index);
      p.setBool(_kShare, _sharePosition);
    });
    _updateGps();
    if (identityChanged) _forceBeacon = true;
  }

  // ------------------------------------------------- display preferences

  CoordFormat _coordFormat = CoordFormat.decimal;
  CoordFormat get coordFormat => _coordFormat;

  /// Formats a position in the chosen coordinate format.
  String formatCoord(double lat, double lon) =>
      teamFormatCoord(lat, lon, _coordFormat);

  Future<void> setCoordFormat(CoordFormat f) async {
    _coordFormat = f;
    notifyListeners();
    await _save((p) => p.setInt(_kCoordFormat, f.index));
  }

  // -------------------------------------------------------- track history

  bool _recordTrack = true;
  bool _showTracks = true;
  final List<(double, double, DateTime)> _myTrack = [];
  bool _trackDirty = false;
  DateTime _trackSaved = DateTime.fromMillisecondsSinceEpoch(0);

  /// Record this phone's track while team mode is on.
  bool get recordTrack => _recordTrack;

  /// Draw tracks (mine and teammates') on the map.
  bool get showTracks => _showTracks;

  /// This phone's recorded track, oldest first.
  List<(double, double, DateTime)> get myTrack {
    _pruneMyTrack();
    return List.unmodifiable(_myTrack);
  }

  /// Safety limit; the time window below normally ends a track first.
  static const int _myTrackMax = 2000;

  /// A point is drawn only once the position has moved this far.
  static const double trackMinMoveMeters = 30;

  /// How long track points are kept before the oldest are dropped.
  Duration _trackKeep = const Duration(hours: 4);
  Duration get trackKeep => _trackKeep;

  static const List<Duration> trackKeepChoices = [
    Duration(hours: 1),
    Duration(hours: 2),
    Duration(hours: 4),
    Duration(hours: 8),
    Duration(hours: 12),
    Duration(hours: 24),
  ];

  void _pruneMyTrack() {
    final cutoff = DateTime.now().subtract(_trackKeep);
    _myTrack.removeWhere((p) => p.$3.isBefore(cutoff));
    while (_myTrack.length > _myTrackMax) {
      _myTrack.removeAt(0);
    }
  }

  Future<void> setTrackKeep(Duration d) async {
    _trackKeep = d;
    _pruneMyTrack();
    notifyListeners();
    await _save((p) => p.setInt(_kTrackKeep, d.inMinutes));
  }

  Future<void> setRecordTrack(bool v) async {
    _recordTrack = v;
    notifyListeners();
    await _save((p) => p.setBool(_kRecordTrack, v));
  }

  /// The user's choices on the map's Tools sheet, tool name to shown.
  /// A tool with no choice keeps its default.
  Map<String, bool> _toolChoices = {};
  Map<String, bool> get toolChoices => Map.unmodifiable(_toolChoices);

  Future<void> setToolShown(String tool, bool shown) async {
    _toolChoices[tool] = shown;
    notifyListeners();
    final list = [for (final e in _toolChoices.entries) '${e.key}=${e.value ? 1 : 0}'];
    await _save((p) => p.setStringList(_kToolChoices, list));
  }

  Future<void> setShowTracks(bool v) async {
    _showTracks = v;
    notifyListeners();
    await _save((p) => p.setBool(_kShowTracks, v));
  }

  Future<void> clearMyTrack() async {
    _myTrack.clear();
    notifyListeners();
    await _save((p) => p.remove(_kMyTrack));
  }

  /// Forgets a teammate's trail (and position).
  void clearMemberTrail(String key4) {
    final m = _members[key4];
    if (m == null) return;
    _members[key4] = TeamMember(
      key4: m.key4,
      position: m.position,
      heard: m.heard,
    );
    notifyListeners();
  }

  void _recordSelf() {
    if (!_enabled || !_recordTrack) return;
    final f = fix;
    final wanted = _radioGpsOnly ? TeamFixSource.radio : TeamFixSource.phone;
    if (f == null || f.source != wanted) return;
    if (f.accuracy > 50) return; // too rough to be worth keeping
    final last = _myTrack.isEmpty ? null : _myTrack.last;
    if (last != null &&
        teamDistanceMeters(last.$1, last.$2, f.lat, f.lon) <
            max(trackMinMoveMeters, f.accuracy)) {
      return;
    }
    _myTrack.add((f.lat, f.lon, f.time));
    _pruneMyTrack();
    _trackDirty = true;
    if (DateTime.now().difference(_trackSaved) > const Duration(seconds: 30)) {
      _trackSaved = DateTime.now();
      _trackDirty = false;
      final enc = encodeTeamTrack(_myTrack);
      unawaited(_save((p) => p.setString(_kMyTrack, enc)));
    }
  }

  Future<void> setStatus(TeamStatus s) async {
    _status = s;
    _forceBeacon = true;
    notifyListeners();
    await _save((p) => p.setInt(_kStatus, s.index));
  }

  // ------------------------------------------------ MeshCore TEAM interop

  @override
  int? get teamChannelIndex => _enabled ? teamChannel?.index : null;

  @override
  bool get sharesPosition => _sharePosition && active;

  @override
  ({double lat, double lon})? get compatFix {
    final f = fix;
    return f == null ? null : (lat: f.lat, lon: f.lon);
  }

  @override
  void acceptCompatPosition(TeamPosition p) => _onPosition(p);

  @override
  void forgetCompatMember(String key4) {
    if (_members.remove(key4) != null) {
      _saveMembers(now: true);
      notifyListeners();
    }
  }

  @override
  void compatChanged() => notifyListeners();

  @override
  String get selfKey4 {
    final k = _connector.selfPublicKey;
    if (k == null || k.length < 4) return '00000000';
    return teamKey4Hex(k);
  }

  // ----------------------------------------------------------------- GPS

  StreamSubscription<Position>? _gpsSub;
  Position? _phoneFix;
  String? _gpsProblem;
  DateTime? _gpsRefreshAt;

  /// How long a still phone's last fix stands for its position.
  static const Duration _phoneFixHeldFor = Duration(minutes: 30);

  /// A still phone asks for a fresh fix this often, so its position (and
  /// accuracy) doesn't go stale while it waits for the distance filter.
  static const Duration _gpsRefreshEvery = Duration(minutes: 5);

  void _refreshStillFix() {
    final p = _phoneFix;
    if (_gpsSub == null || p == null) return;
    final now = DateTime.now();
    if (now.difference(p.timestamp) < _gpsRefreshEvery) return;
    final last = _gpsRefreshAt;
    if (last != null && now.difference(last) < _gpsRefreshEvery) return;
    _gpsRefreshAt = now;
    unawaited(() async {
      try {
        final f = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            timeLimit: Duration(seconds: 30),
          ),
        );
        _phoneFix = f;
        _onSelfMoved();
        notifyListeners();
      } catch (_) {
        // Keep the last fix; the stream is still the source.
      }
    }());
  }

  /// Why the phone's GPS isn't in use, if it isn't.
  String? get gpsProblem => _gpsProblem;

  void _updateGps() {
    final want = _enabled && _sharePosition && !_radioGpsOnly;
    if (want && _gpsSub == null) {
      unawaited(_startGps());
    } else if (!want && _gpsSub != null) {
      unawaited(_gpsSub!.cancel());
      _gpsSub = null;
    }
  }

  Future<void> _startGps() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        _gpsProblem = 'Phone location is off';
        notifyListeners();
        return;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        _gpsProblem = 'Location permission denied';
        notifyListeners();
        return;
      }
      _gpsProblem = null;
      // The switch may have changed while permission was being asked.
      if (_radioGpsOnly) return;
      final settings = defaultTargetPlatform == TargetPlatform.android
          ? AndroidSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 5,
              intervalDuration: const Duration(seconds: 5),
              foregroundNotificationConfig: const ForegroundNotificationConfig(
                notificationTitle: 'Sharing your position with your team',
                notificationText:
                    'NEXIS Mesh sends it over the mesh while team '
                    'mode is on.',
                enableWakeLock: true,
              ),
            )
          : defaultTargetPlatform == TargetPlatform.iOS
          // Keeps sharing in the background, with the blue location pill.
          ? AppleSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 5,
              allowBackgroundLocationUpdates: true,
              showBackgroundLocationIndicator: true,
              pauseLocationUpdatesAutomatically: false,
            )
          : const LocationSettings(
              accuracy: LocationAccuracy.high,
              distanceFilter: 5,
            );
      _gpsSub = Geolocator.getPositionStream(locationSettings: settings).listen(
        (p) {
          _phoneFix = p;
          _onSelfMoved();
          notifyListeners();
        },
        onError: (Object e) {
          _gpsProblem = 'GPS error: $e';
          _gpsSub = null;
          notifyListeners();
        },
      );
      notifyListeners();
    } catch (e) {
      _gpsProblem = 'GPS unavailable: $e';
      notifyListeners();
    }
  }

  /// This phone's best current position: phone GPS if fresh, else the
  /// radio's own position.
  TeamFix? get fix {
    final a = _radioGpsOnly ? null : _atakSelf;
    if (a != null &&
        DateTime.now().difference(_atakSelfAt!) < const Duration(minutes: 2)) {
      return TeamFix(
        lat: a.lat,
        lon: a.lon,
        altitude: a.altitudeM?.toDouble(),
        speed: a.speedMps,
        heading: a.headingDeg,
        accuracy: a.accuracyM.toDouble(),
        time: _atakSelfAt!,
        source: TeamFixSource.atak,
      );
    }
    final p = _radioGpsOnly ? null : _phoneFix;
    // A phone that isn't moving gets no new fixes (the 5 m distance filter),
    // so while its GPS stream is running its last fix is where it still is.
    // Without this a still phone had no position after 2 minutes and, with a
    // radio that has none either, stopped beaconing altogether.
    final phoneAge = p == null ? null : DateTime.now().difference(p.timestamp);
    if (p != null &&
        (phoneAge! < const Duration(minutes: 2) ||
            (_gpsSub != null && phoneAge < _phoneFixHeldFor))) {
      return TeamFix(
        lat: p.latitude,
        lon: p.longitude,
        altitude: p.altitude,
        speed: p.speed >= 0 ? p.speed : null,
        heading: p.heading >= 0 && p.speed > 0.5 ? p.heading : null,
        accuracy: p.accuracy,
        time: p.timestamp,
        source: TeamFixSource.phone,
      );
    }
    final lat = _connector.selfLatitude, lon = _connector.selfLongitude;
    if (lat != null && lon != null && (lat != 0 || lon != 0) &&
        !radioGpsStalled) {
      return TeamFix(
        lat: lat,
        lon: lon,
        time: DateTime.now(),
        source: TeamFixSource.radio,
      );
    }
    return null;
  }

  // ------------------------------------------------------------ members

  final Map<String, TeamMember> _members = {};

  // Teammates are kept across restarts (their last position and when it was
  // heard), so the list and map don't start empty and wait up to 10 minutes
  // for each still teammate's next beacon.
  static const _kMembers = 'team_members_v1';
  static const Duration _membersKeptFor = Duration(hours: 24);
  DateTime _membersSaved = DateTime.fromMillisecondsSinceEpoch(0);
  bool _membersDirty = false;

  void _loadMembers(SharedPreferences p) {
    final now = DateTime.now();
    for (final line in p.getStringList(_kMembers) ?? const <String>[]) {
      final i = line.indexOf('|');
      if (i <= 0) continue;
      final ms = int.tryParse(line.substring(0, i));
      if (ms == null) continue;
      final heard = DateTime.fromMillisecondsSinceEpoch(ms);
      if (now.difference(heard) > _membersKeptFor) continue;
      try {
        final pos = TeamPosition.tryParse(base64Decode(line.substring(i + 1)));
        if (pos == null || _members.containsKey(pos.senderKey4)) continue;
        _members[pos.senderKey4] = TeamMember(
          key4: pos.senderKey4,
          position: pos,
          heard: heard,
          trail: pos.hasPosition ? [(pos.lat, pos.lon, heard)] : const [],
        );
      } catch (_) {}
    }
  }

  void _saveMembers({bool now = false}) {
    _membersDirty = true;
    if (!now &&
        DateTime.now().difference(_membersSaved) < const Duration(minutes: 1)) {
      return;
    }
    _membersSaved = DateTime.now();
    _membersDirty = false;
    final cutoff = DateTime.now().subtract(_membersKeptFor);
    final lines = [
      for (final m in _members.values)
        if (m.heard.isAfter(cutoff))
          '${m.heard.millisecondsSinceEpoch}|'
              '${base64Encode(m.position.encode())}',
    ];
    unawaited(_save((p) => p.setStringList(_kMembers, lines)));
  }

  /// Forgets a teammate (they left the team, or a radio was replaced).
  void forgetMember(String key4) {
    if (_members.remove(key4) == null) return;
    if (_houndMember == key4) _houndMember = null;
    _saveMembers(now: true);
    notifyListeners();
  }

  /// Teammates heard on the team channel with a position, newest first (not
  /// including me): what the map, ranges and the TAK bridge draw.
  List<TeamMember> get members => [
    for (final m in allMembers)
      if (m.position.hasPosition) m,
  ];

  /// Teammates to draw on the map and in AR: [members] heard within the last
  /// 20 minutes. A lost one ([TeamFreshness.lost]) comes back with its next beacon;
  /// the team list keeps it under "Not heard lately".
  List<TeamMember> get mapMembers => [
    for (final m in members)
      if (m.freshness != TeamFreshness.lost) m,
  ];

  /// Every teammate heard, newest first, including those with no GPS fix or
  /// location set ("here, no position" beacons): the team list.
  List<TeamMember> get allMembers =>
      _members.values.toList()..sort((a, b) => b.heard.compareTo(a.heard));

  TeamMember? memberByKey(String key4) =>
      _members[key4] ?? _otherMembers[key4];

  static const int _trailMax = 1500;

  void _onPosition(TeamPosition p) {
    _noteHeard(p);
    final prev = _members[p.senderKey4];
    if (prev == null) _newcomerHeard();
    if (!p.hasPosition) {
      // Here, but no fix or location set: listed, and heard now. A position
      // heard from them before stays where it was (their last known).
      final kept = prev != null && prev.position.hasPosition
          ? _withPosition(p, prev.position)
          : p;
      _members[p.senderKey4] = TeamMember(
        key4: p.senderKey4,
        position: kept,
        heard: DateTime.now(),
        trail: prev?.trail ?? const [],
      );
      _saveMembers();
      notifyListeners();
      return;
    }
    final trail = [...?prev?.trail];
    if (trail.isEmpty ||
        teamDistanceMeters(trail.last.$1, trail.last.$2, p.lat, p.lon) >
            trackMinMoveMeters) {
      trail.add((p.lat, p.lon, DateTime.now()));
      final cutoff = DateTime.now().subtract(_trackKeep);
      trail.removeWhere((t) => t.$3.isBefore(cutoff));
      if (trail.length > _trailMax) trail.removeAt(0);
    }
    _members[p.senderKey4] = TeamMember(
      key4: p.senderKey4,
      position: p,
      heard: DateTime.now(),
      trail: trail,
    );
    _saveMembers();
    onRemotePosition?.call(_members[p.senderKey4]!);
    if (_houndMember == p.senderKey4) _updateRoad();
    _checkGeofences(
      p.senderKey4,
      _members[p.senderKey4]!.callsign,
      p.lat,
      p.lon,
    );
    notifyListeners();
  }

  /// [p] (a "no position" beacon) with [where]'s position and motion.
  static TeamPosition _withPosition(TeamPosition p, TeamPosition where) =>
      TeamPosition(
        senderKey4: p.senderKey4,
        lat: where.lat,
        lon: where.lon,
        altitudeM: where.altitudeM,
        speedMps: where.speedMps,
        headingDeg: where.headingDeg,
        accuracyM: where.accuracyM,
        batteryPct: p.batteryPct,
        roleId: p.roleId,
        color: p.color,
        status: p.status,
        callsign: p.callsign,
        fromRadio: p.fromRadio,
        sosActive: p.sosActive,
        relayed: p.relayed,
        nameHash: p.nameHash,
        heard: p.heard,
        seq: p.seq,
        publicLocation: p.publicLocation,
      );

  /// Hook for the TAK bridge.
  void Function(TeamMember m)? onRemotePosition;
  void Function(TeamMarker m)? onMarkerChanged;
  void Function(TeamAlert a)? onAlertChanged;
  void Function(TeamPosition p)? onSelfPosition;
  void Function(TeamShape s)? onShapeChanged;
  void Function(TeamCasevac c)? onCasevacChanged;

  /// New text on the team channel (for the TAK GeoChat bridge).
  void Function(ChannelMessage m)? onTeamChat;

  // ------------------------------------------------------------ bloodhound

  String? _houndMember;
  (double, double, String)? _houndPoint;

  /// A contact (repeater, room, sensor, chat node) by public key: follows
  /// its latest advertised position.
  String? _houndContact;

  /// What Bloodhound is tracking: a teammate (follows them) or a fixed point.
  ({double lat, double lon, String label})? get bloodhound {
    final nav = navRoute;
    if (nav != null) {
      final (lat, lon) = nav.points[_routeIdx];
      return (
        lat: lat,
        lon: lon,
        label: '${nav.title} · CP${_routeIdx + 1}/${nav.points.length}',
      );
    }
    final k = _houndMember;
    if (k != null) {
      final m = _members[k];
      if (m == null || !m.position.hasPosition) return null;
      return (lat: m.position.lat, lon: m.position.lon, label: m.callsign);
    }
    final ck = _houndContact;
    if (ck != null) {
      for (final c in _connector.contacts) {
        if (c.publicKeyHex == ck && c.hasLocation) {
          return (lat: c.latitude!, lon: c.longitude!, label: c.name);
        }
      }
      return null;
    }
    final p = _houndPoint;
    return p == null ? null : (lat: p.$1, lon: p.$2, label: p.$3);
  }

  /// Bloodhound to a contact with a position: no team needed.
  void houndContact(String publicKeyHex) {
    _routeKey = null;
    _stopRoad();
    _houndMember = null;
    _houndPoint = null;
    _houndContact = publicKeyHex;
    notifyListeners();
  }

  void houndMember(String key4) {
    _routeKey = null;
    _stopRoad();
    _houndContact = null;
    _houndMember = key4;
    _houndPoint = null;
    notifyListeners();
  }

  void houndPoint(double lat, double lon, String label) {
    _routeKey = null;
    _stopRoad();
    _houndContact = null;
    _houndMember = null;
    _houndPoint = (lat, lon, label);
    notifyListeners();
  }

  void stopHound() {
    _routeKey = null;
    _houndMember = null;
    _houndPoint = null;
    _houndContact = null;
    _stopRoad();
    notifyListeners();
  }

  // ------------------------------------------------------ road directions
  // Directions along roads to Bloodhound's target (road_directions.dart).
  // Needs the internet; asks again when the phone leaves the route or a
  // tracked teammate moves well away from where it ended.

  static const _kRoutingServer = 'team_routing_server';
  String _routingServer = '';
  String get routingServer => _routingServer;
  Future<void> setRoutingServer(String v) async {
    _routingServer = v.trim();
    await _save((p) => p.setString(_kRoutingServer, _routingServer));
    notifyListeners();
  }

  // Spoken turn prompts (road_voice.dart), on unless turned off.
  static const _kRoadVoice = 'team_road_voice';
  bool _voice = true;
  bool get voice => _voice;
  Future<void> setVoice(bool on) async {
    _voice = on;
    if (!on) unawaited(SpeechService.instance.stop());
    await _save((p) => p.setBool(_kRoadVoice, on));
    notifyListeners();
  }

  /// Words in the app's language, and that language, for the prompts (set by
  /// the map, which has the context).
  RoadVoiceWords voiceWords = RoadVoiceWords.english;
  String voiceLanguage = 'en-US';
  final RoadAnnouncer _announcer = RoadAnnouncer();

  void _speak(String? text, {String? language}) {
    if (!_voice || text == null || text.isEmpty) return;
    unawaited(
      SpeechService.instance.say(text, language: language ?? voiceLanguage),
    );
  }

  RoadMode? _roadMode;
  RoadRoute? _road;
  RoadGuide? _roadGuide;
  RoadProgress? _roadProgress;
  String? _roadError;
  bool _roadBusy = false;
  DateTime? _roadAskedAt;
  int _offRouteFixes = 0;
  String _roadLanguage = 'en-US';

  RoadMode? get roadMode => _roadMode;
  RoadRoute? get roadRoute => _road;
  RoadProgress? get roadProgress => _roadProgress;
  String? get roadError => _roadError;
  bool get roadBusy => _roadBusy;

  /// For tests: where routes come from.
  RoadRouter Function(String server)? routerFactory;

  /// Directions to what Bloodhound tracks now.
  Future<void> startDirections(RoadMode mode, {String? language}) async {
    if (bloodhound == null || navRoute != null) return;
    _roadMode = mode;
    if (language != null) _roadLanguage = language;
    _road = null;
    _roadGuide = null;
    _roadProgress = null;
    _roadError = null;
    notifyListeners();
    await _askRoad(force: true);
  }

  void stopDirections() {
    _stopRoad();
    notifyListeners();
  }

  void _stopRoad() {
    _announcer.reset();
    _roadMode = null;
    _road = null;
    _roadGuide = null;
    _roadProgress = null;
    _roadError = null;
    _offRouteFixes = 0;
  }

  Future<void> _askRoad({bool force = false}) async {
    final mode = _roadMode;
    final target = bloodhound;
    final f = fix;
    if (mode == null || target == null || _roadBusy) return;
    if (f == null) {
      _roadError = 'Waiting for your position';
      notifyListeners();
      return;
    }
    final last = _roadAskedAt;
    if (!force &&
        last != null &&
        DateTime.now().difference(last) < const Duration(seconds: 20)) {
      return;
    }
    _roadBusy = true;
    _roadAskedAt = DateTime.now();
    notifyListeners();
    try {
      final router =
          routerFactory?.call(_routingServer) ??
          RoadRouter(server: _routingServer);
      final r = await router.route(
        (f.lat, f.lon),
        (target.lat, target.lon),
        mode,
        language: _roadLanguage,
      );
      if (_roadMode != mode) return; // stopped or changed meanwhile
      _road = r;
      _roadGuide = RoadGuide(r);
      _roadError = null;
      _offRouteFixes = 0;
      _updateRoad(ask: false);
    } on RoadRouteError catch (e) {
      if (_roadMode == mode) _roadError = e.message;
    } finally {
      _roadBusy = false;
      notifyListeners();
    }
  }

  /// After the phone or the target moved.
  void _updateRoad({bool ask = true}) {
    final g = _roadGuide, f = fix, mode = _roadMode;
    if (mode == null) return;
    if (g == null || f == null) {
      if (ask && _road == null && _roadError != null) unawaited(_askRoad());
      return;
    }
    final pr = g.update(f.lat, f.lon);
    _roadProgress = pr;
    _speak(_announcer.road(g.route, pr, voiceWords), language: _roadLanguage);
    if (!ask) return;
    if (pr.offRouteM > roadOffRouteM(mode)) {
      _offRouteFixes++;
    } else {
      _offRouteFixes = 0;
    }
    final t = bloodhound;
    final targetMoved =
        t != null &&
        teamDistanceMeters(t.lat, t.lon, g.route.to.$1, g.route.to.$2) >
            max(100.0, pr.remainingM * 0.15);
    if (_offRouteFixes >= 3 || targetMoved) unawaited(_askRoad());
  }

  /// Shares the directions with the team as a route shape, which teammates'
  /// phones and standalone radios can follow.
  Future<TeamShape?> shareRoad() async {
    final r = _road;
    final t = bloodhound;
    if (r == null) return null;
    final label = t == null ? 'Directions' : 'To ${t.label}';
    return putShape(
      kind: ShapeKind.route,
      points: roadRouteForTeam(r),
      color: TeamColor.orange,
      label: label,
      routeMethod: r.mode == RoadMode.walk
          ? RouteMethod.walking
          : RouteMethod.driving,
    );
  }

  // ------------------------------------------------------- route navigation

  String? _routeKey;
  int _routeIdx = 0;

  /// Metres from a checkpoint that count as reaching it.
  static const double routeArriveM = 30;

  /// The route being followed, if any.
  TeamShape? get navRoute {
    final k = _routeKey;
    if (k == null) return null;
    final s = _shapes[k];
    if (s == null || s.deleted || s.points.isEmpty) return null;
    return _routeReverse ? s.copyWith(points: s.points.reversed.toList()) : s;
  }

  bool _routeReverse = false;

  int get navIndex => _routeIdx;

  /// Follows [route] checkpoint by checkpoint with Bloodhound. Starts at the
  /// checkpoint nearest to you, or the first one.
  void navigateRoute(TeamShape route, {bool reverse = false}) {
    if (route.points.isEmpty) return;
    final r = reverse
        ? route.copyWith(points: route.points.reversed.toList())
        : route;
    _houndMember = null;
    _houndPoint = null;
    _houndContact = null;
    _stopRoad();
    _routeKey = route.key;
    _routeReverse = reverse;
    _routeIdx = 0;
    final f = fix;
    if (f != null) {
      var best = double.infinity;
      for (var i = 0; i < r.points.length; i++) {
        final d = teamDistanceMeters(
          f.lat,
          f.lon,
          r.points[i].$1,
          r.points[i].$2,
        );
        if (d < best) {
          best = d;
          _routeIdx = i;
        }
      }
    }
    notifyListeners();
  }

  /// Prompts while following a shared route: its turns, from its shape.
  void _speakSharedRoute() {
    final nav = navRoute;
    final f = fix;
    if (nav == null || f == null || !_voice) return;
    final turn = routeNextTurn(nav.points, _routeIdx, f.lat, f.lon);
    final mode = nav.routeMethod == RouteMethod.driving
        ? RoadMode.drive
        : RoadMode.walk;
    _speak(
      _announcer.sharedRoute(
        '${nav.key}${_routeReverse ? '<' : '>'}',
        turn,
        mode,
        voiceWords,
      ),
    );
  }

  void skipCheckpoint(int delta) {
    final nav = navRoute;
    if (nav == null) return;
    _routeIdx = (_routeIdx + delta).clamp(0, nav.points.length - 1);
    notifyListeners();
  }

  void _advanceRoute() {
    final nav = navRoute;
    final f = fix;
    if (nav == null || f == null) return;
    final (lat, lon) = nav.points[_routeIdx];
    if (teamDistanceMeters(f.lat, f.lon, lat, lon) > routeArriveM) return;
    if (_routeIdx < nav.points.length - 1) {
      _routeIdx++;
      notifyListeners();
      return;
    }
    final title = nav.title;
    stopHound();
    unawaited(
      NotificationService().showTeamAlert(
        id: 'route-done'.hashCode,
        title: 'Route complete',
        body: 'You reached the end of $title.',
      ),
    );
  }

  void _onSelfMoved() {
    _recordSelf();
    _advanceRoute();
    _updateRoad();
    _speakSharedRoute();
    final f = fix;
    if (f != null) _checkGeofences(selfKey4, 'You', f.lat, f.lon);
  }

  // -------------------------------------------------------------- beacons

  final TeamBeaconPolicy policy = const TeamBeaconPolicy();
  DateTime? _lastBeacon;
  TeamFix? _lastBeaconFix;
  bool _forceBeacon = false;
  bool _sending = false;

  DateTime? get lastBeacon => _lastBeacon;

  int? _chatSeenCount;
  int? _chatSeenChannel;

  // The radio's position as last seen, and when it last changed. A
  // radio GPS that is on keeps moving by a metre or so even when still, so a
  // position that stays exactly the same means the module has stopped.
  double? _radioLat, _radioLon;
  DateTime? _radioPosAt;

  /// How long a radio with its GPS on may go without a new position before
  /// Status says so and the position stops being beaconed as current.
  static const Duration radioGpsQuietLimit = Duration(minutes: 5);

  /// How long the radio's GPS has gone without a new position, or null when
  /// its GPS is off, the radio isn't connected, or nothing has been seen yet.
  Duration? get radioGpsQuietFor {
    if (!_connector.isConnected) return null;
    if (_connector.currentCustomVars?['gps'] != '1') return null;
    final at = _radioPosAt;
    return at == null ? null : DateTime.now().difference(at);
  }

  /// The radio has its GPS on but has sent no new position for too long.
  bool get radioGpsStalled {
    final q = radioGpsQuietFor;
    return q != null && q >= radioGpsQuietLimit;
  }

  void _watchRadioPosition() {
    if (!_connector.isConnected) {
      _radioLat = _radioLon = _radioPosAt = null;
      return;
    }
    final lat = _connector.selfLatitude, lon = _connector.selfLongitude;
    if (_radioPosAt == null || lat != _radioLat || lon != _radioLon) {
      _radioLat = lat;
      _radioLon = lon;
      _radioPosAt = DateTime.now();
    }
  }

  void _onConnectorChanged() {
    _watchRadioPosition();
    // Channel list or connection changed: refresh UI that depends on it.
    _watchTeamChat();
    notifyListeners();
  }

  /// Passes new team channel text to [onTeamChat] (for the GeoChat bridge).
  void _watchTeamChat() {
    final ch = teamChannel;
    if (ch == null) {
      _chatSeenCount = null;
      return;
    }
    final msgs = _connector.getChannelMessages(ch);
    if (_chatSeenChannel != ch.index || _chatSeenCount == null) {
      _chatSeenChannel = ch.index;
      _chatSeenCount = msgs.length;
      return;
    }
    if (msgs.length > _chatSeenCount!) {
      final start = max(_chatSeenCount!, msgs.length - 10);
      for (var i = start; i < msgs.length; i++) {
        onTeamChat?.call(msgs[i]);
      }
    }
    _chatSeenCount = msgs.length;
  }

  /// Posts text on the team channel (used for TAK chat relayed to the mesh).
  Future<void> postTeamText(String text) async {
    final ch = teamChannel;
    if (ch == null || text.trim().isEmpty) return;
    await _connector.sendChannelMessage(ch, text);
  }

  void _onTick() {
    _refreshStillFix();
    if (_membersDirty) _saveMembers();
    _onSelfMoved();
    if (!active || !_sharePosition || _sending) return;
    final f = fix;
    final since0 = _lastBeacon == null
        ? null
        : DateTime.now().difference(_lastBeacon!);
    if (f == null) {
      // No fix: still say we're here, so teammates list us. As often as a
      // still member's beacons, sooner when asked or with an alert up.
      final due =
          since0 == null ||
          (_forceBeacon && since0 >= const Duration(seconds: 5)) ||
          since0 >= policy.stillInterval ||
          (_activeOwnAlert != null && since0 >= const Duration(seconds: 60));
      if (due) unawaited(sendPosition());
      return;
    }
    final last = _lastBeaconFix;
    final since = _lastBeacon == null
        ? null
        : DateTime.now().difference(_lastBeacon!);
    double? turn;
    if (last?.heading != null && f.heading != null) {
      turn = ((f.heading! - last!.heading! + 540) % 360) - 180;
    }
    final send =
        _forceBeacon ||
        policy.shouldSend(
          sinceLast: since,
          metersSinceLast: last == null
              ? null
              : teamDistanceMeters(last.lat, last.lon, f.lat, f.lon),
          speedMps: f.speed,
          headingChangeDeg: turn,
        ) ||
        (_activeOwnAlert != null &&
            since != null &&
            since >= const Duration(seconds: 60));
    if (send) unawaited(sendPosition());
  }

  // ---------------------------------------------------------- who heard it
  // documentation/message-reach.md: each beacon carries a hash of this radio's
  // name and the reaction hashes of the last teammates' channel messages it
  // heard, so a sender can see which teammates got a message.

  /// The low 16 bits of a radio name's string hash, as beacons carry it.
  static int nameHash(String name) =>
      ReactionHelper.stableStringHash(name) & 0xFFFF;

  /// A channel message's id for "heard by": its reaction hash.
  static int messageHash(ChannelMessage m) =>
      int.parse(m.computeReactionHash(), radix: 16);

  final List<int> _heardRecent = [];
  // message hash -> member key4 -> when their beacon said so
  final Map<int, Map<String, DateTime>> _heardBy = {};
  DateTime? _heardBeaconAt;
  Timer? _heardBeacon;

  void _onChannelHeard(ChannelMessage m) {
    if (!active) return;
    final from = nameHash(m.senderName);
    final teammate =
        m.channelIndex == teamChannel?.index ||
        _members.values.any((x) => x.position.nameHash == from);
    if (!teammate) return;
    final h = messageHash(m);
    if (_heardRecent.contains(h)) return;
    _heardRecent.add(h);
    if (_heardRecent.length > 4) _heardRecent.removeAt(0);
    // Say so soon (a beacon in 15-45 s), at most once every 2 minutes, so
    // the sender sees it while they still care.
    final last = _heardBeaconAt;
    if (_heardBeacon != null ||
        (last != null &&
            DateTime.now().difference(last) < const Duration(minutes: 2))) {
      return;
    }
    _heardBeacon = Timer(Duration(seconds: 15 + _rng.nextInt(31)), () {
      _heardBeacon = null;
      _heardBeaconAt = DateTime.now();
      _forceBeacon = true;
    });
  }

  void _noteHeard(TeamPosition p) {
    final now = DateTime.now();
    for (final h in p.heard) {
      (_heardBy[h] ??= {})[p.senderKey4] = now;
    }
    while (_heardBy.length > 300) {
      _heardBy.remove(_heardBy.keys.first);
    }
  }

  /// Teammates whose beacons said they heard [m] (one of this phone's own
  /// channel messages), with when they said so.
  List<(TeamMember, DateTime)> heardBy(ChannelMessage m) {
    final by = _heardBy[messageHash(m)];
    if (by == null) return const [];
    return [
      for (final e in by.entries)
        if (_members[e.key] != null) (_members[e.key]!, e.value),
    ];
  }

  /// The beacon number each beacon carries (TeamPosition.seq), from a random
  /// start so a restart doesn't repeat the last run's.
  late int _beaconSeq = _rng.nextInt(1 << 16);

  /// This radio's beacon; with no fix, a "here, no position" one so the team
  /// still lists it.
  TeamPosition? _selfPosition({int? seq}) {
    final f = fix;
    final atak = atakLinked ? _atakSelf : null;
    final mv = _connector.batteryMillivolts;
    int? batt;
    if (mv != null && mv > 0) {
      batt = ((mv - 3300) / (4200 - 3300) * 100).round().clamp(0, 100);
    }
    return TeamPosition(
      senderKey4: selfKey4,
      lat: f?.lat ?? 0,
      lon: f?.lon ?? 0,
      hasPosition: f != null,
      altitudeM: f?.altitude?.round(),
      speedMps: f?.speed,
      headingDeg: f?.heading,
      accuracyM: f?.accuracy.round() ?? 0,
      batteryPct: batt,
      roleId: atak?.roleId ?? _roleId,
      color: atak?.color ?? _color,
      status: _status,
      callsign: atak != null && atak.callsign.isNotEmpty
          ? atak.callsign
          : callsign,
      fromRadio: f?.source == TeamFixSource.radio,
      sosActive: _activeOwnAlert != null,
      nameHash: nameHash(_connector.selfName ?? ''),
      heard: List.of(_heardRecent),
      seq: seq,
      publicLocation: nexisLocationPublic(_connector),
    );
  }

  /// Sends this phone's position now.
  Future<bool> sendPosition() async {
    _beaconSeq = (_beaconSeq + 1) & 0xFFFF;
    final p = _selfPosition(seq: _beaconSeq);
    if (p == null || !active) return false;
    _sending = true;
    _forceBeacon = false;
    try {
      final ok = await _send(p.encode());
      if (ok) {
        _lastBeacon = DateTime.now();
        _lastBeaconFix = fix;
        if (p.hasPosition) {
          unawaited(compat.afterBeacon());
          onSelfPosition?.call(p);
        }
        notifyListeners();
      }
      return ok;
    } finally {
      _sending = false;
    }
  }

  Future<bool> _send(Uint8List payload) async {
    final ch = teamChannel;
    if (ch == null || !_connector.supportsChannelData) return false;
    try {
      final ok = await _connector.sendChannelDataBlobs(
        [payload],
        channelIndex: ch.index,
        dataType: teamChannelDataType,
        interChunkDelay: Duration.zero,
      );
      if (ok) onTeamPayload?.call(payload, true);
      return ok;
    } catch (e) {
      debugPrint('Team send failed: $e');
      return false;
    }
  }

  // ---------------------------------------------------- ATAK plugin bridge

  /// Every team payload heard (own: false) or sent by this app (own: true),
  /// for the ATAK plugin bridge.
  void Function(Uint8List payload, bool own)? onTeamPayload;

  TeamPosition? _atakSelf;
  DateTime? _atakSelfAt;

  /// ATAK (through the plugin) is giving this phone's identity and position.
  bool get atakLinked =>
      _atakSelfAt != null &&
      DateTime.now().difference(_atakSelfAt!) < const Duration(minutes: 2);

  /// The ATAK user's callsign, team and fix, used for this radio's beacons
  /// while the plugin keeps sending it.
  void setAtakIdentity(TeamPosition p) {
    final wasLinked = atakLinked;
    _atakSelf = p;
    _atakSelfAt = DateTime.now();
    if (!wasLinked) {
      _forceBeacon = true;
      notifyListeners();
    }
  }

  /// Sends team payloads built by the ATAK plugin, and records the items
  /// among them as this phone's own (so the map shows them and they're
  /// re-sent with the rest).
  Future<bool> sendExternal(List<Uint8List> blobs, Duration gap) async {
    final ch = teamChannel;
    if (ch == null || !_connector.supportsChannelData) return false;
    for (final b in blobs) {
      final peek = teamPeek(b);
      if (peek == null) continue;
      switch (peek.$1) {
        case teamMsgMarker:
          final m = TeamMarker.tryParse(b);
          if (m != null) _onMarker(m);
        case teamMsgReport:
          final r = TeamReport.tryParse(b);
          if (r != null && !_reports.containsKey(r.key)) {
            _reports[r.key] = r;
            unawaited(_persistReports());
            onReportChanged?.call(r);
          }
        case teamMsgAlert:
          final a = TeamAlert.tryParse(b);
          if (a != null && a.senderKey4 == selfKey4) {
            _activeOwnAlert = a.active ? a : null;
            onAlertChanged?.call(a);
          }
        case teamMsgPoint:
          final pt = TeamPoint.tryParse(b);
          if (pt != null) _onPoint(pt);
        case teamMsgAtakShape:
          final sh = TeamAtakShape.tryParse(b);
          if (sh != null) _onAtakShape(sh);
      }
    }
    notifyListeners();
    try {
      return await _connector.sendChannelDataBlobs(
        blobs,
        channelIndex: ch.index,
        dataType: teamChannelDataType,
        interChunkDelay: gap,
      );
    } catch (e) {
      debugPrint('Team send (ATAK) failed: $e');
      return false;
    }
  }

  // ------------------------------------------------- shared ATAK items

  static const _kPoints = 'team_points_v1';
  static const _kAtakShapes = 'team_atak_shapes_v1';
  final Map<String, TeamPoint> _points = {};
  final Map<String, TeamAtakShape> _atakShapes = {};
  final TeamChunkReassembler _chunks = TeamChunkReassembler();

  void Function(TeamPoint p)? onPointChanged;
  void Function(TeamAtakShape s)? onAtakShapeChanged;

  /// Whole CoT events relayed over the mesh by the ATAK plugin.
  void Function(String xml, String senderKey4)? onRawCot;

  /// Small files sent by the ATAK plugin.
  void Function(TeamBlob file)? onFileReceived;

  List<TeamPoint> get points =>
      _points.values.where((p) => !p.deleted).toList();

  /// Shapes and routes shared from ATAK (the app's own drawings are [shapes]).
  List<TeamAtakShape> get atakShapes =>
      _atakShapes.values.where((s) => !s.deleted).toList();

  void _onPoint(TeamPoint p) {
    final cur = _points[p.key];
    if (cur != null && p.time.isBefore(cur.time)) return;
    _points[p.key] = p;
    unawaited(
      _save(
        (sp) => sp.setStringList(_kPoints, [
          for (final x in _points.values)
            if (!x.deleted) base64Encode(x.encode()),
        ]),
      ),
    );
    onPointChanged?.call(p);
    notifyListeners();
  }

  void _onAtakShape(TeamAtakShape s) {
    final cur = _atakShapes[s.key];
    if (cur != null && s.time.isBefore(cur.time)) return;
    _atakShapes[s.key] = s;
    unawaited(
      _save(
        (sp) => sp.setStringList(_kAtakShapes, [
          for (final x in _atakShapes.values)
            if (!x.deleted) base64Encode(x.encode()),
        ]),
      ),
    );
    onAtakShapeChanged?.call(s);
    notifyListeners();
  }

  /// Removes a shared ATAK item from this phone's map (not from the team).
  void dismissItem(String key) {
    _points.remove(key);
    _atakShapes.remove(key);
    notifyListeners();
  }

  /// Sends a position from outside the mesh (a TAK user) to the team.
  Future<bool> relayExternalPosition(TeamPosition p) async {
    if (!active) return false;
    return _send(p.encode());
  }

  /// Sends my own position to the TAK bridge even if the mesh is idle.
  TeamPosition? get selfPositionForBridge {
    final p = _selfPosition();
    return p != null && p.hasPosition ? p : null;
  }

  // -------------------------------------------------------------- markers

  final Map<String, TeamMarker> _markers = {};

  List<TeamMarker> get markers =>
      _markers.values
          .where((m) => !m.deleted && !_hidden.contains(m.key))
          .toList()
        ..sort((a, b) => b.time.compareTo(a.time));

  // ---------------------------------------------- hidden on this phone only
  //
  // Someone else's pin or report can't be deleted for the team, only hidden
  // here. The keys are kept, so a re-sent copy stays hidden too.
  static const _kHidden = 'team_hidden_items_v1';
  final Set<String> _hidden = {};

  bool isHidden(String key) => _hidden.contains(key);

  void _hide(String key) {
    _hidden.add(key);
    // Bounded: the oldest hidden keys go first.
    while (_hidden.length > 1000) {
      _hidden.remove(_hidden.first);
    }
    unawaited(_save((p) => p.setStringList(_kHidden, _hidden.toList())));
    notifyListeners();
  }

  /// Hides someone else's pin on this phone.
  void hideMarker(TeamMarker m) => _hide(m.key);

  /// Shows everything hidden on this phone again.
  void unhideAll() {
    _hidden.clear();
    unawaited(_save((p) => p.remove(_kHidden)));
    notifyListeners();
  }

  int get hiddenCount => _hidden.length;

  bool isMine(TeamMarker m) => m.authorKey4 == selfKey4;

  Future<void> _persistMarkers() => _save(
    (p) => p.setStringList(_kMarkers, [
      for (final m in _markers.values) base64Encode(m.encode()),
    ]),
  );

  void _onMarker(TeamMarker m) {
    final cur = _markers[m.key];
    if (cur != null && !m.time.isAfter(cur.time) && cur.deleted == m.deleted) {
      return;
    }
    _markers[m.key] = m;
    unawaited(_persistMarkers());
    onMarkerChanged?.call(m);
    notifyListeners();
  }

  /// Drops (or updates) a pin and shares it with the team.
  Future<TeamMarker> putMarker({
    TeamMarker? existing,
    required MarkerKind kind,
    required double lat,
    required double lon,
    String label = '',
    String note = '',
    TeamAttachment? attachment,
    bool clearAttachment = false,
  }) async {
    label = kind.pinLabel(label);
    final m = existing == null
        ? TeamMarker(
            authorKey4: selfKey4,
            markerId: _rng.nextInt(1 << 32),
            kind: kind,
            lat: lat,
            lon: lon,
            time: DateTime.now(),
            label: label,
            note: note,
            attachment: attachment,
          )
        : existing.copyWith(
            kind: kind,
            lat: lat,
            lon: lon,
            label: label,
            note: note,
            time: DateTime.now(),
            attachment: attachment,
            clearAttachment: clearAttachment,
          );
    _markers[m.key] = m;
    unawaited(_persistMarkers());
    onMarkerChanged?.call(m);
    notifyListeners();
    await _send(m.encode());
    unawaited(compat.ownMarker(m));
    return m;
  }

  /// Deletes my own pin for the whole team (someone else's is hidden instead).
  Future<void> deleteMarker(TeamMarker m) async {
    if (!isMine(m)) return hideMarker(m);
    final d = m.copyWith(deleted: true, time: DateTime.now());
    _markers[m.key] = d;
    unawaited(_persistMarkers());
    onMarkerChanged?.call(d);
    notifyListeners();
    if (isMine(m)) await _send(d.encode());
  }

  /// Re-sends my pins, e.g. for someone who joined late.
  /// Each goes with its time moved to now: the same bytes again would be
  /// dropped by every radio that forwarded the first copy.
  Future<int> resendMyMarkers() async {
    var n = 0;
    for (final m in _markers.values.toList()) {
      if (!isMine(m)) continue;
      final r = m.copyWith(time: _resendTime(m.time));
      _markers[r.key] = r;
      if (await _send(r.encode())) n++;
      await Future<void>.delayed(const Duration(seconds: 3));
    }
    unawaited(_persistMarkers());
    return n;
  }

  /// Now, or a second after [t] if that's later (times go in whole seconds).
  static DateTime _resendTime(DateTime t) {
    final now = DateTime.now();
    final next = t.add(const Duration(seconds: 1));
    return now.isAfter(next) ? now : next;
  }

  /// Adds a marker that came from outside the mesh (TAK), without sending.
  @override
  void putExternalMarker(TeamMarker m) => _onMarker(m);

  // ---------------------------------------------------------------- roles
  //
  // The team can rename the ten default roles, give any role an icon, and
  // add up to 15 roles of its own. Each role's newest edit wins and is shared
  // on the team channel, so every phone (and a T-Deck's roster) agrees.

  static const _kRoles = 'team_roles_v1';
  final Map<int, TeamRoleDef> _roleDefs = {};
  Timer? _roleShareTimer;
  DateTime? _lastRoleShare;

  /// Roles to choose from: the ten defaults, then the team's added roles.
  List<int> get roleIds => [
    for (var i = 0; i < teamFirstAddedRole; i++) i,
    for (var i = teamFirstAddedRole; i <= teamMaxRoleId; i++)
      if (_roleDefs[i] != null && !_roleDefs[i]!.reset) i,
  ];

  bool get canAddRole => roleIds.length < teamMaxRoleId + 1;

  /// The team's edit of role [id], if any is in force.
  TeamRoleDef? roleEdit(int id) {
    final d = _roleDefs[id];
    return d == null || d.reset ? null : d;
  }

  bool isAddedRole(int id) => id >= teamFirstAddedRole;

  String defaultRoleName(int id) =>
      id < teamFirstAddedRole ? TeamRole.fromIndex(id).label : 'Role $id';

  String roleName(int id) {
    final d = roleEdit(id);
    if (d != null && d.name.trim().isNotEmpty) return d.name.trim();
    return defaultRoleName(id);
  }

  /// The role's icon from the icon library, or 0 for its default icon.
  int roleIconId(int id) => roleEdit(id)?.iconId ?? 0;

  Future<void> _persistRoles() => _save(
    (p) => p.setStringList(_kRoles, [
      for (final d in _roleDefs.values) base64Encode(d.encode()),
    ]),
  );

  void _onRoleDef(TeamRoleDef d) {
    // Someone else is already sharing the table with a newcomer.
    _roleShareTimer?.cancel();
    _roleShareTimer = null;
    final cur = _roleDefs[d.roleId];
    if (cur != null && !d.beats(cur)) return;
    _roleDefs[d.roleId] = d;
    unawaited(_persistRoles());
    notifyListeners();
  }

  Future<void> _putRoleDef(TeamRoleDef d) async {
    _roleDefs[d.roleId] = d;
    unawaited(_persistRoles());
    notifyListeners();
    await _send(d.encode());
  }

  /// Renames role [id] and/or gives it an icon, for the whole team.
  Future<void> editRole(int id, {required String name, required int iconId}) =>
      _putRoleDef(
        TeamRoleDef(
          authorKey4: selfKey4,
          roleId: id,
          time: _editTime(id),
          iconId: iconId,
          name: name.trim(),
        ),
      );

  /// A default role back to its own name and icon; an added role removed.
  Future<void> resetRole(int id) async {
    await _putRoleDef(
      TeamRoleDef(
        authorKey4: selfKey4,
        roleId: id,
        time: _editTime(id),
        reset: true,
      ),
    );
    if (isAddedRole(id) && _roleId == id) await configure(roleId: 0);
  }

  /// Adds a role (the next free id), or null when all 16 are in use.
  Future<int?> addRole({required String name, required int iconId}) async {
    for (var i = teamFirstAddedRole; i <= teamMaxRoleId; i++) {
      if (roleEdit(i) != null) continue;
      await editRole(i, name: name, iconId: iconId);
      return i;
    }
    return null;
  }

  /// A time that beats the current edit even if a clock runs behind.
  DateTime _editTime(int id) {
    final now = DateTime.now();
    final cur = _roleDefs[id]?.time;
    if (cur != null && !now.isAfter(cur)) {
      return cur.add(const Duration(seconds: 1));
    }
    return now;
  }

  /// Sends the team's role names and icons, e.g. for someone who joined late.
  Future<int> shareRoles() async {
    _roleShareTimer?.cancel();
    _roleShareTimer = null;
    _lastRoleShare = DateTime.now();
    var n = 0;
    final defs = _roleDefs.values.toList()
      ..sort((a, b) => a.roleId.compareTo(b.roleId));
    for (final d in defs) {
      if (n > 0) await Future<void>.delayed(const Duration(seconds: 3));
      if (await _send(d.encode())) n++;
    }
    return n;
  }

  /// A teammate we have not heard before: after a random wait, share the
  /// role table unless someone else does first (or we did recently).
  void _newcomerHeard() {
    if (_roleDefs.isEmpty || !active || _roleShareTimer != null) return;
    final last = _lastRoleShare;
    if (last != null &&
        DateTime.now().difference(last) < const Duration(minutes: 10)) {
      return;
    }
    _roleShareTimer = Timer(Duration(seconds: 20 + _rng.nextInt(100)), () {
      _roleShareTimer = null;
      if (active) unawaited(shareRoles());
    });
  }

  // -------------------------------------------------------------- reports

  static const _kReports = 'team_reports_v1';
  final Map<String, TeamReport> _reports = {};

  List<TeamReport> get reports =>
      _reports.values.where((r) => !_hidden.contains(r.key)).toList()
        ..sort((a, b) => b.observed.compareTo(a.observed));

  bool isMyReport(TeamReport r) => r.authorKey4 == selfKey4;

  void Function(TeamReport r)? onReportChanged;

  Future<void> _persistReports() => _save(
    (p) => p.setStringList(_kReports, [
      for (final r in _reports.values) base64Encode(r.encode()),
    ]),
  );

  void _onReport(TeamReport r) {
    if (r.withdrawn) {
      // Only its author can take a report back (the sender is the author).
      _withdrawn(r.key);
      return;
    }
    if (_reports.containsKey(r.key) || _hidden.contains(r.key)) return;
    _reports[r.key] = r;
    unawaited(_persistReports());
    onReportChanged?.call(r);
    notifyListeners();
    unawaited(
      NotificationService().showTeamAlert(
        id: r.key.hashCode,
        title:
            '${r.urgency.dot} ${r.kind.label}: ${r.urgency.label} @${r.placeLabel}',
        body: r.condensedLines().skip(3).join('  '),
      ),
    );
  }

  /// Files a report (SALUTE, or a general one) and sends it to the team.
  Future<TeamReport> fileReport({
    required double lat,
    required double lon,
    required DateTime observed,
    TeamReportKind kind = TeamReportKind.salute,
    TeamAffiliation affiliation = TeamAffiliation.unknown,
    TeamUrgency urgency = TeamUrgency.observed,
    int vehicles = 0,
    int people = 0,
    String place = '',
    bool alsoAsText = false,
    String size = '',
    String activity = '',
    String unit = '',
    String equipment = '',
    TeamAttachment? attachment,
  }) async {
    final r = TeamReport(
      authorKey4: selfKey4,
      reportId: _rng.nextInt(1 << 32),
      kind: kind,
      affiliation: affiliation,
      urgency: urgency,
      vehicles: vehicles,
      people: people,
      place: place,
      lat: lat,
      lon: lon,
      observed: observed,
      size: size,
      activity: activity,
      unit: unit,
      equipment: equipment,
      attachment: attachment,
    );
    _reports[r.key] = r;
    unawaited(_persistReports());
    onReportChanged?.call(r);
    notifyListeners();
    await _send(r.encode());
    final ch = teamChannel;
    if (alsoAsText && ch != null) {
      // For teammates on MeshCore apps without VOX.
      try {
        await _connector.sendChannelMessage(ch, r.condensedText());
      } catch (_) {}
    }
    return r;
  }

  void _withdrawn(String key) {
    final r = _reports.remove(key);
    _hidden.add(key); // a late copy of it must not bring it back
    unawaited(_save((p) => p.setStringList(_kHidden, _hidden.toList())));
    if (r != null) {
      unawaited(_persistReports());
      onReportChanged?.call(r.asWithdrawn());
    }
    notifyListeners();
  }

  /// My own report: taken back for the whole team. Someone else's: hidden
  /// on this phone only.
  Future<void> deleteReport(TeamReport r) async {
    if (!isMyReport(r)) return _hide(r.key);
    _withdrawn(r.key);
    await _send(r.asWithdrawn().encode());
  }

  // --------------------------------------------- drawings, routes, fences

  static const _kShapes = 'team_shapes_v1';
  final Map<String, TeamShape> _shapes = {};

  List<TeamShape> get shapes =>
      _shapes.values.where((s) => !s.deleted).toList()
        ..sort((a, b) => b.time.compareTo(a.time));

  bool isMyShape(TeamShape s) => s.authorKey4 == selfKey4;

  Future<void> _persistShapes() => _save(
    (p) => p.setStringList(_kShapes, [
      for (final s in _shapes.values) base64Encode(s.encode()),
    ]),
  );

  void _onShape(TeamShape s) {
    final cur = _shapes[s.key];
    if (cur != null && !s.time.isAfter(cur.time) && cur.deleted == s.deleted) {
      return;
    }
    _shapes[s.key] = s;
    unawaited(_persistShapes());
    onShapeChanged?.call(s);
    notifyListeners();
  }

  /// Shares a new drawing/route/geofence (or an edit of [existing]).
  Future<TeamShape> putShape({
    TeamShape? existing,
    required ShapeKind kind,
    required List<(double, double)> points,
    TeamColor color = TeamColor.yellow,
    String label = '',
    TeamGeofence geofence = TeamGeofence.off,
    RouteMethod routeMethod = RouteMethod.walking,
    int radiusM = 0,
  }) async {
    final s = TeamShape(
      authorKey4: existing?.authorKey4 ?? selfKey4,
      shapeId: existing?.shapeId ?? _rng.nextInt(1 << 32),
      kind: kind,
      time: DateTime.now(),
      points: points,
      color: color,
      label: label,
      geofence: geofence,
      routeMethod: routeMethod,
      radiusM: radiusM,
    ).fitted();
    _shapes[s.key] = s;
    unawaited(_persistShapes());
    onShapeChanged?.call(s);
    notifyListeners();
    await _send(s.encode());
    unawaited(compat.ownShape(s));
    return s;
  }

  Future<void> deleteShape(TeamShape s) async {
    final d = s.copyWith(deleted: true, time: DateTime.now());
    _shapes[s.key] = d;
    if (_routeKey == s.key) stopHound();
    unawaited(_persistShapes());
    onShapeChanged?.call(d);
    notifyListeners();
    if (isMyShape(s)) await _send(d.encode());
  }

  /// Adds a shape that came from outside the mesh (a TAK data package),
  /// without sending it.
  @override
  void putExternalShape(TeamShape s) => _onShape(s);

  /// A fresh random id for imported items.
  int newItemId() => _rng.nextInt(1 << 32);

  /// Re-sends my drawings, e.g. for someone who joined late.
  Future<int> resendMyShapes() async {
    var n = 0;
    for (final s in shapes) {
      if (!isMyShape(s)) continue;
      final r = s.copyWith(time: _resendTime(s.time));
      _shapes[r.key] = r;
      if (await _send(r.encode())) n++;
      await Future<void>.delayed(const Duration(seconds: 3));
    }
    unawaited(_persistShapes());
    return n;
  }

  // Geofences: each phone watches every teammate (and itself) against every
  // geofence and raises a local notification on entry/exit. Nothing extra
  // goes on air.

  final Map<String, bool> _inside = {};
  final List<TeamGeofenceEvent> _geoEvents = [];

  /// Recent geofence crossings, newest first.
  List<TeamGeofenceEvent> get geofenceEvents => _geoEvents.reversed.toList();

  void _checkGeofences(String who, String name, double lat, double lon) {
    for (final s in _shapes.values) {
      if (s.deleted || !s.isGeofence) continue;
      final k = '${s.key}|$who';
      final now = s.contains(lat, lon);
      final was = _inside[k];
      _inside[k] = now;
      if (was == null || was == now) continue;
      if ((now && !s.geofence.onEntry) || (!now && !s.geofence.onExit)) {
        continue;
      }
      final ev = TeamGeofenceEvent(
        time: DateTime.now(),
        fence: s.title,
        who: name,
        entered: now,
        lat: lat,
        lon: lon,
      );
      _geoEvents.add(ev);
      if (_geoEvents.length > 50) _geoEvents.removeAt(0);
      unawaited(
        NotificationService().showTeamAlert(
          id: k.hashCode,
          title: 'Geofence: ${ev.headline}',
          body: s.geofence.label,
        ),
      );
      notifyListeners();
    }
  }

  // ------------------------------------------------------------- CASEVAC

  static const _kCasevacs = 'team_casevac_v1';
  final Map<String, TeamCasevac> _casevacs = {};

  List<TeamCasevac> get casevacs =>
      _casevacs.values.where((c) => !c.deleted).toList()
        ..sort((a, b) => b.time.compareTo(a.time));

  bool isMyCasevac(TeamCasevac c) => c.authorKey4 == selfKey4;

  Future<void> _persistCasevacs() => _save(
    (p) => p.setStringList(_kCasevacs, [
      for (final c in _casevacs.values) base64Encode(c.encode()),
    ]),
  );

  void _onCasevac(TeamCasevac c) {
    final cur = _casevacs[c.key];
    if (cur != null && cur.deleted == c.deleted) return;
    _casevacs[c.key] = c;
    unawaited(_persistCasevacs());
    onCasevacChanged?.call(c);
    notifyListeners();
    if (!c.deleted) {
      unawaited(
        NotificationService().showTeamAlert(
          id: c.key.hashCode,
          title:
              '🚑 ${c.precedenceLabel} CASEVAC'
              '${c.place.isNotEmpty ? ' @${c.place}' : ''}',
          body: [
            '${c.totalPatients} patient${c.totalPatients == 1 ? '' : 's'}',
            _alertWhereLatLon(c.lat, c.lon),
          ].join(' · '),
        ),
      );
    } else {
      unawaited(NotificationService().cancelTeamAlert(c.key.hashCode));
    }
  }

  /// Sends a CASEVAC request three times (collisions happen; duplicates are
  /// dropped by key), optionally also as text.
  Future<TeamCasevac> requestCasevac(
    TeamCasevac draft, {
    bool alsoAsText = false,
  }) async {
    final c = TeamCasevac(
      authorKey4: selfKey4,
      requestId: _rng.nextInt(1 << 32),
      lat: draft.lat,
      lon: draft.lon,
      time: DateTime.now(),
      frequency: draft.frequency,
      callsign: draft.callsign.isEmpty ? callsign : draft.callsign,
      urgent: draft.urgent,
      urgentSurgical: draft.urgentSurgical,
      priority: draft.priority,
      routine: draft.routine,
      convenience: draft.convenience,
      equipment: draft.equipment,
      litter: draft.litter,
      ambulatory: draft.ambulatory,
      security: draft.security,
      marking: draft.marking,
      markingDetail: draft.markingDetail,
      usMilitary: draft.usMilitary,
      usCivilian: draft.usCivilian,
      nonUsMilitary: draft.nonUsMilitary,
      nonUsCivilian: draft.nonUsCivilian,
      epw: draft.epw,
      child: draft.child,
      terrain: draft.terrain,
      nbc: draft.nbc,
      place: draft.place,
      remarks: draft.remarks,
    );
    _casevacs[c.key] = c;
    unawaited(_persistCasevacs());
    onCasevacChanged?.call(c);
    notifyListeners();
    unawaited(() async {
      var repeat = 0;
      for (final delay in const [0, 20, 60]) {
        if (delay > 0) await Future<void>.delayed(Duration(seconds: delay));
        if (_casevacs[c.key]?.deleted != false) return;
        await _send(teamRepeatBytes(c.encode(), repeat++));
      }
    }());
    final ch = teamChannel;
    if (alsoAsText && ch != null) {
      try {
        await _connector.sendChannelMessage(ch, c.condensedText());
      } catch (_) {}
    }
    return c;
  }

  /// Closes a request (mine: tells the team; others': hides it here).
  Future<void> closeCasevac(TeamCasevac c) async {
    final d = c.copyWith(deleted: true, time: DateTime.now());
    _casevacs[c.key] = d;
    unawaited(_persistCasevacs());
    unawaited(NotificationService().cancelTeamAlert(c.key.hashCode));
    onCasevacChanged?.call(d);
    notifyListeners();
    if (isMyCasevac(c)) await _send(d.encode());
  }

  String _alertWhereLatLon(double lat, double lon) {
    final f = fix;
    if (f == null) {
      return '${lat.toStringAsFixed(5)}, ${lon.toStringAsFixed(5)}';
    }
    return teamRangeBearing(
      teamDistanceMeters(f.lat, f.lon, lat, lon),
      teamBearingDeg(f.lat, f.lon, lat, lon),
    );
  }

  // --------------------------------------------------------------- alerts

  final Map<String, TeamAlert> _alerts = {};
  final Set<String> _acknowledged = {};
  TeamAlert? _activeOwnAlert;

  TeamAlert? get activeOwnAlert => _activeOwnAlert;

  /// Teammates' active alerts, newest first.
  List<TeamAlert> get activeAlerts =>
      _alerts.values.where((a) => a.active).toList().reversed.toList();

  /// Active alerts this user hasn't dismissed yet (drives the alarm screen).
  List<TeamAlert> get unacknowledgedAlerts => [
    for (final a in activeAlerts)
      if (!_acknowledged.contains(a.key)) a,
  ];

  void acknowledge(TeamAlert a) {
    _acknowledged.add(a.key);
    notifyListeners();
  }

  // ------------------------------------------------------- quick replies

  final Map<String, List<TeamReplyHeard>> _replies = {};

  /// Replies heard (and sent) to the item with [refKey], oldest first:
  /// [teamReplyRefKey] of an alert, report or pin.
  List<TeamReplyHeard> repliesFor(String refKey) =>
      List.unmodifiable(_replies[refKey] ?? const []);

  /// A teammate answered something of this phone's: for a snackbar.
  void Function(TeamReplyHeard r, String refKey)? onReplyToMe;

  void _addReply(String refKey, TeamReplyHeard r) {
    final list = _replies.putIfAbsent(refKey, () => []);
    // One answer per person per item: the newest replaces theirs.
    list.removeWhere((x) => x.senderKey4 == r.senderKey4);
    list.add(r);
    if (_replies.length > 200) _replies.remove(_replies.keys.first);
  }

  void _onReply(TeamReply r) {
    final heard = TeamReplyHeard(
      senderKey4: r.senderKey4,
      callsign: r.callsign.isEmpty ? r.senderKey4 : r.callsign,
      code: r.code,
      arg: r.arg,
      at: DateTime.now(),
      own: false,
    );
    _addReply(r.refKey, heard);
    if (r.toKey4 == selfKey4) {
      onReplyToMe?.call(heard, r.refKey);
      unawaited(
        NotificationService().showTeamReply(
          id: r.refKey.hashCode ^ r.senderKey4.hashCode,
          title: '${heard.callsign}: ${r.code.wire(r.arg)}',
          body: switch (r.ref) {
            TeamReplyRef.alert => 'Answering your alert',
            TeamReplyRef.report => 'Answering your report',
            TeamReplyRef.pin => 'Answering your pin',
            TeamReplyRef.none => '',
          },
        ),
      );
    }
    notifyListeners();
  }

  /// Answers a teammate's alert, report or pin in one tap.
  Future<bool> sendReply({
    required TeamReplyRef ref,
    required String toKey4,
    required int refId,
    required TeamReplyCode code,
    int arg = 0,
  }) async {
    final r = TeamReply(
      senderKey4: selfKey4,
      toKey4: toKey4,
      ref: ref,
      refId: refId,
      code: code,
      arg: arg,
      callsign: callsign,
    );
    _addReply(
      r.refKey,
      TeamReplyHeard(
        senderKey4: selfKey4,
        callsign: callsign,
        code: code,
        arg: arg,
        at: DateTime.now(),
        own: true,
      ),
    );
    notifyListeners();
    return _send(r.encode());
  }

  void _onAlert(TeamAlert a) {
    final prev = _alerts[a.key];
    _alerts[a.key] = a;
    if (a.active && prev?.active != true) {
      unawaited(
        NotificationService().showTeamAlert(
          id: a.key.hashCode,
          title:
              '${a.type.label}: ${a.callsign.isEmpty ? a.senderKey4 : a.callsign}',
          body: a.note.isNotEmpty ? a.note : _alertWhere(a),
        ),
      );
    } else if (!a.active) {
      unawaited(NotificationService().cancelTeamAlert(a.key.hashCode));
    }
    onAlertChanged?.call(a);
    notifyListeners();
  }

  String _alertWhere(TeamAlert a) {
    final f = fix;
    if (a.lat == null || a.lon == null) return 'No position';
    if (f == null) {
      return '${a.lat!.toStringAsFixed(5)}, ${a.lon!.toStringAsFixed(5)}';
    }
    return teamRangeBearing(
      teamDistanceMeters(f.lat, f.lon, a.lat!, a.lon!),
      teamBearingDeg(f.lat, f.lon, a.lat!, a.lon!),
    );
  }

  /// Raises an alert to the team. It is sent three times (radio collisions
  /// happen), then rides on every position update until cancelled.
  Future<void> raiseAlert(TeamAlertType type, {String note = ''}) async {
    final f = fix;
    final a = TeamAlert(
      senderKey4: selfKey4,
      alertId: _rng.nextInt(1 << 16),
      active: true,
      type: type,
      lat: f?.lat,
      lon: f?.lon,
      accuracyM: f?.accuracy.round() ?? 0,
      callsign: callsign,
      note: note,
    );
    _activeOwnAlert = a;
    onAlertChanged?.call(a);
    notifyListeners();
    var repeat = 0;
    for (final delay in const [0, 15, 45]) {
      if (_activeOwnAlert?.alertId != a.alertId) return;
      if (delay > 0) await Future<void>.delayed(Duration(seconds: delay));
      if (_activeOwnAlert?.alertId != a.alertId) return;
      // Each repeat's bytes differ, or the mesh drops it as already seen.
      await _send(a.withNonce(repeat++).encode());
    }
  }

  Future<void> cancelAlert() async {
    final a = _activeOwnAlert;
    if (a == null) return;
    _activeOwnAlert = null;
    final c = TeamAlert(
      senderKey4: a.senderKey4,
      alertId: a.alertId,
      active: false,
      type: a.type,
      lat: a.lat,
      lon: a.lon,
      callsign: a.callsign,
      note: a.note,
    );
    onAlertChanged?.call(c);
    notifyListeners();
    await _send(c.withNonce(0).encode());
    await Future<void>.delayed(const Duration(seconds: 10));
    await _send(c.withNonce(1).encode());
  }

  // ---------------------------------------------------------- receiving

  // What has arrived, for the Team screen when nobody shows up: none at all
  // (nothing reaches this radio), or team data on another channel (the team
  // channel differs between phones).
  int _packetsHeard = 0;
  DateTime? _lastPacketAt;
  int _otherChannelPackets = 0;
  int? _otherChannel;

  /// Team payloads heard on the team channel this session.
  int get packetsHeard => _packetsHeard;
  DateTime? get lastPacketAt => _lastPacketAt;

  /// Team payloads heard on a channel that isn't the team channel, and the
  /// last such channel's slot.
  int get otherChannelPackets => _otherChannelPackets;
  int? get otherChannel => _otherChannel;

  // ---------------------------------------------------- other teams

  /// Channel slots of other teams whose members are shown on the map.
  Set<int> _shownTeams = {};
  final Map<int, int> _teamColors = {};
  final Map<String, TeamMember> _otherMembers = {};

  static const _ringDefaults = [
    TeamColor.cyan,
    TeamColor.yellow,
    TeamColor.magenta,
    TeamColor.green,
    TeamColor.red,
    TeamColor.purple,
    TeamColor.blue,
    TeamColor.orange,
  ];

  /// The colour that marks a team on the map.
  TeamColor teamColorFor(int channelIndex) => TeamColor.fromIndex(
    _teamColors[channelIndex] ??
        _ringDefaults[channelIndex % _ringDefaults.length].index,
  );

  bool isTeamShown(int channelIndex) =>
      channelIndex == teamChannel?.index || _shownTeams.contains(channelIndex);

  /// True when members of another team are on the map, so markers need a
  /// team colour to tell the teams apart.
  bool get showingOtherTeams => _shownTeams.isNotEmpty;

  /// Members of other shown teams who aren't also in the active team.
  List<TeamMember> get otherMapMembers => [
    for (final m in _otherMembers.values)
      if (!_members.containsKey(m.key4) &&
          m.freshness != TeamFreshness.lost &&
          m.position.hasPosition)
        m,
  ];

  Future<void> setTeamShown(int channelIndex, bool shown) async {
    if (shown) {
      _shownTeams.add(channelIndex);
    } else {
      _shownTeams.remove(channelIndex);
      _otherMembers.removeWhere((_, m) => m.channelIndex == channelIndex);
    }
    notifyListeners();
    await _save(
      (p) => p.setStringList(_kShownTeams, [
        for (final i in _shownTeams) '$i',
      ]),
    );
  }

  Future<void> setTeamColor(int channelIndex, TeamColor color) async {
    _teamColors[channelIndex] = color.index;
    notifyListeners();
    await _save(
      (p) => p.setStringList(_kTeamColors, [
        for (final e in _teamColors.entries) '${e.key}:${e.value}',
      ]),
    );
  }

  /// Drops what is kept for a team that was removed from the radio.
  Future<void> forgetTeam(int channelIndex) async {
    _shownTeams.remove(channelIndex);
    _teamColors.remove(channelIndex);
    _otherMembers.removeWhere((_, m) => m.channelIndex == channelIndex);
    notifyListeners();
    await _save((p) {
      p.setStringList(_kShownTeams, [for (final i in _shownTeams) '$i']);
      p.setStringList(_kTeamColors, [
        for (final e in _teamColors.entries) '${e.key}:${e.value}',
      ]);
    });
  }

  void _onOtherTeamPayload(Uint8List p, int channelIndex) {
    final peek = teamPeek(p);
    if (peek == null) return;
    final (type, sender) = peek;
    if (sender == selfKey4 || type != teamMsgPosition) return;
    final pos = TeamPosition.tryParse(p);
    if (pos == null) return;
    final prev = _otherMembers[pos.senderKey4];
    // A no-position beacon keeps the last known spot.
    final kept = !pos.hasPosition && prev != null && prev.position.hasPosition
        ? _withPosition(pos, prev.position)
        : pos;
    _otherMembers[pos.senderKey4] = TeamMember(
      key4: pos.senderKey4,
      position: kept,
      heard: DateTime.now(),
      channelIndex: channelIndex,
    );
    notifyListeners();
  }

  void _onFrame(Uint8List frame) {
    if (frame.isEmpty || frame[0] != respCodeChannelDataRecv) return;
    final parsed = parseChannelDataFrame(frame);
    if (parsed == null || parsed.dataType != teamChannelDataType) return;
    final ch = teamChannel;
    if (ch == null || parsed.channelIndex != ch.index) {
      if (_shownTeams.contains(parsed.channelIndex)) {
        _onOtherTeamPayload(parsed.payload, parsed.channelIndex);
        return;
      }
      _otherChannelPackets++;
      _otherChannel = parsed.channelIndex;
      notifyListeners();
      return;
    }
    _packetsHeard++;
    _lastPacketAt = DateTime.now();
    handlePayload(parsed.payload);
  }

  /// Handles one team payload (exposed for tests).
  @visibleForTesting
  void handlePayload(Uint8List p) {
    final peek = teamPeek(p);
    if (peek == null) return;
    final (type, sender) = peek;
    if (sender == selfKey4) return;
    onTeamPayload?.call(p, false);
    switch (type) {
      case teamMsgPosition:
        final pos = TeamPosition.tryParse(p);
        if (pos != null) _onPosition(pos);
      case teamMsgAlert:
        final a = TeamAlert.tryParse(p);
        if (a != null) _onAlert(a);
      case teamMsgMarker:
        final m = TeamMarker.tryParse(p);
        if (m != null) _onMarker(m);
      case teamMsgReport:
        final r = TeamReport.tryParse(p);
        if (r != null) _onReport(r);
      case teamMsgRole:
        final d = TeamRoleDef.tryParse(p);
        if (d != null) _onRoleDef(d);
      case teamMsgShape:
        final sh = TeamShape.tryParse(p);
        if (sh != null) _onShape(sh);
      case teamMsgCasevac:
        final c = TeamCasevac.tryParse(p);
        if (c != null) _onCasevac(c);
      case teamMsgPoint:
        final pt = TeamPoint.tryParse(p);
        if (pt != null) _onPoint(pt);
      case teamMsgAtakShape:
        final ash = TeamAtakShape.tryParse(p);
        if (ash != null) _onAtakShape(ash);
      case teamMsgReply:
        final r = TeamReply.tryParse(p);
        if (r != null) _onReply(r);
      case teamMsgChunk:
        final blob = _chunks.accept(p);
        if (blob == null) return;
        if (blob.isCot) {
          onRawCot?.call(blob.text, blob.senderKey4);
        } else {
          onFileReceived?.call(blob);
        }
    }
  }

  @override
  void dispose() {
    _heardBeacon?.cancel();
    if (_connector.teamChannelHeardObserver == _onChannelHeard) {
      _connector.teamChannelHeardObserver = null;
    }
    if (_trackDirty) {
      final enc = encodeTeamTrack(_myTrack);
      unawaited(_save((p) => p.setString(_kMyTrack, enc)));
    }
    if (_membersDirty) _saveMembers(now: true);
    _tick.cancel();
    _roleShareTimer?.cancel();
    unawaited(_sub.cancel());
    unawaited(_gpsSub?.cancel());
    _connector.removeListener(_onConnectorChanged);
    if (_connector.teamCompatTextInterceptor == compat.onChannelText) {
      _connector.teamCompatTextInterceptor = null;
    }
    super.dispose();
  }
}

/// Compact text form of a track: "lat,lon,epochSeconds;..." (5 decimals).
String encodeTeamTrack(List<(double, double, DateTime)> t) => [
  for (final p in t)
    '${p.$1.toStringAsFixed(5)},${p.$2.toStringAsFixed(5)},'
        '${p.$3.millisecondsSinceEpoch ~/ 1000}',
].join(';');

List<(double, double, DateTime)> decodeTeamTrack(String s) {
  final out = <(double, double, DateTime)>[];
  if (s.isEmpty) return out;
  for (final part in s.split(';')) {
    final f = part.split(',');
    if (f.length != 3) continue;
    final a = double.tryParse(f[0]), b = double.tryParse(f[1]);
    final t = int.tryParse(f[2]);
    if (a == null || b == null || t == null) continue;
    out.add((a, b, DateTime.fromMillisecondsSinceEpoch(t * 1000)));
  }
  return out;
}

/// Length of a track in metres.
double teamTrackLength(List<(double, double, DateTime)> t) {
  var d = 0.0;
  for (var i = 1; i < t.length; i++) {
    d += teamDistanceMeters(t[i - 1].$1, t[i - 1].$2, t[i].$1, t[i].$2);
  }
  return d;
}

/// A quick reply heard on the team channel (or sent from here).
class TeamReplyHeard {
  final String senderKey4;
  final String callsign;
  final TeamReplyCode code;
  final int arg;
  final DateTime at;
  final bool own;
  const TeamReplyHeard({
    required this.senderKey4,
    required this.callsign,
    required this.code,
    required this.arg,
    required this.at,
    required this.own,
  });
}
