// NEXIS: layers, saved areas and which tiles an area needs. Pure Dart.

import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

enum NexisMapLayer {
  street('Street', null),
  topo('Topo', 'USGSTopo'),
  satellite('Sat', 'USGSImageryOnly');

  const NexisMapLayer(this.label, this.service);
  final String label;

  /// The USGS National Map service, or null for the app's street source.
  final String? service;

  /// USGS tiles stop at this zoom.
  static const int usgsMaxZoom = 16;

  String get fullName => this == satellite ? 'Satellite' : label;

  String urlFor(int z, int x, int y) =>
      'https://basemap.nationalmap.gov/arcgis/rest/services/'
      '$service/MapServer/tile/$z/$y/$x';
}

enum NexisMapDetail {
  overview('Overview', 10),
  medium('Medium', 13),
  high('High', 15),
  maximum('Maximum', 16);

  const NexisMapDetail(this.label, this.maxZoom);
  final String label;
  final int maxZoom;
}

const int nexisMinDownloadZoom = 5;
const int nexisMaxDownloadTiles = 20000;

/// A rough figure for the size estimate shown before downloading.
const int nexisBytesPerTile = 25 * 1024;

class NexisSavedArea {
  final String id;
  final String name;
  final List<LatLng> points;
  final List<NexisMapLayer> layers;
  final NexisMapDetail detail;
  final DateTime downloaded;
  final int tiles;
  final int missing;
  final int bytes;

  const NexisSavedArea({
    required this.id,
    required this.name,
    required this.points,
    required this.layers,
    required this.detail,
    required this.downloaded,
    this.tiles = 0,
    this.missing = 0,
    this.bytes = 0,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'points': [
      for (final p in points) [p.latitude, p.longitude],
    ],
    'layers': [for (final l in layers) l.name],
    'detail': detail.name,
    'downloaded': downloaded.toIso8601String(),
    'tiles': tiles,
    'missing': missing,
    'bytes': bytes,
  };

  static NexisSavedArea fromJson(Map<String, dynamic> j) => NexisSavedArea(
    id: j['id'] as String,
    name: j['name'] as String,
    points: [
      for (final p in j['points'] as List)
        LatLng((p[0] as num).toDouble(), (p[1] as num).toDouble()),
    ],
    layers: [
      for (final l in j['layers'] as List)
        NexisMapLayer.values.byName(l as String),
    ],
    detail: NexisMapDetail.values.byName(j['detail'] as String),
    downloaded: DateTime.parse(j['downloaded'] as String),
    tiles: j['tiles'] as int? ?? 0,
    missing: j['missing'] as int? ?? 0,
    bytes: j['bytes'] as int? ?? 0,
  );
}

class NexisTile {
  final int z, x, y;
  const NexisTile(this.z, this.x, this.y);
}

double _tileX(double lon, int z) => (lon + 180) / 360 * (1 << z);

double _tileY(double lat, int z) {
  final r = lat.clamp(-85.05112878, 85.05112878) * math.pi / 180;
  return (1 - math.log(math.tan(r) + 1 / math.cos(r)) / math.pi) /
      2 *
      (1 << z);
}

typedef _P = math.Point<double>;

bool _inside(_P p, List<_P> polygon) {
  var inside = false;
  for (var i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
    final a = polygon[i], b = polygon[j];
    if ((a.y > p.y) != (b.y > p.y) &&
        p.x < (b.x - a.x) * (p.y - a.y) / (b.y - a.y) + a.x) {
      inside = !inside;
    }
  }
  return inside;
}

double _side(_P a, _P b, _P c) =>
    (b.x - a.x) * (c.y - a.y) - (b.y - a.y) * (c.x - a.x);

bool _cross(_P a, _P b, _P c, _P d) =>
    _side(a, b, c) * _side(a, b, d) < 0 && _side(c, d, a) * _side(c, d, b) < 0;

bool _touches(int x, int y, List<_P> polygon) {
  final corners = [
    _P(x.toDouble(), y.toDouble()),
    _P(x + 1.0, y.toDouble()),
    _P(x + 1.0, y + 1.0),
    _P(x.toDouble(), y + 1.0),
  ];
  if (corners.any((c) => _inside(c, polygon))) return true;
  if (polygon.any(
    (p) => p.x >= x && p.x <= x + 1 && p.y >= y && p.y <= y + 1,
  )) {
    return true;
  }
  for (var i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
    for (var k = 0; k < 4; k++) {
      if (_cross(polygon[i], polygon[j], corners[k], corners[(k + 1) % 4])) {
        return true;
      }
    }
  }
  return false;
}

/// The tiles covering the polygon [points] up to [detail], for one layer.
/// Null when there are more than [limit]. Areas across the 180th meridian
/// aren't supported.
List<NexisTile>? nexisTilesFor(
  List<LatLng> points,
  NexisMapDetail detail, {
  int limit = nexisMaxDownloadTiles,
}) {
  if (points.length < 3) return const [];
  final tiles = <NexisTile>[];
  var looked = 0;
  for (var z = nexisMinDownloadZoom; z <= detail.maxZoom; z++) {
    final polygon = [
      for (final p in points)
        _P(_tileX(p.longitude, z), _tileY(p.latitude, z)),
    ];
    final last = (1 << z) - 1;
    int clamp(double v) => v.floor().clamp(0, last);
    final x0 = clamp(polygon.map((p) => p.x).reduce(math.min));
    final x1 = clamp(polygon.map((p) => p.x).reduce(math.max));
    final y0 = clamp(polygon.map((p) => p.y).reduce(math.min));
    final y1 = clamp(polygon.map((p) => p.y).reduce(math.max));
    // Don't walk millions of tiles just to say the area is too big.
    looked += (x1 - x0 + 1) * (y1 - y0 + 1);
    if (looked > limit * 20) return null;
    for (var x = x0; x <= x1; x++) {
      for (var y = y0; y <= y1; y++) {
        if (!_touches(x, y, polygon)) continue;
        tiles.add(NexisTile(z, x, y));
        if (tiles.length > limit) return null;
      }
    }
  }
  return tiles;
}

String nexisDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return '${d.day} ${months[d.month - 1]} ${d.year}';
}

String nexisSize(int bytes) => bytes >= 1 << 30
    ? '${(bytes / (1 << 30)).toStringAsFixed(1)} GB'
    : '${math.max(1, (bytes / (1 << 20)).ceil())} MB';
