import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';

import '../screens/map_screen.dart';
import '../storage/prefs_manager.dart';
import '../team/team_screen.dart';
import '../team/team_service.dart';
import 'auto_connect.dart';
import 'ble_pin.dart';

/// NEXIS: the first screen once there is a radio. It is the map; until a team
/// channel and callsign have been chosen, team setup opens on top of it.
class NexisStartScreen extends StatefulWidget {
  const NexisStartScreen({super.key});

  @override
  State<NexisStartScreen> createState() => _NexisStartScreenState();
}

class _NexisStartScreenState extends State<NexisStartScreen> {
  MeshCoreConnector? _connector;
  bool _asking = false;

  /// Asks for a new Bluetooth PIN once the radio says it still has its first.
  void _checkPin() {
    final connector = _connector;
    if (_asking || connector == null || !nexisShouldAskForPin(connector)) {
      return;
    }
    _asking = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (mounted) await showNexisPinPrompt(context);
      _asking = false;
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  @override
  void dispose() {
    _connector?.removeListener(_checkPin);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _connector = context.read<MeshCoreConnector>()..addListener(_checkPin);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(nexisAutoConnect(context));
    });
    // After team setup has opened, so the question lands on top of it.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => scheduleMicrotask(_checkPin),
    );
    if (TeamService.isSetUp(PrefsManager.instance)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          // 4 is the Setup tab.
          builder: (_) => const TeamScreen(initialTab: 4, fromMap: true),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) => const MapScreen(hideBackButton: true);
}
