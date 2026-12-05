// NEXIS: delete the app's own files, then close the app.

import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Whether [path] is clearly this app's own folder. Wiping refuses to delete
/// from anywhere else.
bool nexisOwnFolder(String path) {
  final lower = path.toLowerCase();
  // macOS and Linux still carry the upstream app ID.
  return lower.contains('nexis') || lower.contains('meshcore');
}

/// Empties the app's data folder. Returns what could not be deleted.
Future<List<String>> nexisWipeFiles() async {
  final dir = await getApplicationSupportDirectory();
  // On iOS the folder is inside the app's own sandbox, named by a random ID.
  if (!Platform.isIOS && !nexisOwnFolder(dir.path)) return [dir.path];
  final failed = <String>[];
  if (!await dir.exists()) return failed;
  await for (final entry in dir.list(followLinks: false)) {
    try {
      await entry.delete(recursive: true);
    } catch (_) {
      failed.add(entry.path);
    }
  }
  return failed;
}

void nexisCloseApp() => exit(0);
