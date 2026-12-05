// NEXIS: create a team (its key is always randomly generated), or join one by
// typing its key.

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../models/channel.dart';
import '../team/team_service.dart';
import '../team/team_setup_ui.dart';

/// A team key as 32 lower-case hex characters, or null if [value] isn't one.
/// Spaces and dashes are ignored; the public channel's key is refused.
String? nexisTeamKey(String value) {
  final key = value.replaceAll(RegExp(r'[\s-]'), '').toLowerCase();
  if (!RegExp(r'^[0-9a-f]{32}$').hasMatch(key)) return null;
  if (key == Channel.publicChannelPsk) return null;
  return key;
}

/// A new random 128-bit team key.
String nexisRandomTeamKey() {
  final random = Random.secure();
  return [
    for (var i = 0; i < 16; i++)
      random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ].join();
}

/// True once the team channel is on the radio and team mode is on.
Future<bool> showTeamKeyDialog(
  BuildContext context, {
  required bool create,
}) async =>
    await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _TeamKeyDialog(create: create),
    ) ??
    false;

class _TeamKeyDialog extends StatefulWidget {
  final bool create;
  const _TeamKeyDialog({required this.create});
  @override
  State<_TeamKeyDialog> createState() => _TeamKeyDialogState();
}

class _TeamKeyDialogState extends State<_TeamKeyDialog> {
  final _name = TextEditingController(text: 'Team');
  late final _key = TextEditingController(
    text: widget.create ? nexisRandomTeamKey() : '',
  );
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _key.dispose();
    super.dispose();
  }

  Future<void> _done() async {
    final name = _name.text.trim();
    final key = nexisTeamKey(_key.text);
    if (name.isEmpty || key == null) {
      setState(() {
        _error = name.isEmpty
            ? 'Enter a team name.'
            : 'The key must be 32 characters, 0-9 and A-F.';
      });
      return;
    }
    final connector = context.read<MeshCoreConnector>();
    final team = context.read<TeamService>();
    final nav = Navigator.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final channel = await ensureTeamChannel(connector, name, key);
      if (channel != null) {
        await team.configure(enabled: true, channel: channel);
        if (mounted) nav.pop(true);
        return;
      }
      _error = 'Could not add the team. The radio may have no free channel.';
    } catch (e) {
      _error = '$e';
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.create ? 'Create team' : 'Enter team key'),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              enabled: !_busy,
              maxLength: 20,
              decoration: const InputDecoration(labelText: 'Team name'),
            ),
            TextField(
              controller: _key,
              enabled: !_busy,
              // A new team's key is never typed, so it can't be a weak one.
              readOnly: widget.create,
              autocorrect: false,
              enableSuggestions: false,
              decoration: InputDecoration(
                labelText: 'Team key (32 hex characters)',
                errorText: _error,
                errorMaxLines: 3,
              ),
              onSubmitted: (_) => unawaited(_done()),
            ),
            if (widget.create)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  icon: const Icon(Icons.casino_outlined),
                  label: const Text('Generate a different key'),
                  onPressed: _busy
                      ? null
                      : () => _key.text = nexisRandomTeamKey(),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _busy ? null : () => unawaited(_done()),
          child: Text(
            _busy ? 'Working…' : (widget.create ? 'Create' : 'Join'),
          ),
        ),
      ],
    );
  }
}
