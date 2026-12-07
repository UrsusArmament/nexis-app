// NEXIS: the "Status" button at the top right of the map - green, orange or
// red for whether this radio is working for the team; tap for the reasons.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../team/team_screen.dart';
import '../team/team_service.dart';
import '../team/watch_feed.dart';
import 'location_warning.dart';

enum NexisStatusLevel { ok, warning, error }

/// Red: no team traffic is possible. Yellow: it works, with a shortcoming.
/// The text is the first problem in the order a user would fix it.
(NexisStatusLevel, String) nexisStatus({
  required bool connected,
  required bool teamSetUp,
  required bool firmwareOk,
  required bool hasPosition,
  required bool sharing,
  required int teammates,
  bool myLocationPublic = false,
  List<String> publicTeammates = const [],
  Duration? radioGpsQuiet,
}) {
  if (!connected) return (NexisStatusLevel.error, 'No radio');
  if (!teamSetUp) return (NexisStatusLevel.error, 'No team');
  if (!firmwareOk) return (NexisStatusLevel.error, 'Update radio');
  if (myLocationPublic) {
    return (NexisStatusLevel.warning, 'Your location is public');
  }
  if (!sharing) return (NexisStatusLevel.warning, 'Not sharing');
  if (radioGpsQuiet != null) {
    return (
      NexisStatusLevel.warning,
      'Radio GPS silent ${radioGpsQuiet.inMinutes} min',
    );
  }
  if (!hasPosition) return (NexisStatusLevel.warning, 'No GPS');
  if (publicTeammates.isNotEmpty) {
    return (
      NexisStatusLevel.warning,
      '${publicTeammates.join(', ')}: location is public',
    );
  }
  if (teammates == 0) {
    return (NexisStatusLevel.warning, 'No teammates heard');
  }
  return (NexisStatusLevel.ok, 'Everything is working');
}

Color _levelColor(NexisStatusLevel level) => switch (level) {
  NexisStatusLevel.ok => Colors.green,
  NexisStatusLevel.warning => const Color(0xFFF97316),
  NexisStatusLevel.error => const Color(0xFFD32F2F),
};

IconData _levelIcon(NexisStatusLevel level) => switch (level) {
  NexisStatusLevel.ok => Icons.check_circle,
  NexisStatusLevel.warning => Icons.warning_amber,
  NexisStatusLevel.error => Icons.error,
};

/// Teammates heard recently enough to count (not "Not heard lately").
int _teammates(TeamService team) => team.allMembers
    .where((m) => m.freshness != TeamFreshness.lost)
    .length;

/// Recently heard teammates whose radios say their location is public.
List<String> _publicTeammates(TeamService team) => [
  for (final m in team.allMembers)
    if (m.freshness != TeamFreshness.lost && m.position.publicLocation)
      m.callsign,
];

(NexisStatusLevel, String) _statusOf(
  MeshCoreConnector connector,
  TeamService team,
) => nexisStatus(
  connected: connector.isConnected,
  teamSetUp: team.enabled && team.teamChannel != null,
  firmwareOk: connector.supportsChannelData,
  hasPosition: team.fix != null,
  sharing: team.sharePosition,
  teammates: _teammates(team),
  myLocationPublic: nexisLocationPublic(connector),
  publicTeammates: _publicTeammates(team),
  radioGpsQuiet: team.radioGpsStalled ? team.radioGpsQuietFor : null,
);

/// Rebuilds on changes, and every few seconds since a GPS fix can go stale
/// without anything saying so.
class _Live extends StatefulWidget {
  final Widget Function(BuildContext, MeshCoreConnector, TeamService) builder;
  const _Live(this.builder);

  @override
  State<_Live> createState() => _LiveState();
}

class _LiveState extends State<_Live> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final team = context.watch<TeamService?>();
    if (team == null) return const SizedBox.shrink();
    return widget.builder(context, context.watch<MeshCoreConnector>(), team);
  }
}

class NexisStatusPill extends StatelessWidget {
  final bool expanded;
  final VoidCallback onTap;
  const NexisStatusPill({
    super.key,
    required this.expanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => _Live((context, connector, team) {
    final (level, reason) = _statusOf(connector, team);
    final unseen = context.watch<WatchFeedService?>()?.unseenCount ?? 0;
    // White on red, black on green and orange, so the word stays readable.
    final ink = level == NexisStatusLevel.error ? Colors.white : Colors.black;
    final button = Tooltip(
      message: reason,
      child: Material(
        color: _levelColor(level),
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 46),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // The shape differs too, for anyone who can't tell the
                // colours apart.
                Icon(_levelIcon(level), size: 18, color: ink),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    'Status',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                ),
                const SizedBox(width: 2),
                Icon(
                  expanded ? Icons.expand_less : Icons.expand_more,
                  size: 16,
                  color: ink,
                ),
              ],
            ),
          ),
        ),
      ),
    );
    // Unread watch reports, so they show without opening the panel.
    return Badge(
      isLabelVisible: unseen > 0,
      label: Text('$unseen'),
      backgroundColor: Colors.white,
      textColor: Colors.black,
      child: button,
    );
  });
}

/// What opens under the pill: each check, what to do about a failed one, and
/// the old node counts and legend on request.
class NexisStatusPanel extends StatefulWidget {
  final Widget nodes;
  const NexisStatusPanel({super.key, required this.nodes});

  @override
  State<NexisStatusPanel> createState() => _NexisStatusPanelState();
}

class _NexisStatusPanelState extends State<NexisStatusPanel> {
  bool _showNodes = false;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    mainAxisSize: MainAxisSize.min,
    children: [
      _Live((context, connector, team) {
        final connected = connector.isConnected;
        final hasTeam = team.enabled && team.teamChannel != null;
        final fix = team.fix;
        final count = _teammates(team);
        final live = team.allMembers
            .where((m) => m.freshness == TeamFreshness.live)
            .length;
        final unseen = context.watch<WatchFeedService?>()?.unseenCount ?? 0;
        Widget row(
          bool ok,
          String title,
          String detail, {
          bool critical = false,
        }) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Builder(
                builder: (_) {
                  final level = ok
                      ? NexisStatusLevel.ok
                      : critical
                      ? NexisStatusLevel.error
                      : NexisStatusLevel.warning;
                  return Icon(
                    _levelIcon(level),
                    size: 18,
                    color: _levelColor(level),
                  );
                },
              ),
              const SizedBox(width: 8),
              Expanded(child: Text('$title: $detail')),
            ],
          ),
        );
        return Container(
          width: 270,
          margin: const EdgeInsets.only(top: 6),
          child: Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  row(
                    connected && connector.supportsChannelData,
                    'Radio',
                    !connected
                        ? 'not connected. Reconnect it.'
                        : connector.supportsChannelData
                        ? 'connected'
                        : 'firmware too old, needs 1.15 or newer',
                    critical: true,
                  ),
                  row(
                    hasTeam,
                    'Team',
                    hasTeam ? team.teamChannel!.name : 'join or create one',
                    critical: true,
                  ),
                  row(
                    fix != null && !team.radioGpsStalled,
                    'GPS',
                    team.radioGpsStalled
                        ? 'radio GPS has sent no new position for '
                              '${team.radioGpsQuietFor!.inMinutes} min. Check '
                              'the module, or get a clear view of the sky.'
                        : switch (fix?.source) {
                      TeamFixSource.phone =>
                        'this device, ±${fix!.accuracy.round()} m',
                      TeamFixSource.radio => 'from the radio',
                      TeamFixSource.atak => 'from ATAK',
                      _ => 'no position. Get a clear view of the sky.',
                    },
                  ),
                  row(
                    hasTeam && team.sharePosition,
                    'Sharing',
                    hasTeam && team.sharePosition ? 'on' : 'off',
                  ),
                  row(
                    count > 0,
                    'Teammates',
                    '$live live, $count heard in the last 20 min',
                  ),
                  if (nexisLocationPublic(connector)) ...[
                    row(false, 'YOUR radio', 'location is public'),
                    TextButton(
                      onPressed: () => unawaited(nexisHideLocation(connector)),
                      child: const Text('Turn off my location adverts'),
                    ),
                  ],
                  for (final name in _publicTeammates(team))
                    row(
                      false,
                      'TEAMMATE $name',
                      'location is public. Ask them to turn it off.',
                    ),
                  if (unseen > 0)
                    TextButton.icon(
                      icon: const Icon(Icons.visibility_outlined),
                      label: Text('New watch reports: $unseen'),
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          // 3 is the Watch tab.
                          builder: (_) =>
                              const TeamScreen(initialTab: 3, fromMap: true),
                        ),
                      ),
                    ),
                  const SizedBox(height: 6),
                  FilledButton.tonal(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        // 4 is the Setup tab.
                        builder: (_) =>
                            const TeamScreen(initialTab: 4, fromMap: true),
                      ),
                    ),
                    child: const Text('Team setup'),
                  ),
                  TextButton(
                    onPressed: () => setState(() => _showNodes = !_showNodes),
                    child: Text(
                      _showNodes ? 'Hide map legend' : 'Map legend and counts',
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
      if (_showNodes) widget.nodes,
    ],
  );
}
