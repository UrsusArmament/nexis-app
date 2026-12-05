// NEXIS: a radio set to put its location in adverts shows where it is to
// anyone listening, whatever the team key. Warn, and offer to turn it off.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';

/// Whether the connected radio's adverts carry its location.
bool nexisLocationPublic(MeshCoreConnector c) =>
    c.isConnected && c.advertLocationPolicy != 0;

/// Turns location adverts off, leaving the radio's other settings as they are.
Future<void> nexisHideLocation(MeshCoreConnector c) => c.setTelemetryModeBase(
  c.telemetryModeBase,
  c.telemetryModeLoc,
  c.telemetryModeEnv,
  0,
  c.multiAcks,
);

/// Asks about YOUR radio, if its location is public. Called after joining or
/// creating a team.
Future<void> nexisCheckPublicLocation(BuildContext context) async {
  final connector = context.read<MeshCoreConnector>();
  if (!nexisLocationPublic(connector)) return;
  final off = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: const Text('YOUR radio is broadcasting its location'),
      content: const Text(
        'Your radio puts its location in public adverts, so anyone listening '
        'can see where you are, not just your team.\n\n'
        'Your team still gets your position with this turned off.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: const Text('Leave on'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: const Text('Turn off (recommended)'),
        ),
      ],
    ),
  );
  if (off == true) await nexisHideLocation(connector);
}
