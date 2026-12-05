// NEXIS: no saved areas on the web.

import 'dart:typed_data';

class NexisMapFiles {
  bool get supported => false;
  Future<String> readIndex() async => '';
  Future<void> writeIndex(String json) async {}
  Uint8List? read(String id, String layer, int z, int x, int y) => null;
  Future<void> write(
    String id,
    String layer,
    int z,
    int x,
    int y,
    Uint8List bytes,
  ) async {}
  Future<void> delete(String id) async {}
}
