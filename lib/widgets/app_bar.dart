import 'package:flutter/material.dart';
import '../team/team_service.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/widgets/battery_indicator.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import 'connect_sheet.dart';
import 'media_mesh_nearby_icon.dart';
import '../nexis/appearance.dart';
import 'radio_stats_entry.dart';
import 'snr_indicator.dart';

class AppBarTitle extends StatelessWidget {
  final String title;
  final Widget? leading;
  final Widget? trailing;
  final bool indicators;
  final bool showBatteryIndicator;
  final bool subtitle;

  /// NEXIS: lead the title with the team callsign, in bold.
  final bool showCallsign;

  /// NEXIS: centre the title, as on the main tabs.
  final bool centered;
  const AppBarTitle(
    this.title, {
    this.leading,
    this.trailing,
    this.indicators = true,
    this.showBatteryIndicator = true,
    this.subtitle = true,
    this.showCallsign = false,
    this.centered = false,
    super.key,
  });

  /// A callsign must stay readable beside the brand: shrink, don't cut.
  Widget _fit(Widget text) =>
      showCallsign ? FittedBox(fit: BoxFit.scaleDown, child: text) : text;

  @override
  Widget build(BuildContext context) {
    final connector = context.watch<MeshCoreConnector>();
    final selfName = connector.selfName;
    final callsign = showCallsign
        ? context.watch<TeamService>().callsignSetting
        : '';

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.hasBoundedWidth
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final compact = availableWidth < 170;
        final connected = connector.isConnected;
        final reconnecting =
            !connected &&
            (connector.state == MeshCoreConnectionState.connecting ||
                connector.isAutoReconnectScheduled);
        final offlineName = connector.lastRadioName;
        final subtitleText = !subtitle || compact
            ? null
            : connected
            ? selfName
            : offlineName != null && offlineName.isNotEmpty
            ? context.l10n.appBar_offlineSubtitle(offlineName)
            : context.l10n.appBar_offline;
        final showBattery = showBatteryIndicator && availableWidth >= 60;
        final showSnr = availableWidth >= 110;
        final showRepeater = availableWidth >= 260;
        final showIndicators =
            connected && (showBattery || showSnr) && indicators;
        final showConnect = !connected && indicators;

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            leading ?? const SizedBox.shrink(),
            Expanded(
              child: Column(
                crossAxisAlignment: centered
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _fit(
                    Text.rich(
                    TextSpan(
                      children: [
                        if (callsign.isNotEmpty) ...[
                          TextSpan(
                            text: callsign,
                            style: const TextStyle(fontWeight: FontWeight.w900),
                          ),
                          const TextSpan(text: ' - '),
                        ],
                        TextSpan(text: title),
                      ],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (subtitleText != null)
                    Text(
                      subtitleText,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            if (showIndicators) const SizedBox(width: 6),
            if (showIndicators)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showBattery) BatteryIndicator(connector: connector),
                  if (showSnr) SNRIndicator(connector: connector),
                  const MediaMeshNearbyIcon(compact: true),
                  if (nexisDiagnosticsInHeader &&
                      connector.supportsCompanionRadioStats)
                    const RadioStatsIconButton(compact: true),
                  if (showRepeater) RepeaterLabel(connector: connector),
                ],
              ),
            if (showConnect) const SizedBox(width: 6),
            if (showConnect)
              reconnecting
                  ? _ReconnectingChip(compact: availableWidth < 220)
                  : ConnectButton(iconOnly: availableWidth < 220),
            trailing ?? const SizedBox.shrink(),
          ],
        );
      },
    );
  }
}

class _ReconnectingChip extends StatelessWidget {
  final bool compact;

  const _ReconnectingChip({required this.compact});

  @override
  Widget build(BuildContext context) {
    final label = context.l10n.appBar_reconnecting;
    final scheme = Theme.of(context).colorScheme;
    const spinner = SizedBox.square(
      dimension: 18,
      child: CircularProgressIndicator(strokeWidth: 2.5),
    );
    // Tapping still opens the sheet, which offers "Stop reconnecting".
    return Tooltip(
      message: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: () => showConnectSheet(context),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                spinner,
                if (!compact) ...[
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
