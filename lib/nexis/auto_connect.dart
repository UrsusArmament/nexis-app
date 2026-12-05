// NEXIS: when the app opens, connect to the last radio used.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../helpers/snack_bar_builder.dart';

bool _tried = false;

/// Tries once per launch. Does nothing if no radio has been used, or one is
/// already connected or connecting.
Future<void> nexisAutoConnect(BuildContext context) async {
  if (_tried) return;
  _tried = true;
  final connector = context.read<MeshCoreConnector>();
  final radio = connector.lastRadio;
  final name = connector.lastRadioName ?? 'your radio';
  if (radio == null ||
      connector.state != MeshCoreConnectionState.disconnected ||
      !(radio.canReconnectBle ||
          radio.canReconnectTcp ||
          radio.canReconnectUsb)) {
    return;
  }
  final messenger = ScaffoldMessenger.of(context);
  showDismissibleSnackBar(
    context,
    content: Text('Connecting to $name…'),
    duration: const Duration(seconds: 20),
    action: SnackBarAction(
      label: 'Cancel',
      onPressed: () => unawaited(connector.disconnect(manual: true)),
    ),
  );
  var connected = false;
  try {
    connected = await connector.reconnectToLastRadio();
  } catch (e) {
    debugPrint('auto-connect: $e'); // Bluetooth off, for example
  }
  messenger.hideCurrentSnackBar();
  if (!context.mounted) return;
  if (!connected && !connector.isConnected) {
    showDismissibleSnackBar(
      context,
      content: Text('Could not connect to $name.'),
    );
  }
}
