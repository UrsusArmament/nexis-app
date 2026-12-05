// NEXIS: "Wipe everything" - team keys off the radio, then all app data.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../storage/history_store.dart';
import '../storage/prefs_manager.dart';
import '../team/team_service.dart';
import 'wipe_files_stub.dart' if (dart.library.io) 'wipe_files_io.dart';

/// Removes every channel but Public from the radio. False if any could not
/// be confirmed gone (or there is no radio to ask).
Future<bool> _wipeRadioKeys(MeshCoreConnector connector) async {
  Future<bool> synced() async {
    for (var t = 0; t < 150; t++) {
      if (!connector.isConnected) return false;
      if (connector.hasLoadedChannels && !connector.isSyncingChannels) {
        return true;
      }
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    return false;
  }

  if (!await synced()) return false;
  final slots = [
    for (final c in connector.channels)
      if (!c.isPublicChannel) c.index,
  ];
  for (final slot in slots) {
    try {
      await connector.deleteChannel(slot);
    } catch (e) {
      debugPrint('wipe channel $slot: $e');
    }
  }
  return await synced() && connector.channels.every((c) => c.isPublicChannel);
}

Future<bool> _ask(
  BuildContext context,
  String title,
  String body,
  String action,
) async =>
    await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(body)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(c, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;

const _radioWarning =
    'This deletes:\n\n'
    '• Team keys and every channel except Public, from the connected radio\n'
    '• All messages, contacts and saved radio data in this app\n'
    '• Pins, drawings, reports, alerts and track history\n'
    '• Your callsign, team setup and all app settings\n'
    '• Saved maps\n\n'
    'It does NOT delete the radio\'s own name, contacts or identity, files '
    'you exported, or keys other people hold. A radio you are not connected '
    'to keeps its keys.';

const _deviceOnlyWarning =
    'Only the data on this device can be deleted:\n\n'
    '• Messages, contacts and saved radio data in this app\n'
    '• Pins, drawings, reports, alerts and track history\n'
    '• Your callsign, team setup and all app settings\n'
    '• Saved maps\n\n'
    'KEYS WILL REMAIN ON THE RADIO. To remove them, cancel, connect the '
    'radio, then wipe.';

/// Warns, asks twice, wipes and closes the app.
Future<void> showNexisWipe(BuildContext context) async {
  final connector = context.read<MeshCoreConnector>();
  final team = context.read<TeamService>();
  final connected = connector.isConnected;

  if (!await _ask(
    context,
    connected ? 'Wipe everything?' : 'No radio connected',
    connected ? _radioWarning : _deviceOnlyWarning,
    'Continue',
  )) {
    return;
  }
  if (!context.mounted) return;
  if (!await _ask(
    context,
    'Are you sure?',
    'This cannot be undone. NEXIS Mesh will close when it finishes.',
    'Wipe everything',
  )) {
    return;
  }
  if (!context.mounted) return;

  void busy() => unawaited(
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(),
              SizedBox(width: 16),
              Text('Wiping…'),
            ],
          ),
        ),
      ),
    ),
  );

  busy();
  // Stop sharing before anything is removed.
  await team.configure(enabled: false);
  final radioClean = connected && await _wipeRadioKeys(connector);
  if (connected && !radioClean) {
    if (!context.mounted) return;
    Navigator.of(context, rootNavigator: true).pop();
    if (!await _ask(
      context,
      'Radio keys may remain',
      'The app could not confirm that every key was removed from the radio. '
          'Cancel to check the Channels screen, or wipe the app data anyway.',
      'Wipe app data',
    )) {
      return;
    }
    if (!context.mounted) return;
    busy();
  }

  try {
    await connector.disconnect();
  } catch (e) {
    debugPrint('wipe disconnect: $e');
  }
  try {
    final history = HistoryStore.instance;
    for (final key in await history.getKeys()) {
      await history.remove(key);
    }
    // The database must be closed before its file can be deleted.
    await (history as dynamic).close();
  } catch (e) {
    debugPrint('wipe history: $e');
  }
  await PrefsManager.instance.clear();
  try {
    final failed = await nexisWipeFiles();
    if (failed.isNotEmpty) debugPrint('wipe left: $failed');
  } catch (e) {
    debugPrint('wipe files: $e');
  }
  // Close at once, so nothing still in memory is written back.
  nexisCloseApp();
}
