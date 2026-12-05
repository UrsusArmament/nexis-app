import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:meshcore_open/nexis/maps/map_area.dart';

void main() {
  const square = [
    LatLng(61.40, -149.70),
    LatLng(61.40, -149.40),
    LatLng(61.25, -149.40),
    LatLng(61.25, -149.70),
  ];

  test('more detail needs more tiles', () {
    final overview = nexisTilesFor(square, NexisMapDetail.overview)!;
    final medium = nexisTilesFor(square, NexisMapDetail.medium)!;
    expect(overview, isNotEmpty);
    expect(medium.length, greaterThan(overview.length));
  });

  test('a drawn triangle needs fewer tiles than its rectangle', () {
    final triangle = nexisTilesFor(
      square.sublist(0, 3),
      NexisMapDetail.high,
    )!;
    final rectangle = nexisTilesFor(square, NexisMapDetail.high)!;
    expect(triangle.length, lessThan(rectangle.length));
  });

  test('too large is refused, and two points are not an area', () {
    const country = [
      LatLng(49, -125),
      LatLng(49, -67),
      LatLng(25, -67),
      LatLng(25, -125),
    ];
    expect(nexisTilesFor(country, NexisMapDetail.maximum), isNull);
    expect(
      nexisTilesFor(square.sublist(0, 2), NexisMapDetail.medium),
      isEmpty,
    );
  });

  test('a saved area survives its JSON', () {
    final area = NexisSavedArea(
      id: 'a1',
      name: 'Eagle River',
      points: square,
      layers: const [NexisMapLayer.topo, NexisMapLayer.satellite],
      detail: NexisMapDetail.medium,
      downloaded: DateTime(2026, 12, 4),
      tiles: 10,
    );
    final back = NexisSavedArea.fromJson(area.toJson());
    expect(back.layers, area.layers);
    expect(back.points, area.points);
    expect(back.downloaded, area.downloaded);
    expect(nexisDate(back.downloaded), '4 Dec 2026');
  });
}
