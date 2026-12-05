import 'package:flutter/material.dart';

import '../screens/map_screen.dart';
import '../storage/prefs_manager.dart';
import '../team/team_screen.dart';
import '../team/team_service.dart';

/// NEXIS: the first screen once there is a radio. It is the map; until a team
/// channel and callsign have been chosen, team setup opens on top of it.
class NexisStartScreen extends StatefulWidget {
  const NexisStartScreen({super.key});

  @override
  State<NexisStartScreen> createState() => _NexisStartScreenState();
}

class _NexisStartScreenState extends State<NexisStartScreen> {
  @override
  void initState() {
    super.initState();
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
