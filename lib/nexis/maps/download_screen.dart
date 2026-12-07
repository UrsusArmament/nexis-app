// NEXIS: pick an area (the screen, or points tapped on the map) and save it.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../../services/map_tile_cache_service.dart';
import '../../theme/mesh_theme.dart' show MapPalette;
import 'map_area.dart';
import 'nexis_maps.dart';

String nexisAreaId() => 'a${DateTime.now().microsecondsSinceEpoch}';

const _serverNote = 'Available when the NEXIS map server is online.';

class NexisDownloadScreen extends StatefulWidget {
  final LatLng? center;
  final double? zoom;
  const NexisDownloadScreen({super.key, this.center, this.zoom});

  @override
  State<NexisDownloadScreen> createState() => _NexisDownloadScreenState();
}

class _NexisDownloadScreenState extends State<NexisDownloadScreen> {
  final _map = MapController();
  final _name = TextEditingController(text: 'My area');
  final _points = <LatLng>[];
  final _layers = <NexisMapLayer>{NexisMapLayer.topo};
  NexisMapDetail _detail = NexisMapDetail.medium;
  bool _drawing = false;
  bool _ready = false;

  @override
  void dispose() {
    _name.dispose();
    _map.dispose();
    super.dispose();
  }

  /// The drawn shape, or the rectangle on screen.
  List<LatLng> get _area {
    if (_drawing) return _points;
    if (!_ready) return const [];
    final b = _map.camera.visibleBounds;
    return [b.northWest, b.northEast, b.southEast, b.southWest];
  }

  @override
  Widget build(BuildContext context) {
    final tiles = nexisTilesFor(_area, _detail);
    final total = tiles == null ? null : tiles.length * _layers.length;
    final tooBig = total == null || total > nexisMaxDownloadTiles;
    final String estimate;
    if (_drawing && _points.length < 3) {
      estimate = 'Tap at least 3 points on the map.';
    } else if (tooBig) {
      estimate = 'Too large. Pick a smaller area or less detail.';
    } else {
      estimate =
          '$total tiles, about ${nexisSize(total * nexisBytesPerTile)}';
    }
    final canSave =
        _layers.isNotEmpty && !tooBig && total > 0 && _area.length >= 3;

    return Scaffold(
      appBar: AppBar(title: const Text('Download area')),
      body: Column(
        children: [
          Expanded(
            child: FlutterMap(
              mapController: _map,
              options: MapOptions(
                initialCenter: widget.center ?? const LatLng(39.8, -98.6),
                initialZoom: widget.zoom ?? 4,
                maxZoom: 18,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                ),
                onMapReady: () => setState(() => _ready = true),
                onTap: (_, p) {
                  if (_drawing) setState(() => _points.add(p));
                },
                onMapEvent: (e) {
                  if (e is MapEventMoveEnd ||
                      e is MapEventFlingAnimationEnd ||
                      e is MapEventScrollWheelZoom ||
                      e is MapEventDoubleTapZoomEnd) {
                    setState(() {});
                  }
                },
              ),
              children: [
                context.read<MapTileCacheService>().buildTileLayer(context),
                if (_points.length >= 3)
                  PolygonLayer(
                    polygons: [
                      Polygon(
                        points: _points,
                        color: MapPalette.selected.withValues(alpha: 0.2),
                        borderColor: MapPalette.selected,
                        borderStrokeWidth: 3,
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    for (final p in _points)
                      Marker(
                        point: p,
                        width: 14,
                        height: 14,
                        child: const CircleAvatar(backgroundColor: MapPalette.selected),
                      ),
                  ],
                ),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.5,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      ChoiceChip(
                        label: const Text('This screen'),
                        selected: !_drawing,
                        onSelected: (_) => setState(() {
                          _drawing = false;
                          _points.clear();
                        }),
                      ),
                      ChoiceChip(
                        label: const Text('Draw area'),
                        selected: _drawing,
                        onSelected: (_) => setState(() => _drawing = true),
                      ),
                      if (_drawing)
                        TextButton(
                          onPressed: _points.isEmpty
                              ? null
                              : () => setState(_points.removeLast),
                          child: const Text('Undo point'),
                        ),
                    ],
                  ),
                  for (final l in [
                    NexisMapLayer.topo,
                    NexisMapLayer.satellite,
                  ])
                    CheckboxListTile(
                      dense: true,
                      title: Text(l.fullName),
                      subtitle: const Text('USGS, United States only'),
                      value: _layers.contains(l),
                      onChanged: (v) => setState(
                        () => v == true ? _layers.add(l) : _layers.remove(l),
                      ),
                    ),
                  const CheckboxListTile(
                    dense: true,
                    title: Text('Street'),
                    subtitle: Text(_serverNote),
                    value: false,
                    onChanged: null,
                  ),
                  const ListTile(
                    dense: true,
                    enabled: false,
                    leading: Icon(Icons.flag_outlined),
                    title: Text('Download by state'),
                    subtitle: Text(_serverNote),
                  ),
                  DropdownButtonFormField<NexisMapDetail>(
                    initialValue: _detail,
                    decoration: const InputDecoration(labelText: 'Detail'),
                    items: [
                      for (final d in NexisMapDetail.values)
                        DropdownMenuItem(value: d, child: Text(d.label)),
                    ],
                    onChanged: (d) => setState(() => _detail = d!),
                  ),
                  TextField(
                    controller: _name,
                    maxLength: 30,
                    decoration: const InputDecoration(labelText: 'Name'),
                  ),
                  Text(estimate),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    icon: const Icon(Icons.download),
                    label: const Text('Download'),
                    onPressed: !canSave
                        ? null
                        : () async {
                            final nav = Navigator.of(context);
                            final saved = await showDialog<bool>(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => NexisDownloadDialog(
                                area: NexisSavedArea(
                                  id: nexisAreaId(),
                                  name: _name.text.trim().isEmpty
                                      ? 'My area'
                                      : _name.text.trim(),
                                  points: List.of(_area),
                                  layers: _layers.toList(),
                                  detail: _detail,
                                  downloaded: DateTime.now(),
                                ),
                              ),
                            );
                            if (saved == true) nav.pop();
                          },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Progress for one download. Pops true when something was saved.
class NexisDownloadDialog extends StatefulWidget {
  final NexisSavedArea area;
  final NexisSavedArea? replacing;
  const NexisDownloadDialog({super.key, required this.area, this.replacing});

  @override
  State<NexisDownloadDialog> createState() => _NexisDownloadDialogState();
}

class _NexisDownloadDialogState extends State<NexisDownloadDialog> {
  int _done = 0, _total = 0;
  bool _cancel = false;
  bool _finished = false;
  bool _saved = false;
  String _result = '';

  @override
  void initState() {
    super.initState();
    unawaited(_run());
  }

  @override
  void dispose() {
    _cancel = true;
    super.dispose();
  }

  Future<void> _run() async {
    NexisSavedArea? saved;
    try {
      saved = await NexisMaps.instance.download(
        widget.area,
        replacing: widget.replacing,
        cancelled: () => _cancel,
        onProgress: (done, total) {
          if (mounted) {
            setState(() {
              _done = done;
              _total = total;
            });
          }
        },
      );
    } catch (e) {
      debugPrint('nexis maps download: $e');
    }
    if (!mounted) return;
    setState(() {
      _finished = true;
      _saved = saved != null;
      if (saved == null) {
        _result = widget.replacing == null
            ? 'Nothing was saved.'
            : 'Update not complete. Your old copy was kept.';
      } else if (saved.missing > 0) {
        _result = 'Saved, but ${saved.missing} tiles are missing.';
      } else {
        _result = 'Saved.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.area.name),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_finished)
            Text(_result)
          else ...[
            LinearProgressIndicator(
              value: _total == 0 ? null : _done / _total,
            ),
            const SizedBox(height: 8),
            Text('$_done of $_total tiles'),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            _cancel = true;
            Navigator.of(context).pop(_saved);
          },
          child: Text(_finished ? 'Close' : 'Cancel'),
        ),
      ],
    );
  }
}
