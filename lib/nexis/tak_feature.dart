import 'package:flutter/foundation.dart';

import '../storage/prefs_manager.dart';

/// NEXIS: the TAK connections (server, local ATAK, ATAK plugin) are off and
/// out of sight until switched on in App settings.
abstract final class TakFeature {
  static const _key = 'nexis_tak_features';

  static final ValueNotifier<bool> on = ValueNotifier<bool>(false);

  static void load() => on.value = PrefsManager.instance.getBool(_key) ?? false;

  static Future<void> set(bool value) async {
    on.value = value;
    await PrefsManager.instance.setBool(_key, value);
  }
}
