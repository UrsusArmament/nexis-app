// NEXIS: one map tile, from a saved map or live, whichever is preferred.

import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_map/flutter_map.dart';

import 'map_area.dart';
import 'nexis_maps.dart';

/// The Topo or Sat tile layer.
Widget nexisUsgsLayer(NexisMapLayer layer, BaseCacheManager cacheManager) =>
    TileLayer(
      key: ValueKey((layer, NexisMaps.instance.revision)),
      tileProvider: NexisTileProvider(layer, cacheManager),
      userAgentPackageName: 'com.ursusworks.nexismesh',
      maxNativeZoom: NexisMapLayer.usgsMaxZoom,
      maxZoom: 19,
      evictErrorTileStrategy: EvictErrorTileStrategy.dispose,
    );

class NexisTileProvider extends TileProvider {
  final NexisMapLayer layer;
  final BaseCacheManager cacheManager;

  NexisTileProvider(this.layer, this.cacheManager);

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) {
    final z = coordinates.z, x = coordinates.x, y = coordinates.y;
    return NexisTileImage(
      layer: layer,
      z: z,
      x: x,
      y: y,
      url: layer.urlFor(z, x, y),
      cacheKey: layer.urlFor(z, x, y),
      cacheManager: cacheManager,
      saved: () => NexisMaps.instance.savedTile(layer, z, x, y),
      enlarge: true,
    );
  }
}

class NexisTileImage extends ImageProvider<NexisTileImage> {
  final NexisMapLayer layer;
  final int z, x, y;
  final String url;
  final String cacheKey;
  final BaseCacheManager cacheManager;
  final NexisSavedTile? Function() saved;

  /// Enlarge a coarser saved tile when nothing else is there.
  final bool enlarge;
  final bool preferLive = NexisMaps.instance.preferLive;
  final int revision = NexisMaps.instance.revision;

  NexisTileImage({
    required this.layer,
    required this.z,
    required this.x,
    required this.y,
    required this.url,
    required this.cacheKey,
    required this.cacheManager,
    required this.saved,
    this.enlarge = false,
  });

  @override
  Future<NexisTileImage> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(
    NexisTileImage key,
    ImageDecoderCallback decode,
  ) => MultiFrameImageStreamCompleter(codec: _load(decode), scale: 1);

  Future<ui.Codec> _decode(Uint8List bytes, ImageDecoderCallback decode) async =>
      decode(await ui.ImmutableBuffer.fromUint8List(bytes));

  Future<ui.Codec> _load(ImageDecoderCallback decode) async {
    final maps = NexisMaps.instance;
    try {
      if (preferLive) {
        try {
          final fresh = await cacheManager
              .downloadFile(url, key: cacheKey)
              .timeout(const Duration(seconds: 8));
          final codec = await _decode(await fresh.file.readAsBytes(), decode);
          maps.reportTile(layer, ok: true);
          return codec;
        } catch (_) {
          // No connection: fall back to the saved map, then the cache.
        }
      }
      final tile = saved();
      if (tile != null) {
        final codec = await _decode(tile.bytes, decode);
        maps.reportTile(layer, ok: true, saved: tile.date);
        return codec;
      }
      try {
        final file = await cacheManager.getSingleFile(url, key: cacheKey);
        final codec = await _decode(await file.readAsBytes(), decode);
        maps.reportTile(layer, ok: true);
        return codec;
      } catch (_) {
        final bigger = enlarge ? await _enlarged() : null;
        if (bigger == null) rethrow;
        maps.reportTile(layer, ok: true, saved: bigger.date);
        return await _decode(bigger.bytes, decode);
      }
    } catch (_) {
      maps.reportTile(layer, ok: false);
      // Don't keep the failure: the tile is tried again next time.
      Future.microtask(() => PaintingBinding.instance.imageCache.evict(this));
      rethrow;
    }
  }

  /// This tile cut out of a saved tile from a lower zoom level.
  Future<NexisSavedTile?> _enlarged() async {
    for (var up = 1; up <= 4 && z - up >= nexisMinDownloadZoom; up++) {
      final parent = NexisMaps.instance.savedTile(
        layer,
        z - up,
        x >> up,
        y >> up,
      );
      if (parent == null) continue;
      final image = (await (await ui.instantiateImageCodec(
        parent.bytes,
      )).getNextFrame()).image;
      final part = image.width / (1 << up);
      final recorder = ui.PictureRecorder();
      ui.Canvas(recorder).drawImageRect(
        image,
        ui.Rect.fromLTWH(
          (x % (1 << up)) * part,
          (y % (1 << up)) * part,
          part,
          part,
        ),
        const ui.Rect.fromLTWH(0, 0, 256, 256),
        ui.Paint()..filterQuality = ui.FilterQuality.medium,
      );
      final out = await recorder.endRecording().toImage(256, 256);
      final data = await out.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      out.dispose();
      if (data == null) return null;
      return NexisSavedTile(data.buffer.asUint8List(), parent.date);
    }
    return null;
  }

  @override
  bool operator ==(Object other) =>
      other is NexisTileImage &&
      other.cacheKey == cacheKey &&
      other.layer == layer &&
      other.preferLive == preferLive &&
      other.revision == revision;

  @override
  int get hashCode => Object.hash(cacheKey, layer, preferLive, revision);
}
