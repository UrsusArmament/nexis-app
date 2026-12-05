import 'package:flutter/material.dart';

import '../nexis/start_screen.dart';
import '../screens/channels_screen.dart';
import '../screens/contacts_screen.dart';
import '../screens/dms_screen.dart';
import '../screens/map_screen.dart';
import 'route_transitions.dart';

/// Shows the main screens as the only route once a radio has connected.
void navigateToMainAfterConnect(BuildContext context) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const NexisStartScreen()),
    (_) => false,
  );
}

/// The main tabs, left to right in the bottom bar. Tactical opens as a screen
/// of its own (QuickSwitchBar does that).
abstract final class MainTab {
  /// Direct conversations with people, unread ones first (DmsScreen).
  static const dms = 0;
  static const contacts = 1;
  static const nodes = 2;
  static const channels = 3;
  static const map = 4;
  static const tactical = 5;
}

/// Switches to main tab [index] from tab [current]: replaces this screen with
/// that tab's, as the bottom bar does. Nothing for the tab already showing.
void switchMainTab(BuildContext context, int index, {required int current}) {
  FocusManager.instance.primaryFocus?.unfocus();
  if (index == current) return;
  final Widget? page = switch (index) {
    MainTab.dms => const DmsScreen(hideBackButton: true),
    MainTab.contacts => const ContactsScreen(hideBackButton: true),
    MainTab.nodes => const ContactsScreen(
      hideBackButton: true,
      scope: ContactsScope.nodes,
    ),
    MainTab.channels => const ChannelsScreen(hideBackButton: true),
    MainTab.map => const MapScreen(hideBackButton: true),
    _ => null,
  };
  if (page == null) return;
  Navigator.pushReplacement(context, buildQuickSwitchRoute(page));
}
