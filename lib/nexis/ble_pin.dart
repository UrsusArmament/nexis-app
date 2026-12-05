// NEXIS: changing the radio's Bluetooth PIN. A radio without a screen ships
// with 123456, and whoever can pair with a radio can read its team key.
// A new PIN stops casual attempts, not someone with Bluetooth attack tools.

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../storage/prefs_manager.dart';

const int nexisDefaultBlePin = 123456;

/// The radio reports 0 until a PIN has been set (with or without a screen).
bool nexisPinUnchanged(int? pin) => pin == 0 || pin == nexisDefaultBlePin;

/// A random PIN the firmware accepts (100000-999999), never the default.
int nexisRandomPin() {
  final random = Random.secure();
  var pin = nexisDefaultBlePin;
  while (pin == nexisDefaultBlePin) {
    pin = 100000 + random.nextInt(900000);
  }
  return pin;
}

/// [value] as a PIN that may be set, or null.
int? nexisParsePin(String value) {
  final text = value.trim();
  if (!RegExp(r'^[1-9][0-9]{5}$').hasMatch(text)) return null;
  final pin = int.parse(text);
  return pin == nexisDefaultBlePin ? null : pin;
}

String _offKey(MeshCoreConnector c) =>
    'nexis_pin_prompt_off_${c.selfPublicKeyHex.substring(0, 10)}';

/// Radios already asked about since the app started.
final Set<String> _asked = {};

/// Whether to ask the user, unprompted, to change this radio's PIN.
bool nexisShouldAskForPin(MeshCoreConnector c) {
  if (!c.isConnected ||
      c.activeTransport != MeshCoreTransportType.bluetooth ||
      c.selfPublicKey == null ||
      !nexisPinUnchanged(c.blePin)) {
    return false;
  }
  final key = _offKey(c);
  return !_asked.contains(key) &&
      !(PrefsManager.instance.getBool(key) ?? false);
}

/// Change PIN / Not now / Don't show this again.
Future<void> showNexisPinPrompt(BuildContext context) async {
  final connector = context.read<MeshCoreConnector>();
  final key = _offKey(connector);
  _asked.add(key);
  while (context.mounted) {
    final choice = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        title: const Text('Change your Bluetooth PIN'),
        content: const Text(
          'This radio is still on its original PIN. If it has no screen, that '
          'PIN is 123456, and anyone nearby could connect and read your team '
          'key.\n\nYou can also change it later in Settings.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, 'never'),
            child: const Text('Don\'t show this again'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, 'later'),
            child: const Text('Not now'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, 'change'),
            child: const Text('Change PIN'),
          ),
        ],
      ),
    );
    if (!context.mounted) return;
    if (choice == 'change') {
      await showNexisPinDialog(context);
      return;
    }
    if (choice != 'never') return;
    final sure = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Keep the original PIN?'),
        content: const Text(
          'If this radio has no screen, anyone nearby who knows the default '
          'can connect and read your team key.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Go back'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Don\'t show again'),
          ),
        ],
      ),
    );
    if (sure == true) {
      await PrefsManager.instance.setBool(key, true);
      return;
    }
  }
}

/// Sets a new PIN, then offers the restart that puts it into use.
Future<void> showNexisPinDialog(BuildContext context) async {
  final connector = context.read<MeshCoreConnector>();
  final pin = await showDialog<int>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _PinDialog(connector),
  );
  if (pin == null || !context.mounted) return;
  final restart = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (c) => AlertDialog(
      title: Text('Write this down: $pin'),
      content: const Text(
        'The radio starts using the new PIN after it restarts. You may have to '
        'pair again: if it will not connect, remove (forget) the radio in your '
        'device\'s Bluetooth settings, then pair with the new PIN.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: const Text('Restart later'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: const Text('Restart radio now'),
        ),
      ],
    ),
  );
  if (restart == true) await connector.rebootDevice();
}

class _PinDialog extends StatefulWidget {
  final MeshCoreConnector connector;
  const _PinDialog(this.connector);
  @override
  State<_PinDialog> createState() => _PinDialogState();
}

class _PinDialogState extends State<_PinDialog> {
  final _pin = TextEditingController(text: '${nexisRandomPin()}');
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final pin = nexisParsePin(_pin.text);
    if (pin == null) {
      setState(
        () => _error = 'Six digits, not starting with 0, and not 123456.',
      );
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.connector.setBlePin(pin);
      if (mounted) Navigator.of(context).pop(pin);
      return;
    } catch (e) {
      debugPrint('set pin: $e');
      _error = 'The radio did not accept the new PIN.';
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('New Bluetooth PIN'),
    content: SizedBox(
      width: 360,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _pin,
            enabled: !_busy,
            keyboardType: TextInputType.number,
            maxLength: 6,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: 'PIN',
              errorText: _error,
              errorMaxLines: 3,
            ),
          ),
          TextButton.icon(
            icon: const Icon(Icons.casino_outlined),
            label: const Text('Generate another'),
            onPressed: _busy ? null : () => _pin.text = '${nexisRandomPin()}',
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: _busy ? null : () => Navigator.of(context).pop(),
        child: const Text('Cancel'),
      ),
      FilledButton(
        onPressed: _busy ? null : () => unawaited(_save()),
        child: Text(_busy ? 'Saving…' : 'Save'),
      ),
    ],
  );
}
