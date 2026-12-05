// NEXIS: the saved maps list, and the "prefer live" switch.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

import 'download_screen.dart';
import 'map_area.dart';
import 'nexis_maps.dart';

class SavedMapsScreen extends StatefulWidget {
  final LatLng? center;
  final double? zoom;
  const SavedMapsScreen({super.key, this.center, this.zoom});

  @override
  State<SavedMapsScreen> createState() => _SavedMapsScreenState();
}

class _SavedMapsScreenState extends State<SavedMapsScreen> {
  final _maps = NexisMaps.instance;

  @override
  void initState() {
    super.initState();
    unawaited(_maps.load());
  }

  /// Hidden (long-press the title): only used to test the future map server.
  Future<void> _editServer() async {
    final controller = TextEditingController(text: _maps.server);
    final value = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Map server address'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            helperText: 'Not used yet.',
            hintText: 'https://',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (value != null) await _maps.setServer(value);
  }

  Future<void> _delete(NexisSavedArea area) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text('Delete ${area.name}?'),
        content: Text('Frees ${nexisSize(area.bytes)}.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (ok == true) await _maps.delete(area);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GestureDetector(
          onLongPress: _editServer,
          child: const Text('Saved maps'),
        ),
      ),
      body: ListenableBuilder(
        listenable: _maps,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.only(bottom: 96),
          children: [
            SwitchListTile(
              title: const Text('Prefer live when online'),
              subtitle: const Text(
                'Off: saved maps are used first and live maps fill the gaps.',
              ),
              value: _maps.preferLive,
              onChanged: (v) => unawaited(_maps.setPreferLive(v)),
            ),
            const Divider(),
            if (!_maps.supported)
              const ListTile(
                title: Text('Saving maps needs the phone or desktop app.'),
              )
            else if (_maps.areas.isEmpty)
              const ListTile(
                leading: Icon(Icons.map_outlined),
                title: Text('No saved maps yet'),
              ),
            for (final a in _maps.areas)
              ListTile(
                title: Text(a.name),
                subtitle: Text(
                  '${a.layers.map((l) => l.fullName).join(', ')} · '
                  '${a.detail.label} · ${nexisSize(a.bytes)}\n'
                  'Downloaded ${nexisDate(a.downloaded)}'
                  '${a.missing > 0 ? ' · ${a.missing} tiles missing' : ''}',
                ),
                isThreeLine: true,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Update',
                      icon: const Icon(Icons.refresh),
                      onPressed: () => unawaited(
                        showDialog<void>(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) => NexisDownloadDialog(
                            area: NexisSavedArea(
                              id: nexisAreaId(),
                              name: a.name,
                              points: a.points,
                              layers: a.layers,
                              detail: a.detail,
                              downloaded: DateTime.now(),
                            ),
                            replacing: a,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Delete',
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => unawaited(_delete(a)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: _maps.supported
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: const Text('Download area'),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => NexisDownloadScreen(
                    center: widget.center,
                    zoom: widget.zoom,
                  ),
                ),
              ),
            )
          : null,
    );
  }
}
