import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/connector/meshcore_protocol.dart';
import 'package:meshcore_open/nexis/ble_pin.dart';

void main() {
  test('which PINs count as unchanged, and which may be set', () {
    expect(nexisPinUnchanged(0), isTrue);
    expect(nexisPinUnchanged(123456), isTrue);
    expect(nexisPinUnchanged(482913), isFalse);
    expect(nexisPinUnchanged(null), isFalse);
    expect(nexisParsePin('482913'), 482913);
    for (final bad in ['123456', '012345', '48291', '4829130', 'abcdef']) {
      expect(nexisParsePin(bad), isNull, reason: bad);
    }
    for (var i = 0; i < 200; i++) {
      final pin = nexisRandomPin();
      expect(nexisParsePin('$pin'), pin);
    }
  });

  test('the set-PIN frame is the command and a little-endian number', () {
    expect(buildSetDevicePinFrame(482913), [37, 0x61, 0x5E, 0x07, 0x00]);
  });
}
