import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/team/team_wire.dart';

void main() {
  TeamPosition beacon({required bool public, int? seq = 7}) => TeamPosition(
    senderKey4: 'a1b2c3d4',
    lat: 61.3,
    lon: -149.5,
    callsign: 'Alpha',
    seq: seq,
    publicLocation: public,
  );

  test('the public-location byte is sent only when set', () {
    final off = beacon(public: false).encode();
    final on = beacon(public: true).encode();
    expect(on.length, off.length + 1);
    expect(TeamPosition.tryParse(on)!.publicLocation, isTrue);
    expect(TeamPosition.tryParse(off)!.publicLocation, isFalse);
  });

  test('nothing is added without a beacon number', () {
    final p = beacon(public: true, seq: null).encode();
    expect(TeamPosition.tryParse(p)!.publicLocation, isFalse);
  });
}
