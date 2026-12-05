import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/storage/last_radio_store.dart';

void main() {
  test('a USB radio remembers its port', () {
    final radio = LastRadio(
      publicKeyHex: 'a1b2c3d4e5f6',
      name: 'Alpha',
      transport: LastRadio.transportUsb,
      usbPort: 'COM5',
      savedAt: DateTime(2026),
    );
    final loaded = LastRadio.fromJson(radio.toJson())!;
    expect(loaded.usbPort, 'COM5');
    expect(loaded.canReconnectUsb, isTrue);
    expect(loaded.canReconnectBle, isFalse);
  });

  test('a record from before this has no port to try', () {
    final old = LastRadio.fromJson({
      'publicKeyHex': 'a1b2c3d4e5f6',
      'transport': 'usb',
    })!;
    expect(old.canReconnectUsb, isFalse);
  });
}
