import 'package:flutter/material.dart';
import '../team/team_service.dart';
import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/widgets/battery_indicator.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n.dart';
import 'connect_sheet.dart';
import 'media_mesh_nearby_icon.dart';
import 'mesh_ui.dart';
import '../utils/dialog_utils.dart';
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

  /// Lead the title with the team callsign, in bold.
  final bool showCallsign;

  /// Centre the title, as on the main tabs.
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
            // Too tight on a narrow header; the battery and signal readings
            // already show the radio is connected there.
            if (connected && indicators && availableWidth >= 340) ...[
              if (showIndicators) const SizedBox(width: 6),
              _ConnectedChip(compact: availableWidth < 480),
            ],
            trailing ?? const SizedBox.shrink(),
          ],
        );
      },
    );
  }
}

/// Green status chip shown in place of the Connect button once a radio is
/// connected.
class _ConnectedChip extends StatelessWidget {
  final bool compact;

  const _ConnectedChip({required this.compact});

  static const _green = Color(0xFF2E9E5B);

  @override
  Widget build(BuildContext context) {
    final label = context.l10n.common_connected;
    return Tooltip(
      message: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(4),
        onTap: () => _showDetails(context),
        child: Container(
        constraints: const BoxConstraints(minHeight: 36),
        padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 12),
        decoration: BoxDecoration(
          color: _green.withValues(alpha: 0.16),
          border: Border.all(color: _green),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.link, size: 18, color: _green),
            if (!compact) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: _green,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
      ),
    );
  }

  static String _transportName(MeshCoreConnector c) =>
      switch (c.activeTransport) {
        MeshCoreTransportType.usb => 'USB',
        MeshCoreTransportType.tcp => 'TCP',
        _ => 'Bluetooth',
      };

  // Shows the connected radio and offers to disconnect it.
  void _showDetails(BuildContext screenContext) {
    final connector = screenContext.read<MeshCoreConnector>();
    final l10n = screenContext.l10n;
    final name = connector.selfName?.trim();
    final shown = (name != null && name.isNotEmpty)
        ? name
        : connector.deviceDisplayName;
    showMeshSheet<void>(
      screenContext,
      builder: (sheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Icon(Icons.link, color: _green),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      shown,
                      style: Theme.of(sheet).textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${l10n.common_connected} \u00b7 ${_transportName(connector)}',
                style: Theme.of(sheet).textTheme.bodySmall?.copyWith(
                  color: _green,
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: Text(l10n.common_disconnect),
                onPressed: () {
                  Navigator.of(sheet).pop();
                  showDisconnectDialog(screenContext, connector);
                },
              ),
            ],
          ),
        ),
      ),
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
