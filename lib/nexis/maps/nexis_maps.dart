// NEXIS: the chosen map layer, saved areas and downloading them.

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'map_area.dart';
import 'map_files_stub.dart' if (dart.library.io) 'map_files_io.dart';

class NexisSavedTile {
  final Uint8List bytes;
  final DateTime date;
  const NexisSavedTile(this.bytes, this.date);
}

class NexisMaps extends ChangeNotifier {
  NexisMaps._();
  static final NexisMaps instance = NexisMaps._();

  static const _kPreferLive = 'nexis_maps_prefer_live';
  static const _kServer = 'nexis_map_server';

  final NexisMapFiles _files = NexisMapFiles();
  Future<void>? _loading;
  List<NexisSavedArea> _areas = const [];
  NexisMapLayer _layer = NexisMapLayer.street;
  bool _preferLive = false;
  String _server = '';
  int _failures = 0;
  DateTime? _savedDate;
  int revision = 0;

  bool get supported => _files.supported;
  List<NexisSavedArea> get areas => _areas;

  /// The map starts on Street each time the app opens.
  NexisMapLayer get layer => _layer;
  bool get preferLive => _preferLive;

  /// Placeholder until the NEXIS map server exists.
  String get server => _server;

  /// Nothing of this layer could be loaded, saved or live.
  bool get unavailable => _failures >= 3;

  /// The date of the saved map on screen, or null when it's live.
  DateTime? get savedDate => _savedDate;

  Future<void> load() => _loading ??= _load();

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _preferLive = prefs.getBool(_kPreferLive) ?? false;
      _server = prefs.getString(_kServer) ?? '';
      if (supported) {
        final text = await _files.readIndex();
        if (text.isNotEmpty) {
          _areas = [
            for (final a in jsonDecode(text) as List)
              NexisSavedArea.fromJson(a as Map<String, dynamic>),
          ];
        }
      }
    } catch (e) {
      debugPrint('nexis maps: $e');
    }
    revision++;
    notifyListeners();
  }

  void select(NexisMapLayer layer) {
    _layer = layer;
    _failures = 0;
    _savedDate = null;
    notifyListeners();
  }

  /// A tile finished loading: [ok], and from a saved map dated [saved].
  void reportTile(NexisMapLayer layer, {required bool ok, DateTime? saved}) {
    if (layer != _layer) return;
    final failures = ok ? 0 : _failures + 1;
    final date = ok ? saved : _savedDate;
    final changed = (failures >= 3) != unavailable || date != _savedDate;
    _failures = failures;
    _savedDate = date;
    // Tiles report from inside image loading; tell listeners afterwards.
    if (changed) scheduleMicrotask(notifyListeners);
  }

  Future<void> setPreferLive(bool value) async {
    _preferLive = value;
    revision++;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kPreferLive, value);
  }

  Future<void> setServer(String value) async {
    _server = value.trim();
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kServer, _server);
  }

  /// The newest saved tile of [layer] at this position, if any.
  NexisSavedTile? savedTile(NexisMapLayer layer, int z, int x, int y) {
    for (final a in _areas.reversed) {
      if (!a.layers.contains(layer) || z > a.detail.maxZoom) continue;
      final bytes = _files.read(a.id, layer.name, z, x, y);
      if (bytes != null) return NexisSavedTile(bytes, a.downloaded);
    }
    return null;
  }

  Future<void> _saveIndex() async {
    revision++;
    notifyListeners();
    await _files.writeIndex(jsonEncode([for (final a in _areas) a.toJson()]));
  }

  Future<void> delete(NexisSavedArea area) async {
    _areas = [
      for (final a in _areas)
        if (a.id != area.id) a,
    ];
    await _saveIndex();
    await _files.delete(area.id);
  }

  /// Downloads [area]. With [replacing], the old copy is kept unless every
  /// tile of the new one arrives. Returns what was saved, or null if nothing
  /// was (cancelled, or the download failed).
  Future<NexisSavedArea?> download(
    NexisSavedArea area, {
    NexisSavedArea? replacing,
    required void Function(int done, int total) onProgress,
    required bool Function() cancelled,
  }) async {
    await load();
    final tiles = nexisTilesFor(area.points, area.detail);
    if (!supported || tiles == null || tiles.isEmpty) return null;
    final jobs = [
      for (final l in area.layers)
        for (final t in tiles) (l, t),
    ];
    if (jobs.length > nexisMaxDownloadTiles) return null;

    var next = 0, done = 0, saved = 0, bytes = 0;
    final client = http.Client();
    Future<void> worker() async {
      while (next < jobs.length && !cancelled()) {
        final (layer, t) = jobs[next++];
        try {
          final response = await client
              .get(
                Uri.parse(layer.urlFor(t.z, t.x, t.y)),
                headers: const {'User-Agent': 'NEXIS Mesh (Ursus Works)'},
              )
              .timeout(const Duration(seconds: 20));
          if (response.statusCode == 200 &&
              (response.headers['content-type'] ?? '').startsWith('image/')) {
            await _files.write(
              area.id,
              layer.name,
              t.z,
              t.x,
              t.y,
              response.bodyBytes,
            );
            saved++;
            bytes += response.bodyBytes.length;
          }
        } catch (e) {
          debugPrint('nexis maps tile: $e');
        }
        onProgress(++done, jobs.length);
      }
    }

    try {
      await Future.wait([for (var i = 0; i < 4; i++) worker()]);
    } finally {
      client.close();
    }

    final missing = jobs.length - saved;
    if (cancelled() || saved == 0 || (replacing != null && missing > 0)) {
      await _files.delete(area.id);
      return null;
    }
    final result = NexisSavedArea(
      id: area.id,
      name: area.name,
      points: area.points,
      layers: area.layers,
      detail: area.detail,
      downloaded: area.downloaded,
      tiles: saved,
      missing: missing,
      bytes: bytes,
    );
    _areas = [
      for (final a in _areas)
        if (a.id != replacing?.id) a,
      result,
    ];
    await _saveIndex();
    if (replacing != null) await _files.delete(replacing.id);
    return result;
  }
}
