// NEXIS: saved map tiles as files in the app's own folder.

import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

class NexisMapFiles {
  Directory? _root;

  bool get supported => true;

  Future<Directory> _dir() async {
    final base = await getApplicationSupportDirectory();
    final dir = Directory('${base.path}/nexis_maps');
    await dir.create(recursive: true);
    return _root = dir;
  }

  Future<String> readIndex() async {
    final file = File('${(await _dir()).path}/index.json');
    return await file.exists() ? file.readAsString() : '';
  }

  Future<void> writeIndex(String json) async {
    final dir = await _dir();
    final tmp = File('${dir.path}/index.tmp');
    await tmp.writeAsString(json, flush: true);
    await tmp.rename('${dir.path}/index.json');
  }

  String _tile(String id, String layer, int z, int x, int y) =>
      '${_root!.path}/$id/$layer/${z}_${x}_$y';

  Uint8List? read(String id, String layer, int z, int x, int y) {
    if (_root == null) return null;
    final file = File(_tile(id, layer, z, x, y));
    return file.existsSync() ? file.readAsBytesSync() : null;
  }

  Future<void> write(
    String id,
    String layer,
    int z,
    int x,
    int y,
    Uint8List bytes,
  ) async {
    await _dir();
    final file = File(_tile(id, layer, z, x, y));
    await file.parent.create(recursive: true);
    await file.writeAsBytes(bytes);
  }

  Future<void> delete(String id) async {
    final dir = Directory('${(await _dir()).path}/$id');
    if (await dir.exists()) await dir.delete(recursive: true);
  }
}
