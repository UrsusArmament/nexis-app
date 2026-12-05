// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get aeicHd_askForRest => 'Ask for the rest';

  @override
  String get aeicHd_askForRestHint =>
      'Ask whoever has this picture for the packets that didn\'t arrive.';

  @override
  String get aeicHd_askedForRest =>
      'Asked for the missing packets. Whoever has the picture sends them on MediaMesh.';

  @override
  String get aeicHd_autoResuming => 'Getting the rest automatically';

  @override
  String aeicHd_autoResumingTry(int count) {
    return 'Getting the rest automatically · try $count';
  }

  @override
  String get aeicHd_autoStop => 'Stop';

  @override
  String get aeicHd_autoStopTitle => 'Stop getting the rest';

  @override
  String get alertWords_title => 'Alert words';

  @override
  String alertWords_menuWithCount(int count) {
    return 'Alert words ($count)';
  }

  @override
  String get alertWords_sheetHint =>
      'A message in this channel containing one counts like an @mention: a blue badge on the Channels tab and in the channel list. Whole words, any capitals; a phrase matches as written.';

  @override
  String get alertWords_add => 'Add';

  @override
  String get alertWords_addHint => 'Add a word or phrase';

  @override
  String get alertWords_addLabel => 'Add an alert word or phrase';

  @override
  String alertWords_remove(String word) {
    return 'Remove $word';
  }

  @override
  String get alertWords_clearAll => 'Clear all';

  @override
  String get alertWords_none => 'No alert words yet';

  @override
  String get alertWords_useGlobal => 'Also use my global alert words';

  @override
  String alertWords_useGlobalSubtitle(String words) {
    return 'From App Settings: $words';
  }

  @override
  String get analyzerMarkers_title => 'Analyzer-style markers';

  @override
  String get analyzerMarkers_subtitle =>
      'Draw repeaters, companions, rooms and sensors with the analyzer\'s shapes and colours';

  @override
  String get alertWords_useGlobalNone => 'None set in App Settings yet';

  @override
  String get alertWords_globalTitle => 'Alert words in all channels';

  @override
  String get alertWords_globalHint =>
      'Count like an @mention in every channel, on top of each channel\'s own words. A channel can opt out in its Alert words sheet (channel menu).';

  @override
  String get alertWords_notify => 'Notify for alert words';

  @override
  String get alertWords_notifySubtitle =>
      'A notification even in channels set to Mentions only';

  @override
  String get alertWords_clearGlobal => 'Clear all global alert words';

  @override
  String alertWords_full(int max) {
    return 'Up to $max alert words';
  }

  @override
  String alertWords_badgeLabel(int count) {
    return '$count unread with alert words';
  }

  @override
  String alertWords_chipLabel(String word) {
    return 'Alert word: $word';
  }

  @override
  String get aeicHd_autoStopHint =>
      'The app keeps asking for the missing packets until the picture is whole. Ask for the rest starts it again.';

  @override
  String get appSettings_advertAlerts => 'Sound and vibration for new nodes';

  @override
  String get appSettings_advertAlertsSubtitle =>
      'Off: new nodes show quietly. On a busy mesh they come all the time.';

  @override
  String get appTitle => 'NEXIS Mesh';

  @override
  String get nav_contacts => 'Kapcsolatok';

  @override
  String get nav_channels => 'Csatornák';

  @override
  String get nav_map => 'Térkép';

  @override
  String get common_cancel => 'Mégsem';

  @override
  String get common_ok => 'RENDBEN';

  @override
  String get common_connect => 'Csatlakozás';

  @override
  String get common_unknownDevice => 'Ismeretlen eszköz';

  @override
  String get common_save => 'Megtakarítás';

  @override
  String get common_delete => 'Töröl';

  @override
  String get common_deleteAll => 'Összes törlése';

  @override
  String get common_close => 'Közeli';

  @override
  String get common_done => 'Kész';

  @override
  String get common_edit => 'Szerkesztés';

  @override
  String get common_add => 'Hozzáadás';

  @override
  String get common_settings => 'Beállítások elemre';

  @override
  String get common_disconnect => 'Leválasztás';

  @override
  String get common_connected => 'Csatlakozva';

  @override
  String get common_disconnected => 'Szétkapcsolt';

  @override
  String get common_create => 'Teremt';

  @override
  String get common_continue => 'Folytatás';

  @override
  String get common_share => 'Részesedés';

  @override
  String get common_copy => 'Másolat';

  @override
  String get common_retry => 'Próbálja újra';

  @override
  String get common_hide => 'Elrejt';

  @override
  String get common_remove => 'Távolítsa el';

  @override
  String get common_enable => 'Engedélyezés';

  @override
  String get common_disable => 'Letiltás';

  @override
  String get common_undo => 'Visszavonás';

  @override
  String get messageStatus_sent => 'Küldött';

  @override
  String get messageStatus_delivered => 'Szállítva';

  @override
  String get messageStatus_pending => 'Küldés';

  @override
  String get messageStatus_failed => 'Nem sikerült elküldeni';

  @override
  String get messageStatus_repeated => '– ismételte Heard';

  @override
  String get messageStatus_failedChannel =>
      'A rádió nem tudta elküldeni ezt az üzenetet.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Még nem hallották vissza elég átjátszó segítségével. Újraküldve $resends alkalomból $maxResends alkalomból.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Elküldve, de csak $hops / $required átjátszón keresztül hallották vissza. Lehet, hogy a rádió hatókörénél tovább is eljutott.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Elküldve. A csatornák nem erősítik meg a kézbesítést, ezért ez csak azt jelenti, hogy a rádió elküldötte.';

  @override
  String get messageStatus_sentDirect =>
      'Elküldve. Várakozás a névjegy megerősítésére.';

  @override
  String get mmRepeater_chip => 'MediaMesh';

  @override
  String get mmRepeater_legend => 'MediaMesh repeater';

  @override
  String get mmRepeater_meta => 'MediaMesh';

  @override
  String get mmRepeater_listens => 'listens';

  @override
  String get mmRepeater_sends => 'listens and sends';

  @override
  String modelDownload_title(String name) {
    return 'Downloading the $name';
  }

  @override
  String get modelDownload_subtitle =>
      'On Wi-Fi, in the background. You can keep using the app.';

  @override
  String get modelDownload_upscaler => 'photo upscaler';

  @override
  String get modelDownload_restorer => 'AI voice restorer';

  @override
  String get modelDownload_mimi => 'Mimi voice model';

  @override
  String get modelDownload_imageCodec => 'AI photo codec';

  @override
  String get modelDownload_translation => 'translation model';

  @override
  String mmRepeater_info(String profile, String mode, String ago) {
    return '$profile, $mode, heard $ago';
  }

  @override
  String get mmRepeater_noneKnown =>
      'No MediaMesh repeaters known yet. Find MediaMesh or Discover nearby nodes asks the repeaters in reach; a repeater\'s MediaMesh settings also tell.';

  @override
  String get mosaic_show => 'Photos on the map';

  @override
  String mosaic_showHelp(int count) {
    return 'Thumbnails where each photo was taken, grouped when zoomed out. $count photos have a place.';
  }

  @override
  String get mosaic_tag => 'Tag my photos with where I am';

  @override
  String get mosaic_tagHelp =>
      'Adds 📍 and your position to the caption of photos you send. Everyone who can see the photo sees it.';

  @override
  String get mosaic_all => 'All photos as a timeline';

  @override
  String mosaic_timelineTitle(int count) {
    return '$count photos';
  }

  @override
  String get mosaic_approx => 'About here: where the sender was then';

  @override
  String messageStatus_heardRepeatedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alkalommal',
      one: 'egyszer',
    );
    return '$_temp0 hallották vissza. A közeli átjátszók továbbították.';
  }

  @override
  String get urlImage_enable => 'URL-képek engedélyezése';

  @override
  String get urlImage_possible =>
      'Lehetséges URL-kép; engedélyezze a Beállításokban.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Kikapcsolva az alkalmazásbeállításokban';

  @override
  String get common_reboot => 'Indítsa újra';

  @override
  String get common_loading => 'Terhelés...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_voltageValue(String volts) {
    return '$volts V';
  }

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Automatikus frissítés';

  @override
  String get common_interval => 'Intervallum';

  @override
  String get scanner_title => 'NEXIS Mesh';

  @override
  String scanner_windowsLinkFailed(String name) {
    return 'Windows couldn\'t open a Bluetooth link to $name. Make sure it\'s in range and not connected to a phone or another app, then try again. If your radio uses a PIN, pair it first in Windows Settings > Bluetooth & devices.';
  }

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get contactPhoto_set => 'Set photo';

  @override
  String get contactPhoto_change => 'Change photo';

  @override
  String get contactPhoto_remove => 'Remove photo';

  @override
  String contactPhoto_title(String name) {
    return 'Photo for $name';
  }

  @override
  String get contactPhoto_use => 'Use';

  @override
  String get contactPhoto_hint =>
      'Drag and pinch to place the picture in the circle.';

  @override
  String contactPhoto_failed(String reason) {
    return 'Couldn\'t open the picture: $reason';
  }

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Csatlakozzon TCP-n keresztül';

  @override
  String get tcpHostLabel => 'Végpont';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Kikötő';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Adja meg a végpontot, és csatlakozzon';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Csatlakozás a következőhöz: $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Házigazda szükséges.';

  @override
  String get tcpErrorPortInvalid => 'A portnak 1 és 65535 között kell lennie.';

  @override
  String get tcpErrorUnsupported =>
      'A TCP-átvitel nem támogatott ezen a platformon.';

  @override
  String get tcpErrorTimedOut => 'A TCP-kapcsolat időtúllépése lejárt.';

  @override
  String tcpConnectionFailed(String error) {
    return 'A TCP-kapcsolat sikertelen: $error';
  }

  @override
  String get usbScreenTitle => 'Csatlakoztassa USB-n keresztül';

  @override
  String get usbScreenSubtitle =>
      'Válasszon egy észlelt soros eszközt, és csatlakozzon közvetlenül a MeshCore csomóponthoz.';

  @override
  String get usbScreenStatus => 'Válasszon ki egy USB-eszközt';

  @override
  String get usbScreenNote =>
      'Az USB-soros aktív a támogatott Android-eszközökön és asztali platformokon.';

  @override
  String get usbScreenEmptyState =>
      'Nem található USB-eszköz. Csatlakoztasson egyet, és frissítse.';

  @override
  String get usbErrorPermissionDenied => 'Az USB-engedély megtagadva.';

  @override
  String get usbErrorDeviceMissing =>
      'A kiválasztott USB-eszköz már nem érhető el.';

  @override
  String get usbErrorInvalidPort => 'Válasszon ki egy érvényes USB-eszközt.';

  @override
  String get usbErrorBusy =>
      'Egy másik USB-csatlakozási kérelem már folyamatban van.';

  @override
  String get usbErrorNotConnected => 'Nincs USB-eszköz csatlakoztatva.';

  @override
  String get usbErrorOpenFailed =>
      'Nem sikerült megnyitni a kiválasztott USB-eszközt.';

  @override
  String get usbErrorConnectFailed =>
      'Nem sikerült csatlakozni a kiválasztott USB-eszközhöz.';

  @override
  String get usbErrorUnsupported =>
      'Az USB-soros nem támogatott ezen a platformon.';

  @override
  String get usbErrorAlreadyActive => 'Az USB-kapcsolat már aktív.';

  @override
  String get usbErrorNoDeviceSelected => 'Nem lett kiválasztva USB-eszköz.';

  @override
  String get usbErrorPortClosed => 'Az USB-csatlakozás nincs nyitva.';

  @override
  String get usbErrorConnectTimedOut =>
      'A kapcsolat időtúllépése lejárt. Győződjön meg arról, hogy az eszköz rendelkezik USB Companion firmware-rel.';

  @override
  String get usbFallbackDeviceName => 'Web soros eszköz';

  @override
  String get usbStatus_notConnected => 'Válasszon ki egy USB-eszközt';

  @override
  String get usbStatus_connecting => 'Csatlakozás USB-eszközhöz...';

  @override
  String get usbStatus_searching => 'USB-eszközök keresése...';

  @override
  String get voiceMute_everyChannel => 'Play talks on every channel';

  @override
  String get voiceMute_everyChannelHelp =>
      'Off: talks play live only in the channel you have open. On: talks on any channel play as they arrive, like a scanner.';

  @override
  String get voiceMute_channel => 'Mute voice in this channel';

  @override
  String get voiceMute_channelHelp =>
      'Its talks don\'t play live and its voice messages don\'t play by themselves. They wait in the chat for a tap.';

  @override
  String get voiceMute_menuMute => 'Mute voice';

  @override
  String get voiceMute_menuUnmute => 'Unmute voice';

  @override
  String get voiceMute_mutedNote => 'Voice muted in this channel';

  @override
  String get voiceMute_unmutedNote => 'Voice unmuted in this channel';

  @override
  String get vox_adaptiveSpacingTitle => 'Adaptive spacing';

  @override
  String get vox_adaptiveSpacingSubtitle =>
      'Packets learn to go closer together while the farthest listeners lose almost none, and back off as soon as they lose more. Needs Fast MediaMesh. Switch off for the spacing as it was.';

  @override
  String get vox_dataAudioMediaSubtitle =>
      'Hear incoming photos and videos as a 2400 bps modem: it connects when one starts coming in, then you hear each packet\'s data as it arrives.';

  @override
  String get vox_dataAudioTitle => 'Data Audio';

  @override
  String get vox_sendQueueTitle => 'Send queue';

  @override
  String get vox_sendQueueSubtitle =>
      'Photos, video and voice go out one at a time, voice first, and each packet waits for MediaMesh to go quiet. Switch off if transfers seem slower than they should.';

  @override
  String get vox_errorCorrectionTitle => 'Error correction';

  @override
  String get vox_extraParityTitle => 'Extra parity';

  @override
  String get vox_extraParitySubtitle =>
      'Channel posts end with enough repair packets for the loss listeners report, and photos and voice sent over a long direct route get more parity, so fewer listeners have to ask again. Uses a little more airtime. Needs Error correction.';

  @override
  String get vox_errorCorrectionSubtitle =>
      'Extra packets after each transfer so listeners rebuild what they missed without asking again, and (with Fast MediaMesh) repair packets that mend everyone\'s gaps at once. Older apps and standalones still get every photo and clip. Switch off to ask again for each missing packet instead.';

  @override
  String get vox_fastMediaMeshTitle => 'Fast MediaMesh';

  @override
  String get vox_fastMediaMeshSubtitle =>
      'Repair packets that mend every listener\'s gaps at once, and closer packet spacing through repeaters. Switch off to go back to the way transfers worked before.';

  @override
  String get vox_dataAudioSubtitle =>
      'Hear incoming video as a 2400 bps modem: it connects when a video starts coming in, then you hear each packet\'s data as it arrives.';

  @override
  String usbConnectionFailed(String error) {
    return 'USB csatlakozás sikertelen: $error';
  }

  @override
  String get scanner_scanning => 'Eszközök keresése...';

  @override
  String get scanner_connecting => 'Csatlakozás...';

  @override
  String get scanner_disconnecting => 'Leválasztás...';

  @override
  String get scanner_notConnected => 'Nincs csatlakoztatva';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Csatlakozva a következőhöz: $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'MeshCore eszközök keresése...';

  @override
  String get scanner_tapToScan =>
      'Koppintson a Keresés elemre a MeshCore-eszközök megkereséséhez';

  @override
  String scanner_connectionFailed(String error) {
    return 'A csatlakozás sikertelen: $error';
  }

  @override
  String get scanner_stop => 'Leállítás';

  @override
  String get scanner_scan => 'Keresés';

  @override
  String get scanner_bluetoothOff => 'Bluetooth ki van kapcsolva';

  @override
  String get scanner_bluetoothOffMessage =>
      'Kérjük, kapcsolja be a Bluetooth-t az eszközök kereséséhez';

  @override
  String get scanner_chromeRequired => 'Chrome böngésző szükséges';

  @override
  String get scanner_chromeRequiredMessage =>
      'Ehhez a webes alkalmazáshoz Google Chrome vagy Chromium-alapú böngésző szükséges a Bluetooth támogatásához.';

  @override
  String get scanner_enableBluetooth => 'Bluetooth engedélyezése';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'A Bluetooth nem érhető el a böngészőben. Inkább csatlakoztasson USB-n keresztül.';

  @override
  String get device_quickSwitch => 'Gyors váltás';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Beállítások elemre';

  @override
  String get settings_deviceInfo => 'Készülék Info';

  @override
  String get settings_appSettings => 'Alkalmazásbeállítások';

  @override
  String get settings_appSettingsSubtitle =>
      'Értesítések, üzenetküldés és térképbeállítások';

  @override
  String get settings_export => 'Exportálás';

  @override
  String get settings_exportSubtitle =>
      'Névjegyek és átjátszók exportálása GPX-ként';

  @override
  String get backupRestore_title => 'Mentés és visszaállítás';

  @override
  String get backupRestore_subtitle =>
      'Alkalmazásadatok és rádióbeállítások mentése vagy visszaállítása';

  @override
  String get backupRestore_import => 'Importálás';

  @override
  String get backupRestore_selectImportFile => 'Fájl importálása';

  @override
  String get backupRestore_password => 'Jelszó (opcionális)';

  @override
  String get backupRestore_passwordHelp =>
      'A jelszó titkosítja a fájlt. Üresen titkosítatlan szöveg mentődik, amely privát/csatornakulcsokat, előzményeket és hitelesítő adatokat tartalmazhat.';

  @override
  String get backupRestore_importUnavailable =>
      'Ellenőrizze a jelszót, vagy válasszon támogatott mentési fájlt.';

  @override
  String get backupRestore_items => 'Mentési és visszaállítási elemek';

  @override
  String get backupRestore_nodeSettings => 'Csomópont beállításai';

  @override
  String get backupRestore_nodeSettingsDescription =>
      'Eszköznév, privát és nyilvános kulcs, rádióbeállítások és régiók';

  @override
  String get backupRestore_deviceName => 'Eszköznév';

  @override
  String get backupRestore_privateKey => 'Privát kulcs (érzékeny)';

  @override
  String get backupRestore_publicKey => 'Nyilvános kulcs';

  @override
  String get backupRestore_radioSettings => 'Rádióbeállítások';

  @override
  String get backupRestore_regions => 'Régiók';

  @override
  String get backupRestore_location => 'Hely';

  @override
  String get backupRestore_contactSettings => 'Névjegybeállítások';

  @override
  String get backupRestore_privacySettings => 'Adatvédelmi beállítások';

  @override
  String get backupRestore_contactsData => 'Névjegyek';

  @override
  String get backupRestore_perContactSettings => 'Névjegybeállítások és szűrők';

  @override
  String get backupRestore_contactGroups => 'Névjegycsoportok';

  @override
  String get backupRestore_contactHistory => 'Névjegyek előzményei';

  @override
  String get backupRestore_channelsData => 'Csatornák';

  @override
  String get backupRestore_channelFilters => 'Üzenetszűrő beállításai';

  @override
  String get backupRestore_channelSettings => 'Csatornabeállítások';

  @override
  String get backupRestore_communities => 'Közösségek';

  @override
  String get backupRestore_channelHistory => 'Csatornaelőzmények';

  @override
  String get backupRestore_locationSettings => 'Helybeállítások';

  @override
  String get backupRestore_locationSettingsDescription =>
      'Hely, névjegy- és adatvédelmi beállítások';

  @override
  String get backupRestore_appSettings => 'Alkalmazásbeállítások';

  @override
  String get backupRestore_appSettingsDescription =>
      'Alkalmazás-előbeállítások és megjelenés';

  @override
  String get backupRestore_ipfsKey => 'IPFS API-kulcs (érzékeny)';

  @override
  String get backupRestore_stadiaMapKey => 'Stadia Maps API-kulcs (érzékeny)';

  @override
  String get backupRestore_contacts => 'Névjegyek';

  @override
  String get backupRestore_contactsDescription =>
      'Névjegyek, névjegyenkénti szűrők és beállítások, csoportok és üzenetelőzmények';

  @override
  String get backupRestore_discoveredContacts => 'Felfedezett névjegyek';

  @override
  String get backupRestore_discoveredContactsDescription =>
      'Felfedezett névjegyek és mentett adataik';

  @override
  String get backupRestore_bookmarks => 'Könyvjelzők';

  @override
  String get backupRestore_channels => 'Csatornák';

  @override
  String get backupRestore_channelsDescription =>
      'Csatornák, csatornaszűrők, közösségek és üzenetelőzmények';

  @override
  String get backupRestore_backup => 'Mentés létrehozása';

  @override
  String get backupRestore_restore => 'Kijelöltek visszaállítása';

  @override
  String get backupRestore_backupComplete => 'A mentési fájl elkészült.';

  @override
  String get backupRestore_restoreComplete =>
      'A visszaállítás kész. Csatlakozzon újra, ha a rádió azonosítóját is visszaállította.';

  @override
  String get backupRestore_missingModelsTitle =>
      'A modellek nincsenek letöltve';

  @override
  String get backupRestore_missingModelsMessage =>
      'A visszaállított beállítások olyan modelleket választanak, amelyek nem érhetők el ezen az eszközön. Letölti őket most?';

  @override
  String get backupRestore_downloadModels => 'Modellek letöltése';

  @override
  String get backupRestore_downloading => 'Letöltés…';

  @override
  String get backupRestore_cancelDownload => 'Letöltés megszakítása';

  @override
  String backupRestore_failed(String error) {
    return 'A mentési művelet sikertelen: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'A mentési fájl nagyobb a 100 MB-os korlátnál.';

  @override
  String get backupRestore_selectAtLeastOne =>
      'Válasszon ki legalább egy elemet.';

  @override
  String get backupRestore_replaceIdentityTitle =>
      'Lecseréli a rádió azonosítóját?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'A csomópont-beállítások visszaállítása lecseréli a csatlakoztatott rádió privát kulcsát és megváltoztatja az azonosítóját. Csak szándékosan folytassa.';

  @override
  String get settings_nodeSettings => 'Csomópont beállításai';

  @override
  String get settings_nodeName => 'Csomópont neve';

  @override
  String get settings_nodeNameNotSet => 'Nincs beállítva';

  @override
  String get settings_nodeNameHint => 'Írja be a csomópont nevét';

  @override
  String get settings_nodeNameUpdated => 'Név frissítve';

  @override
  String get settings_radioSettings => 'Rádióbeállítások';

  @override
  String get settings_radioSettingsSubtitle =>
      'Frekvencia, teljesítmény, szórási tényező';

  @override
  String get settings_radioSettingsUpdated => 'A rádió beállításai frissítve';

  @override
  String get settings_radioSettingsNotApplied =>
      'A rádió nem alkalmazta ezeket a beállításokat';

  @override
  String get settings_pathHashModeNotApplied =>
      'A rádióbeállítások érvénybe léptek, de a rádió nem erősítette meg az új útvonal-hash méretet';

  @override
  String get settings_regionSettings => 'Tájak';

  @override
  String get settings_regionSettingsSubtitle =>
      'Kincstani megjelenítette gyakorlatos területeket';

  @override
  String get settings_regionEmptyExplanation =>
      'A tájak a megadott terület átjátszóira korlátozzák a flood üzeneteket. Töltse le őket a közeli átjátszókról, vagy adjon hozzá tájat név szerint.';

  @override
  String get settings_regionFetchFromRepeaters => 'Lekérés az átjátszókról';

  @override
  String get settings_regionDefault => 'Alapértelmezett táj';

  @override
  String get settings_regionDefaultSubtitle =>
      'Azok a csatornák használják, amelyeknek nincs saját tájuk';

  @override
  String get settings_regionDefaultNone => 'Nincs';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Rádió alapértelmezése ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Nincs táj (korlátlan)';

  @override
  String get settings_regionRadioDefault => 'A rádió alapértelmezett tája';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'A rádión van tárolva. A táj nélkül küldött flood üzenetekhez ezt használja, ebből az alkalmazásból és a rádióhoz csatlakozó bármely másik alkalmazásból is.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'A rádió alapértelmezett tája frissítve';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Nem sikerült frissíteni a rádió alapértelmezett tájat';

  @override
  String get settings_regionManagement_screenTitle => 'Regionális Kezelés';

  @override
  String get settings_regionNameHint => 'Felhasználja a regioni név';

  @override
  String get settings_regionAddRegion => 'Egyes region';

  @override
  String get settings_regionFetchRegions => 'Féregelmezők a repeaterekból';

  @override
  String get settings_regionFetchRegionsFail => 'Nem található egyéb területek';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Ez a terítet nemisértették meg.';

  @override
  String get settings_regionName => 'Feldúr Neve';

  @override
  String get settings_regionDeleted => 'Felült region';

  @override
  String get settings_deleteRegion => 'Felajánlatos Tér';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Kell kiszámítsd a ${region}ot a részekre?';
  }

  @override
  String get settings_location => 'hely';

  @override
  String get settings_locationSubtitle => 'GPS koordináták';

  @override
  String get settings_locationUpdated => 'A hely- és GPS-beállítások frissítve';

  @override
  String get settings_locationBothRequired =>
      'Adja meg a szélességi és hosszúsági fokokat is.';

  @override
  String get settings_locationInvalid =>
      'Érvénytelen szélesség vagy hosszúság.';

  @override
  String get settings_locationGPSEnable => 'GPS engedélyezése';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Lehetővé teszi a GPS számára a hely automatikus frissítését.';

  @override
  String get settings_locationIntervalSec => 'GPS intervallum (másodperc)';

  @override
  String get settings_locationIntervalInvalid =>
      'Az intervallumnak legalább 60 másodpercnek kell lennie, és kevesebbnek kell lennie 86 400 másodpercnél.';

  @override
  String get settings_latitude => 'Szélesség';

  @override
  String get settings_longitude => 'Hosszúság';

  @override
  String get settings_contactSettings => 'Kapcsolati beállítások';

  @override
  String get settings_contactSettingsSubtitle =>
      'A névjegyek hozzáadásának beállításai.';

  @override
  String get settings_privacyMode => 'Adatvédelmi mód';

  @override
  String get settings_privacyModeSubtitle =>
      'Név/hely elrejtése a hirdetésekben';

  @override
  String get settings_privacyModeToggle =>
      'Kapcsolja be az adatvédelmi módot, hogy elrejtse nevét és tartózkodási helyét a hirdetésekben.';

  @override
  String get settings_privacyModeEnabled => 'Az adatvédelmi mód engedélyezve';

  @override
  String get settings_privacyModeDisabled => 'Az adatvédelmi mód letiltva';

  @override
  String get settings_privacy => 'Adatvédelmi beállítások';

  @override
  String get settings_privacySubtitle =>
      'Szabályozza, hogy milyen információkat osztanak meg.';

  @override
  String get settings_privacySettingsDescription =>
      'Válassza ki, hogy eszköze milyen információkat ossza meg másokkal.';

  @override
  String get settings_denyAll => 'Mindent tagadni';

  @override
  String get settings_allowByContact => 'Engedélyezés kapcsolatjelző jelzőkkel';

  @override
  String get settings_allowAll => 'Minden engedélyezése';

  @override
  String get settings_telemetryBaseMode => 'Telemetriai alapmód';

  @override
  String get settings_telemetryLocationMode =>
      'Telemetriás helymeghatározási mód';

  @override
  String get settings_telemetryEnvironmentMode => 'Telemetriás környezeti mód';

  @override
  String get settings_telemetryPerContactHint =>
      'Ha engedélyezni szeretné a kapcsolatot, nyissa meg a csevegését, és válassza a menüben a Kapcsolati beállítások lehetőséget.';

  @override
  String get settings_advertLocation => 'Hirdetés helye';

  @override
  String get settings_advertLocationSubtitle =>
      'A hirdetésben szerepeljen a helyszín.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatikus zero-hop hirdetés GPS-frissítéskor';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Ha a GPS-helyzet megváltozik, küldjön zero-hop hirdetést (a hirdetésben helymegadás szükséges).';

  @override
  String get settings_multiAck => 'Multi-ACK';

  @override
  String get settings_multiAckSubtitle =>
      'További ACK-kat küld a jobb kézbesítés érdekében; több műsoridőt igényel';

  @override
  String get settings_telemetryModeUpdated => 'Telemetriai mód frissítve';

  @override
  String get settings_actions => 'Akciók';

  @override
  String get settings_deleteAllPaths => 'Az összes elérési út törlése';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Törölje az összes elérési utat a névjegyekből.';

  @override
  String get settings_sendAdvertisement => 'Hirdetés küldése';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Jelenlét a közvetítésben most';

  @override
  String get settings_advertisementSent => 'Hirdetés elküldve';

  @override
  String get settings_syncTime => 'Szinkronizálási idő';

  @override
  String get settings_syncTimeSubtitle =>
      'Az eszköz órájának beállítása a telefon idejére';

  @override
  String get settings_timeSynchronized => 'Idő szinkronizálva';

  @override
  String get settings_refreshContacts => 'Névjegyek frissítése';

  @override
  String get settings_refreshContactsSubtitle =>
      'Névjegylista újratöltése az eszközről';

  @override
  String get settings_rebootDevice => 'Eszköz újraindítása';

  @override
  String get settings_rebootDeviceSubtitle => 'Indítsa újra a MeshCore eszközt';

  @override
  String get settings_rebootDeviceConfirm =>
      'Biztosan újra akarja indítani az eszközt? Megszakad a kapcsolat.';

  @override
  String get settings_debug => 'Hibakeresés';

  @override
  String get settings_companionDebugLog => 'Companion hibaelhárítási napló';

  @override
  String get settings_companionDebugLogSubtitle =>
      'BLE/TCP/USB parancsok, válaszok és nyers adatok';

  @override
  String get settings_appDebugLog => 'Alkalmazás hibakeresési naplója';

  @override
  String get settings_appDebugLogSubtitle => 'Alkalmazás hibakeresési üzenetei';

  @override
  String get settings_about => 'Körülbelül';

  @override
  String settings_aboutVersion(String version) {
    return 'NEXIS Mesh v$version';
  }

  @override
  String get settings_aboutLegalese => '© 2026 Ursus Works. Based on MeshCore Open, © 2025 zjs81 (MIT).';

  @override
  String get settings_aboutDescription =>
      'Nyílt forráskódú Flutter kliens MeshCore LoRa mesh hálózati eszközökhöz.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'LOS magassági adatok: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Név';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoStatus => 'Állapot';

  @override
  String get settings_infoBattery => 'Akkumulátor';

  @override
  String get settings_infoPublicKey => 'Nyilvános kulcs';

  @override
  String get settings_publicKeyCopied => 'Nyilvános kulcs másolva';

  @override
  String get settings_infoContactsCount => 'Névjegyek száma';

  @override
  String get settings_infoChannelCount => 'Csatornaszám';

  @override
  String get settings_infoHardware => 'Hardverő';

  @override
  String get settings_infoFirmware => 'Firmver';

  @override
  String get settings_presets => 'Előbeállítások';

  @override
  String get settings_presetCustom => 'Egyéni';

  @override
  String get settings_radioMatchWarning =>
      'Az összes csomóponttal, amelyhez kapcsolódik, azonos frekvenciát, sávszélességet és SF-et kell használni. A kódolási arány (CR) eltérhet.';

  @override
  String get settings_frequency => 'Frekvencia (MHz)';

  @override
  String get settings_frequencyHelper => '300,0 - 2500,0';

  @override
  String get settings_frequencyInvalid =>
      'Érvénytelen frekvencia (300-2500 MHz)';

  @override
  String get settings_bandwidth => 'Sávszélesség';

  @override
  String get settings_spreadingFactor => 'Szórási tényező';

  @override
  String get settings_codingRate => 'Kódolási sebesség';

  @override
  String get settings_txPower => 'TX teljesítmény (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min–$max dBm';
  }

  @override
  String get settings_txPowerInvalid =>
      'Érvénytelen TX teljesítmény (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Hálózaton kívüli ismétlés';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return '$freq MHz frekvencia beállítva a hálózaton kívüli ismétléshez';
  }

  @override
  String get settings_clientRepeatOffGridSubtitle =>
      'Repeat others\' packets on the off-grid channel (918 MHz, 62.5 kHz in the US), with MediaMesh beside it on 918.800 MHz. Your settings come back when you turn it off.';

  @override
  String get settings_clientRepeatRadio2Failed =>
      'Radio settings saved, but the radio didn\'t change MediaMesh. Check radio2 in MediaMesh Settings.';

  @override
  String get settings_clientRepeatSubtitle =>
      'Engedélyezze az eszköznek, hogy megismételje a mesh-csomagokat mások számára';

  @override
  String get settings_clientRepeatFreqWarning =>
      'A hálózaton kívüli ismétlés 433, 869 vagy 918 MHz frekvenciát igényel';

  @override
  String settings_error(String message) {
    return 'Hiba: $message';
  }

  @override
  String get appSettings_title => 'Alkalmazásbeállítások';

  @override
  String get appSettings_appearance => 'Megjelenés';

  @override
  String get appSettings_theme => 'Téma';

  @override
  String get appSettings_themeSystem => 'Rendszer alapértelmezett';

  @override
  String get appSettings_themeLight => 'Világos';

  @override
  String get appSettings_themeDark => 'Sötét';

  @override
  String get appSettings_colorTheme => 'Színtéma';

  @override
  String get appSettings_holidayAnimations => 'Ünnepi üzenet-animációk';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Denevérek, pulyka, Mikulás vagy tűzijáték, ha valaki ünnepi jókívánságot küld';

  @override
  String get themes_title => 'Témák';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Alapszínek, a Világos / Sötét beállítást követi';

  @override
  String get themes_builtIn => 'Beépített';

  @override
  String get themes_holidays => 'Ünnepek';

  @override
  String get themes_holidayAutoSwitch => 'Automatikus váltás';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Minden ünnep témáját használja az ünnep előtt 17 nappal kezdve, magán az ünnepen is';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'A(z) $holiday téma automatikusan be van kapcsolva. Az ünnep után visszaáll a saját témád.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Automatikusan bekapcsolva';

  @override
  String get themes_myThemes => 'Saját témáim';

  @override
  String get themes_myThemesEmpty =>
      'Készíts saját témát egy háttér és egy kiemelőszín kiválasztásával.';

  @override
  String get themes_create => 'Téma létrehozása';

  @override
  String get themes_import => 'Téma importálása';

  @override
  String get themes_importHint => 'Illeszd be a téma kódját';

  @override
  String get themes_importInvalid => 'Ez nem érvényes témakód';

  @override
  String themes_imported(String name) {
    return 'A(z) „$name” téma hozzáadva';
  }

  @override
  String get themes_customize => 'Másolat testreszabása';

  @override
  String get themes_copyCode => 'Témakód másolása';

  @override
  String get themes_codeCopied => 'Témakód másolva';

  @override
  String themes_deleteConfirm(String name) {
    return 'Törlöd a(z) „$name” témát?';
  }

  @override
  String themes_copyName(String name) {
    return '$name másolata';
  }

  @override
  String get themes_newTitle => 'Új téma';

  @override
  String get themes_editTitle => 'Téma szerkesztése';

  @override
  String get themes_name => 'Név';

  @override
  String get themes_nameRequired => 'Adj nevet a témádnak';

  @override
  String get themes_background => 'Háttér';

  @override
  String get themes_backgroundHelp => 'Sötét háttérrel sötét téma lesz';

  @override
  String get themes_accent => 'Kiemelőszín';

  @override
  String get themes_accentHelp =>
      'Gombok, kiemelések és a saját üzenetbuborékaid';

  @override
  String get themes_hexColor => 'Hexa színkód';

  @override
  String get themes_preview => 'Előnézet';

  @override
  String get themes_previewIncoming => 'Van valaki a hálón ma este?';

  @override
  String get themes_previewOutgoing => 'Hangosan és tisztán!';

  @override
  String get themes_previewSwitch => 'Értesítések';

  @override
  String get themes_lowContrast =>
      'A kiemelőszín nehezen látszik ezen a háttéren';

  @override
  String get themes_saveAndUse => 'Mentés és használat';

  @override
  String get themes_icons => 'Ikonok';

  @override
  String get themes_iconsHelp =>
      'Koppints egy ikonra, hogy másik ikonra vagy saját képre cseréld';

  @override
  String get themes_iconChanged => 'Módosítva';

  @override
  String get themes_iconSend => 'Küldés gomb';

  @override
  String get themes_iconRepeater => 'Átjátszók';

  @override
  String get themes_iconRoom => 'Szobák';

  @override
  String get themes_iconSensor => 'Érzékelők';

  @override
  String get themes_mapMarkers => 'Térképjelölők';

  @override
  String get themes_mapMarkersHelp =>
      'Cseréld le a csomópontok és a te jelölődet a térképen';

  @override
  String get themes_iconUsePicture => 'Kép használata';

  @override
  String get themes_iconReset => 'Alapértelmezett ikon használata';

  @override
  String get themes_iconPictureFailed => 'Ezt a képet nem sikerült használni';

  @override
  String get themes_exportFile => 'Exportálás fájlba';

  @override
  String get themes_exportAll => 'Témáim exportálása';

  @override
  String get themes_importFile => 'Importálás fájlból';

  @override
  String get themes_pasteCode => 'Témakód beillesztése';

  @override
  String get themes_exportFailed => 'A témákat nem sikerült exportálni';

  @override
  String themes_importFileResult(int count) {
    return '$count téma importálva';
  }

  @override
  String get themes_importFileNone => 'Nem található téma ebben a fájlban';

  @override
  String get chatBackground_title => 'Csevegés háttere';

  @override
  String get chatBackground_thisChatOnly => 'Csak ennél a csevegésnél';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'A(z) „$name” témád minden csevegésben beállítja a hátteret. Kapcsold ki ezt a témában, hogy ezt használhasd.';
  }

  @override
  String get chatBackground_none => 'Nincs';

  @override
  String get chatBackground_picture => 'Kép';

  @override
  String get chatBackground_choosePicture => 'Kép kiválasztása';

  @override
  String get chatBackground_pictureFailed =>
      'Ezt a képet nem sikerült használni';

  @override
  String get chatBackground_fade => 'Halványítás';

  @override
  String get themes_chatBackground => 'Csevegés háttere';

  @override
  String get themes_chatBackgroundHelp =>
      'Azokban a csevegésekben jelenik meg, amelyeknek nincs saját hátterük';

  @override
  String get themes_chatBackgroundEverywhere => 'Használat minden csevegésben';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Az egyes csevegésekhez beállított hátteret is felülírja';

  @override
  String get appSettings_language => 'Nyelv';

  @override
  String get appSettings_languageSystem => 'Rendszer alapértelmezett';

  @override
  String get appSettings_languageEn => 'angol';

  @override
  String get appSettings_languageFr => 'Français';

  @override
  String get appSettings_languageEs => 'Español';

  @override
  String get appSettings_languageDe => 'Deutsch';

  @override
  String get appSettings_languagePl => 'Polski';

  @override
  String get appSettings_languageSl => 'Slovenščina';

  @override
  String get appSettings_languagePt => 'Português (Brasil)';

  @override
  String get appSettings_languagePtPt => 'Português (Portugal)';

  @override
  String get appSettings_languageIt => 'Italiano';

  @override
  String get appSettings_languageZh => '中文';

  @override
  String get appSettings_languageSv => 'Svenska';

  @override
  String get appSettings_languageNl => 'Nederlands';

  @override
  String get appSettings_languageSk => 'Slovenčina';

  @override
  String get appSettings_languageBg => 'Български';

  @override
  String get appSettings_languageRu => 'Русский';

  @override
  String get appSettings_languageUk => 'Українська';

  @override
  String get appSettings_languageCs => 'Čeština';

  @override
  String get repeater_pathHashModeOption0 => '1 bájt';

  @override
  String get repeater_pathHashModeOption1 => '2 bájt';

  @override
  String get repeater_pathHashModeOption2 => '3 bájt';

  @override
  String get repeater_pathHashModeOption3 => '4 bájt';

  @override
  String get settings_pathHashModeHelper =>
      'Az elküldött flood csomagok útvonalában rögzített csomópontazonosító mérete: 1 bájt (256 azonosító, legfeljebb 64 ugrás), 2 bájt (65 ezer, legfeljebb 32 ugrás), 3 bájt (16 millió, legfeljebb 21 ugrás). A nagyobb azonosítók csökkentik az ütközéseket, de az v1.14-nél régebbi firmware-t futtató átjátszók eldobják a 2 vagy 3 bájtos azonosítókat tartalmazó csomagokat.';

  @override
  String settings_requiresFirmware(String version) {
    return '$version vagy újabb firmware szükséges';
  }

  @override
  String get appSettings_channelMinHops =>
      'A csatornaüzenetek újraküldése, amíg elég messzire nem jutnak';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Ha az üzenet nem érkezik vissza elég átjátszón keresztül, küldje el újra. Több adásidőt igényel.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Szükséges ugrások: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-szer',
      one: '1-szer',
    );
    return 'Legfeljebb $_temp0 újraküldés';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'A közeli különböző átjátszókat is számolja';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count különböző közeli átjátszó',
      one: '1 közeli átjátszó',
    );
    return 'Az üzenetet elküldöttnek tekinti, ha $_temp0 továbbítja, még ha nem is hallja, hogy tovább halad.';
  }

  @override
  String get appSettings_enableMessageTracing =>
      'Teljes átjátszó útvonal megjelenítése az üzenetekben';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Az ismétlések számát és az átviteli időket is megjeleníti. Hosszan nyomja meg az üzenetet, majd válassza az Útvonal lehetőséget a teljes részletekért.';

  @override
  String get appSettings_regionOnHopsLine => 'Régió az ugrásszám mellett';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'A csatornaüzenet régiója az ugrásszámmal azonos sorban jelenik meg, nem alatta.';

  @override
  String get appSettings_showCompressionIndicator => 'Tömörítésjelző';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Ikon megjelenítése a SMAZ-szal tömörített üzeneteken.';

  @override
  String get appSettings_notifications => 'Értesítések';

  @override
  String get appSettings_enableNotifications => 'Értesítések engedélyezése';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Értesítések fogadása üzenetekről és hirdetésekről';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Értesítési engedély megtagadva';

  @override
  String get appSettings_notificationsEnabled => 'Értesítések engedélyezve';

  @override
  String get appSettings_notificationsDisabled => 'Az értesítések letiltva';

  @override
  String get appSettings_messageNotifications => 'Üzenetértesítések';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Értesítés megjelenítése új üzenetek fogadásakor';

  @override
  String get appSettings_batteryOptimization => 'Háttérben futó tevékenység';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Állítsa be a NEXIS Mesh alkalmazást az akkumulátorbeállításokban a „Ne optimalizálja” értékre, hogy az üzenetek a háttérben is érkezzenek';

  @override
  String get appSettings_chatStyle => 'Chat style';

  @override
  String get appSettings_chatStyleIphone => 'iPhone';

  @override
  String get appSettings_chatStyleIphoneHelp =>
      'Like Messages on an iPhone: blue bubbles for yours, grey for others, runs of messages joined, the time in headers';

  @override
  String chat_metaHops(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hops',
      one: '1 Hop',
    );
    return '$_temp0';
  }

  @override
  String chat_metaHashBytes(int count) {
    return '$count-byte';
  }

  @override
  String chat_metaHeardRepeats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heard $count Repeats',
      one: 'Heard 1 Repeat',
    );
    return '$_temp0';
  }

  @override
  String get appSettings_chatStyleAndroid => 'Android';

  @override
  String get appSettings_chatStyleAndroidHelp =>
      'Like Google Messages: soft blue bubbles for yours, grey for others, runs of messages joined, names and avatars in colour';

  @override
  String get appSettings_chatStyleBackground => 'App background';

  @override
  String get appSettings_chatStyleBackgroundSubtitle =>
      'Chats on the style\'s own app background, like Discord\'s grey or iMessage\'s black';

  @override
  String get appSettings_mircTimestamps => 'mIRC timestamps';

  @override
  String get appSettings_mircTimestampsSubtitle =>
      'Start each mIRC line with its time, [23:45]';

  @override
  String get appSettings_chatStyleMirc => 'mIRC';

  @override
  String get appSettings_chatStyleMircHelp =>
      'Like mIRC: no bubbles, every line as [time] <nick> message in a monospace font, nicks in colour, /me actions';

  @override
  String get appSettings_chatStyleStandard => 'NEXIS Mesh';

  @override
  String get appSettings_chatStyleStandardHelp =>
      'The app\'s own bubbles, each person in the colour the official MeshCore app gives them';

  @override
  String get appSettings_chatStyleWadamesh => 'Wadamesh TAK';

  @override
  String get appSettings_chatStyleWadameshHelp =>
      'Frosted glass bubbles, each sender\'s in their own colour, the same as on a standalone';

  @override
  String get appSettings_chatStyleClassic => 'MeshCore Classic';

  @override
  String get appSettings_chatStyleClassicHelp =>
      'Blue bubbles for yours and grey for others, with the time, hops and path hash size under each one, like the official MeshCore app';

  @override
  String get appSettings_chatStyleIcq => 'ICQ';

  @override
  String get appSettings_chatStyleIcqHelp =>
      'Like ICQ\'s message window: no bubbles, each message under its sender\'s name and time, yours in red and theirs in blue';

  @override
  String get appSettings_chatStyleDiscord => 'Discord';

  @override
  String get appSettings_chatStyleDiscordHelp =>
      'Like Discord: no bubbles, each run of messages under one avatar, with the name in bold and the time beside it';

  @override
  String get appSettings_chatStyleOpenClassic => 'MeshCore Open Classic';

  @override
  String get appSettings_chatStyleOpenClassicHelp =>
      'MeshCore Open as it was: the app\'s own bubbles and its own colours for people';

  @override
  String get appSettings_chatStylePreviewReceived => 'Are you on the ridge?';

  @override
  String get appSettings_chatStylePreviewSent => 'Yes, heading down now';

  @override
  String get appSettings_chatStyleSignal => 'Signal';

  @override
  String get appSettings_chatStyleSignalHelp =>
      'Like the Signal app: blue bubbles for yours, plain grey for others, a run of messages joined into one block';

  @override
  String get appSettings_brightChatIcons => 'Brighter chat icons';

  @override
  String get appSettings_brightChatIconsSubtitle =>
      'Fill each avatar with its colour';

  @override
  String get appSettings_channelMessageNotifications =>
      'Csatorna üzenetek értesítései';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Értesítés megjelenítése csatornaüzenetek fogadásakor';

  @override
  String get appSettings_advertisementNotifications => 'Hirdetési értesítések';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Értesítés megjelenítése új csomópontok felfedezésekor';

  @override
  String get appSettings_messaging => 'Üzenetküldés';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Útvonal törlése a Max. újrapróbálkozásnál';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'A kapcsolat mentett útvonalának visszaállítása, ha minden küldési próbálkozás sikertelen';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Az útvonalak törlődnek, ha minden küldési próbálkozás sikertelen';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Az útvonalak nem törlődnek automatikusan';

  @override
  String get appSettings_autoRouteRotation => 'Automatikus útvonalváltás';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Minden közvetlen próbálkozásnál másik ismert útvonalat próbál. A későbbiek Flood. Kikapcsolva a kapcsolat jelenlegi útvonalát használja.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Az automatikus útvonalforgatás engedélyezve';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Az automatikus útvonalforgatás letiltva';

  @override
  String get appSettings_maxMessageRetries =>
      'Üzenet újrapróbálkozások maximális száma';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Az üzenet sikertelenként való megjelölése előtti újrapróbálkozások száma';

  @override
  String appSettings_directRetries(int count) {
    return 'Közvetlen próbálkozások: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Hányszor próbáljon ismert útvonalat. Akkor is beállítható, ha az automatikus útvonalváltás ki van kapcsolva.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Flood próbálkozások: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Hányszor használjon Floodot. A Flood több adásidőt használ. Bekapcsolt váltásnál a közvetlen próbálkozások után jönnek.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Bejelentkezési próbálkozások: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Hányszor próbáljon bejelentkezni egy átjátszóra vagy room szerverre, mielőtt feladja.';

  @override
  String get appSettings_repeatersAndRooms => 'Átjátszók és szobák';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Átjátszó órájának szinkronizálása belépéskor';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Sikeres átjátszó-belépés után clock sync megy ki. Minden átjátszó továbbra lehet Alapértelmezett, Be vagy Ki.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Jelszómező fókuszba';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Átjátszó vagy szoba belépésének megnyitásakor a kurzor az üres jelszómezőbe kerül. Kikapcsolva a párbeszéd látható marad, amíg meg nem érinti a mezőt.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Átjátszó- és szobabeállítások visszaállítása';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Visszaállítja a szakasz beállításait. Az egyes átjátszóknál mentett választás megmarad.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Átjátszó- és szobabeállítások visszaállítva';

  @override
  String get appSettings_ipfsImageLinks => 'IPFS-szolgáltató beállítása';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'URL-képek (vagy fájlok) feltöltése IPFS-szolgáltatóval, fogadás az alapértelmezett átjárón keresztül';

  @override
  String get appSettings_loadLinkImages => 'Képek betöltése hivatkozásokból';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'A hivatkozásokban lévő képek megjelenítése az üzenetekben. A kép betöltése megosztja az IP-címedet a képet tároló webhellyel.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Hivatkozott képek megjelenítése minden csevegésben';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'A hivatkozott képek betöltése minden csevegésben, ha ott nem kapcsoltad ki. Ez minden csevegésben megosztja az IP-címedet a képtárolókkal.';

  @override
  String get appSettings_publicIpfsGateway => 'Nyilvános átjáró';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Kikapcsolva';

  @override
  String get appSettings_ipfsGatewayCustom => 'Egyéni (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Feltöltési szolgáltató';

  @override
  String get appSettings_uploadIpfsGateway => 'Feltöltési átjáró';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Átjáró a kép vagy fájl URL-hivatkozásként való megosztásához. Hagyd üresen az ipfs: formátumhoz, amelyet más kliensek esetleg nem tudnak megnyitni.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Feltöltési végpont';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'A fájlok feltöltéséhez használt API-végpont';

  @override
  String get appSettings_uploadIpfsApiKey => 'Feltöltési API-kulcs';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'A nyilvános átjáró az ipfs: formátumú képeket tölti le. A feltöltési átjáró a feltöltött URL-képek vagy fájlok megosztási hivatkozásait hozza létre.';

  @override
  String get appSettings_battery => 'Akkumulátor';

  @override
  String get appSettings_batteryChemistry => 'Akkumulátor kémia';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Beállítás eszközenként ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'A választáshoz csatlakozzon egy eszközhöz';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2 V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2 V)';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0-4,35 V)';

  @override
  String get appSettings_mapDisplay => 'Térkép megjelenítése';

  @override
  String get appSettings_showRepeaters => 'Átjátszók megjelenítése';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Az átjátszó csomópontok megjelenítése a térképen';

  @override
  String get appSettings_showChatNodes => 'Chat csomópontok megjelenítése';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'A csevegési csomópontok megjelenítése a térképen';

  @override
  String get appSettings_showOtherNodes => 'Más csomópontok megjelenítése';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Más csomóponttípusok megjelenítése a térképen';

  @override
  String get appSettings_showOnlineLinks =>
      'Online térkép kapcsolatainak megjelenítése';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'A csomópontok közötti kapcsolatvonalak megjelenítése az online térképről';

  @override
  String get appSettings_showRepeaterPath => 'Repeaters under hop count';

  @override
  String get appSettings_showRepeaterPathSubtitle =>
      'Show the repeaters a message, voice clip or photo came through, in order from the sender to you, and which radio carried it. When off, voice and photos show only their MediaMesh hop count.';

  @override
  String get chat_repeaterPathMedia => 'Voice/photo packets';

  @override
  String get chat_repeaterPathUnknown => 'Unknown repeater';

  @override
  String get appSettings_timeFilter => 'Időszűrő';

  @override
  String get appSettings_timeFilterShowAll =>
      'Az összes csomópont megjelenítése';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Az elmúlt $hours óra csomópontjainak megjelenítése';
  }

  @override
  String get appSettings_mapTimeFilter => 'Térkép időszűrő';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Ezen az időn belül felfedezett csomópontok megjelenítése:';

  @override
  String get appSettings_allTime => 'Mindig';

  @override
  String get appSettings_lastHour => 'Utolsó óra';

  @override
  String get appSettings_last6Hours => 'Utolsó 6 óra';

  @override
  String get appSettings_last24Hours => 'Az elmúlt 24 óra';

  @override
  String get appSettings_lastWeek => 'Elmúlt hét';

  @override
  String get appSettings_linkedImages => 'Download linked images on Wi-Fi';

  @override
  String get appSettings_linkedImagesSubtitle =>
      'A link to a picture (.jpg, .png, .gif, .webp, .bmp) in any chat shows the picture while the phone is on Wi-Fi. The picture\'s server sees your address. Chats with URL images turned on show them on mobile data too.';

  @override
  String get appSettings_rasterTileSource => 'Raszteres csempeforrás';

  @override
  String get appSettings_stadiaEndpoint => 'Stadia végpont';

  @override
  String get appSettings_stadiaApiKey => 'Stadia API-kulcs';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'A Stadia Maps használatához kötelező';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Konfigurálva: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Adja meg a Stadia Maps API-kulcsát. Az alkalmazás ezt használja raszteres csempekérésekhez.';

  @override
  String get appSettings_offlineMapCache => 'Offline térképgyorsítótár';

  @override
  String get appSettings_openLinksDirectly => 'Open web links without asking';

  @override
  String get appSettings_openLinksDirectlySubtitle =>
      'Tapping a link written out in full (http:// or https://) opens it straight away. Anything that could be disguised, like an address without http://, an unusual or look-alike name, or a hidden username, still asks first.';

  @override
  String get appSettings_unitsTitle => 'Egységek';

  @override
  String get appSettings_unitsMetric => 'Metrikus (m/km)';

  @override
  String get appSettings_unitsImperial => 'Angolszász (ft/mi)';

  @override
  String get appSettings_noAreaSelected => 'Nincs kiválasztott terület';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Kijelölt terület (nagyítás $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Hibakeresés';

  @override
  String get appSettings_appDebugLogging =>
      'Alkalmazások hibakeresési naplózása';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'A hibaelhárításhoz naplózza az alkalmazás hibakeresési üzeneteit';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Alkalmazások hibakeresési naplózása engedélyezve';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Az alkalmazáshibakeresési naplózás letiltva';

  @override
  String get contacts_title => 'Kapcsolatok';

  @override
  String get contacts_noContacts => 'Még nincsenek elérhetőségek';

  @override
  String get contacts_contactsWillAppear =>
      'A névjegyek akkor jelennek meg, amikor az eszközök hirdetnek';

  @override
  String get contacts_unread => 'Nem olvasott';

  @override
  String get contacts_searchContactsNoNumber => 'Névjegyek keresése...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Keresés a $number$str névjegyekben...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Keresés a $number$str Kedvencek között...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Keresés a $number$str felhasználók között...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Keresés a $number$str átjátszók között...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Keresés a $number$str szobaszervereken...';
  }

  @override
  String get contacts_noUnreadContacts => 'Nincsenek olvasatlan névjegyek';

  @override
  String get contacts_noContactsFound => 'Nem található névjegy vagy csoport';

  @override
  String get contacts_storageFull =>
      'A csomópont névjegytárhelye megtelt. Új csomópontokat nem lehet hozzáadni, amíg nem távolít el névjegyeket.';

  @override
  String get contacts_deleteContact => 'Névjegy törlése';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Eltávolítja a $contactName alkalmazást a névjegyek közül?';
  }

  @override
  String get contacts_removeFromContacts => 'Eltávolítás a névjegyek közül';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName átkerül a Felfedezett kapcsolatok közé. A csevegési előzmények törlődnek.';
  }

  @override
  String get contacts_keepChatHistory => 'A csevegés előzményeinek megőrzése';

  @override
  String get contacts_remove => 'Eltávolítás';

  @override
  String get contacts_removeAutoAddNote =>
      'A rádiód automatikusan hozzáadja ezt a névjegytípust, ezért a következő hirdetésekor visszakerül. Az eltávolítás megtartásához kapcsold ki az automatikus hozzáadást a Névjegyek beállításaiban.';

  @override
  String get contacts_removeFailed =>
      'A rádió nem erősítette meg az eltávolítást. A névjegy nem lett eltávolítva.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Közelben felfedezve ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Azok a csomópontok, amelyeket a rádió hall, de még nem adt hozzá, a Felfedezett kapcsolatok listáján szerepelnek';

  @override
  String get contacts_manageRepeater => 'Repeater kezelése';

  @override
  String get contacts_manageRoom => 'Szobaszerver kezelése';

  @override
  String get contacts_roomLogin => 'Szobaszerver bejelentkezés';

  @override
  String get contacts_openChat => 'Nyissa meg a Chat lehetőséget';

  @override
  String get contacts_editGroup => 'Csoport szerkesztése';

  @override
  String get contacts_deleteGroup => 'Csoport törlése';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Eltávolítja a következőt: \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Új csoport';

  @override
  String get contacts_moreOptions => 'További lehetőségek';

  @override
  String get contacts_searchOpen => 'Névjegyek keresése';

  @override
  String get contacts_searchClose => 'Keresés bezárása';

  @override
  String get contacts_groupName => 'Csoport neve';

  @override
  String get contacts_groupNameRequired => 'A csoportnév megadása kötelező';

  @override
  String get contacts_groupNameReserved => 'Ez a csoportnév fenntartva';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'A \"$name\" csoport már létezik';
  }

  @override
  String get contacts_filterContacts => 'Névjegyek szűrése...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Egyetlen névjegy sem felel meg a szűrőnek';

  @override
  String get contacts_noMembers => 'Nincsenek tagok';

  @override
  String get nav_nodes => 'Nodes';

  @override
  String contacts_searchNodes(int number, String str) {
    return 'Search $number$str Nodes...';
  }

  @override
  String get contacts_noNodesFound => 'No nodes found';

  @override
  String contacts_groupCurrentMembers(int count) {
    return 'Jelenlegi tagok ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Kapcsolatok hozzáadása';

  @override
  String contacts_groupRemoveMember(String name) {
    return '$name eltávolítása a csoportból';
  }

  @override
  String contacts_groupAddMember(String name) {
    return '$name hozzáadása a csoporthoz';
  }

  @override
  String get contacts_lastSeenNow => 'nemrég';

  @override
  String get contacts_lastSeenNever => 'még nem hallották';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min.';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 óra';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours óra';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 nap';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days nap';
  }

  @override
  String get contact_info => 'Elérhetőségi adatok';

  @override
  String get contact_settings => 'Kapcsolati beállítások';

  @override
  String get contact_telemetry => 'Telemetria';

  @override
  String get contact_lastSeen => 'Utoljára látott';

  @override
  String get contact_clearChat => 'Csevegés törlése';

  @override
  String get contact_teleBase => 'Telemetriai bázis';

  @override
  String get contact_teleBaseSubtitle =>
      'Az akkumulátor töltöttségi szintjének és az alapvető telemetria megosztásának engedélyezése';

  @override
  String get contact_teleLoc => 'Telemetriás hely';

  @override
  String get contact_teleLocSubtitle =>
      'Helyadatok megosztásának engedélyezése';

  @override
  String get contact_teleEnv => 'Telemetriai környezet';

  @override
  String get contact_teleEnvSubtitle =>
      'A környezetérzékelő adatainak megosztásának engedélyezése';

  @override
  String get channels_title => 'Csatornák';

  @override
  String get channels_noChannelsConfigured =>
      'Nincsenek konfigurálva csatornák';

  @override
  String get channels_addPublicChannel => 'Nyilvános csatorna hozzáadása';

  @override
  String get channels_searchChannels => 'Csatornák keresése...';

  @override
  String get channels_noChannelsFound => 'Nem található csatorna';

  @override
  String channels_channelIndex(int index) {
    return 'Csatorna $index';
  }

  @override
  String get channels_public => 'Nyilvános';

  @override
  String channels_via(String path) {
    return 'ezen keresztül: $path';
  }

  @override
  String get channels_private => 'Magán';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Csatlakozás meglévőhöz';

  @override
  String get channels_addSectionCreate => 'Új létrehozása';

  @override
  String get channels_dragToReorder => 'Húzza az átrendezéshez';

  @override
  String get channels_editChannel => 'Csatorna szerkesztése';

  @override
  String get channels_notificationSettings => 'Értesítési beállítások';

  @override
  String get channels_notifyAll => 'Összes üzenet';

  @override
  String get channels_notifyMentionsOnly => 'Csak említések';

  @override
  String get channels_notifyNone => 'Némít';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Értesítések: $mode';
  }

  @override
  String get channels_muteChannel => 'Csatorna némítása';

  @override
  String get channels_unmuteChannel => 'Csatorna némításának feloldása';

  @override
  String get channels_deleteChannel => 'Csatorna törlése';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Törli a következőt: \"$name\"? Ezt nem lehet visszavonni.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Nem sikerült törölni a \"$name\" csatornát';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'A \"$name\" csatorna törölve';
  }

  @override
  String get channels_addChannel => 'Csatorna hozzáadása lehetőségre';

  @override
  String get channels_channelIndexLabel => 'Csatorna indexe';

  @override
  String get channels_channelName => 'Csatorna neve';

  @override
  String get channels_usePublicChannel => 'Nyilvános csatorna használata';

  @override
  String get channels_standardPublicPsk => 'Normál nyilvános PSK';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Véletlenszerű PSK generálása';

  @override
  String get channels_enterChannelName => 'Kérjük, adja meg a csatorna nevét';

  @override
  String get channels_pskMustBe32Hex =>
      'A PSK-nak 32 hexadecimális karakterből kell állnia';

  @override
  String channels_channelAdded(String name) {
    return 'A \"$name\" csatorna hozzáadva';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Csatorna szerkesztése $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Cyr2Lat beállítás';

  @override
  String get channels_cyr2latSettingsSubheading => 'A helyettesítők listája';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Szerkessze a karaktercsere JSON-konfigurációját';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON cseretérkép';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Érvénytelen JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'A \"$name\" csatorna frissítve';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Cyr2Lat profil hozzáadása';

  @override
  String get settings_cyr2latProfileName => 'Profil neve';

  @override
  String get settings_cyr2latProfileNameEmpty => 'A profilnév nem lehet üres';

  @override
  String get settings_cyr2latProfileAdded => 'A profil sikeresen hozzáadva';

  @override
  String get settings_cyr2latProfileUpdated => 'A profil sikeresen frissítve';

  @override
  String get settings_cyr2latProfileEdit => 'Szerkessze a Cyr2Lat profilt';

  @override
  String get settings_cyr2latProfileDelete => 'Cyr2Lat profil törlése';

  @override
  String get settings_cyr2latProfileDeleted => 'A profil sikeresen törölve';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Biztos benne, hogy törölni kívánja a(z) \"$name\" profilt?';
  }

  @override
  String get channels_publicChannelAdded => 'Nyilvános csatorna hozzáadva';

  @override
  String get channels_noFreeSlots => 'Minden csatornahely foglalt';

  @override
  String get channels_sortBy => 'Rendezés';

  @override
  String get channels_sortManual => 'Kézikönyv';

  @override
  String get channels_sortAZ => 'A-Z';

  @override
  String get channels_sortLatestMessages => 'Legújabb üzenetek';

  @override
  String get channels_sortUnread => 'Nem olvasott';

  @override
  String get channels_createPrivateChannel =>
      'Hozzon létre egy privát csatornát';

  @override
  String get channels_createPrivateChannelDesc => 'Titkos kulccsal biztosítva.';

  @override
  String get channels_joinPrivateChannel => 'Csatlakozz egy privát csatornához';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Adjon meg kézzel egy titkos kulcsot.';

  @override
  String get channels_shareQr => 'Share as QR code';

  @override
  String channels_shareQrTitle(String name) {
    return 'Share $name';
  }

  @override
  String get channels_shareQrInstructions =>
      'Scan with NEXIS Mesh (Add channel > Join a Private Channel > Scan QR code) to join this channel.';

  @override
  String get channels_shareQrWarning =>
      'Anyone who scans this code can read and post in this channel. Only show it to people you trust.';

  @override
  String get channels_copyLink => 'Copy link';

  @override
  String get channels_linkCopied => 'Channel link copied';

  @override
  String get channels_scanChannelQr => 'Scan QR code';

  @override
  String get channels_scanChannelQrTitle => 'Scan Channel QR';

  @override
  String get channels_scanChannelQrInstructions =>
      'Point the camera at a channel QR code';

  @override
  String get channels_invalidChannelQr => 'Not a MeshCore channel QR code';

  @override
  String get channels_joinPublicChannel =>
      'Csatlakozzon a nyilvános csatornához';

  @override
  String get channels_joinPublicChannelDesc =>
      'Bárki csatlakozhat ehhez a csatornához.';

  @override
  String get channels_joinHashtagChannel =>
      'Csatlakozz egy Hashtag csatornához';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Bárki csatlakozhat a hashtag csatornákhoz.';

  @override
  String get channels_scanQrCode => 'QR-kód beolvasása';

  @override
  String get channels_scanQrCodeComingSoon => 'Hamarosan';

  @override
  String get channels_scanQrCodeDesc =>
      'Csatlakozz csatornához vagy közösséghez a QR-kódja alapján.';

  @override
  String get channels_scanQrInstructions =>
      'Irányítsd a kamerát egy csatorna vagy közösség QR-kódjára';

  @override
  String get channels_invalidQrCode =>
      'Nem MeshCore csatorna vagy közösség QR-kódja';

  @override
  String get channels_joinChannelTitle => 'Csatlakozás csatornához';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Hozzáadod a(z) \"$name\" csatornát a rádiódhoz?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return 'A(z) \"$name\" már a rádiódon van';
  }

  @override
  String get channels_enterHashtag => 'Írja be a hashtaget';

  @override
  String get channels_hashtagHint => 'például #csapat';

  @override
  String channels_regionSetTo(String region) {
    return 'Régió: $region';
  }

  @override
  String get channels_regionNotSet => 'Tájékoztetés: nem';

  @override
  String get channels_regionSelect_Title => 'Válassz egy regionot';

  @override
  String get channels_clearRegion => 'Kéres kör';

  @override
  String get channels_regionDefaultSuffix => '(alapértelmezett)';

  @override
  String get channels_regionRadioDefaultSuffix => '(rádió alapértelmezése)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Ez a rádió a táj nélküli flood üzeneteket az alapértelmezett tájában küldi: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'A csatorna flood üzeneteit csak a kiválasztott táj átjátszói továbbítják.';

  @override
  String get channels_regionEmpty => 'Még nincsenek tájak.';

  @override
  String get channels_manageRegions => 'Tájak kezelése';

  @override
  String get chat_noMessages => 'Még nincsenek üzenetek';

  @override
  String get chatSearch_tooltip => 'Üzenetek keresése';

  @override
  String get chat_addEmoji => 'Add emoji';

  @override
  String get chatSearch_hint => 'Üzenetek keresése';

  @override
  String get chatSearch_close => 'Keresés bezárása';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count találat',
      one: '1 találat',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Nincs egyező üzenet';

  @override
  String get chatSearch_noResultsHint =>
      'Próbálj másik szót, vagy ellenőrizd a helyesírást';

  @override
  String get chatSearch_jumpFailed =>
      'Ez az üzenet nem található a csevegésben';

  @override
  String get chat_sendMessage => 'Üzenet küldése';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Üzenet küldése a következő címre: $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'A kezdéshez küldjön üzenetet';

  @override
  String get chat_sendPhoto => 'Send a photo';

  @override
  String get chat_sendVideo => 'Send a video';

  @override
  String get chat_originalMessageNotFound => 'Az eredeti üzenet nem található';

  @override
  String chat_replyingTo(String name) {
    return 'Válasz erre: $name';
  }

  @override
  String get chat_resend => 'Újraküldés';

  @override
  String chat_replyTo(String name) {
    return 'Válasz erre: $name';
  }

  @override
  String get chat_location => 'hely';

  @override
  String get chat_typeMessage => 'Írjon be egy üzenetet...';

  @override
  String get chat_futureTimestampWarning =>
      'Az üzenet időpontja a jövőben van, ezért a feladó órája hibás lehet. Az érkezés sorrendjében látható.';

  @override
  String chat_hashtagJoinTitle(String name) {
    return 'Add $name?';
  }

  @override
  String get chat_hashtagJoinBody =>
      'This adds the hashtag channel to your radio. Anyone who knows its name can read and post in it.';

  @override
  String get chat_hashtagJoin => 'Add channel';

  @override
  String chat_hashtagJoined(String name) {
    return 'Added $name';
  }

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Az üzenet túl hosszú (max. $maxBytes bájt).';
  }

  @override
  String get chat_messageCopied => 'Üzenet másolva';

  @override
  String get chat_messageDeleted => 'Üzenet törölve';

  @override
  String get chat_bookmark => 'Könyvjelző';

  @override
  String get chat_removeBookmark => 'Könyvjelző eltávolítása';

  @override
  String get chat_showBookmarks => 'Könyvjelzők megjelenítése';

  @override
  String get bookmarks_title => 'Könyvjelzők';

  @override
  String get bookmarks_empty => 'Nincs könyvjelzős üzenet';

  @override
  String get bookmarks_channel => 'Csatorna';

  @override
  String get bookmarks_contact => 'Kapcsolat';

  @override
  String get bookmarks_remove => 'Könyvjelző eltávolítása';

  @override
  String get chat_selectMessages => 'Üzenetek kijelölése';

  @override
  String chat_selectedCount(int count) {
    return '$count kijelölve';
  }

  @override
  String get chat_selectAll => 'Összes kijelölése';

  @override
  String get chat_clearSelection => 'Kijelölés törlése';

  @override
  String get chat_deleteSelectedTitle => 'Törli az üzeneteket?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Törli a(z) $count üzenetet erről az eszközről?',
      one: 'Törli az 1 üzenetet erről az eszközről?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üzenet törölve',
      one: '1 üzenet törölve',
    );
    return '$_temp0';
  }

  @override
  String get chat_newBadge => 'NEW';

  @override
  String messageFilter_markedSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üzenet spamként megjelölve',
      one: '1 üzenet spamként megjelölve',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üzenet nem spamként megjelölve',
      one: '1 üzenet nem spamként megjelölve',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Üzenet újrapróbálkozása';

  @override
  String chat_retryCount(int current, int max) {
    return 'Próbálja újra $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Küldési művelet kiválasztása';

  @override
  String get chat_sendGif => 'GIF küldése';

  @override
  String get chat_shareMyLocation => 'Saját helyem megosztása';

  @override
  String get chat_showComposerButtons => 'Show photo and voice buttons';

  @override
  String get chat_noRadioLocation => 'A rádiónak nincs beállított helye';

  @override
  String get chat_removeGif => 'GIF eltávolítása';

  @override
  String get chat_cancelReply => 'Válasz visszavonása';

  @override
  String get chat_hintSendAMessage => 'Send a message...';

  @override
  String get chat_hintMessage => 'Message';

  @override
  String get chat_hintTextMessage => 'Text message';

  @override
  String chat_hintMessageTo(String name) {
    return 'Message $name';
  }

  @override
  String get chat_channelMessages => 'Channel Messages';

  @override
  String get chat_sendButton => 'Send';

  @override
  String get chat_sendImageLora => 'Kép küldése MeshCore-on keresztül';

  @override
  String get chat_sendImageIpfs => 'Kép vagy fájl küldése IPFS-en';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Az IPFS-feltöltés sikertelen: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Először állíts be egy IPFS-feltöltési szolgáltatót az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'A kiválasztott fájl üres.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Az IPFS-feltöltési végpontnak teljes http:// vagy https:// címnek kell lennie. Ellenőrizd az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'A Pinatához API-kulcs vagy JWT szükséges. Add meg az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'A Filebase-hez API-token szükséges. Add meg az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'A Kubo feltöltési végpontnak /api/v0/add-ra kell végződnie. Ellenőrizd az Alkalmazásbeállításokban.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Nincs elég hely a képhivatkozásnak. Rövidítsd az üzenetet, majd próbáld újra.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'A képhivatkozás hozzáadva, de az üzenet túl hosszú lett. Küldés előtt rövidítsd.';

  @override
  String get chat_imagePickFailed => 'Nem tudtam ezt a fenti fényre kapni';

  @override
  String get chat_receivedGif => 'GIF-ot kapott';

  @override
  String get chat_reply => 'Válasz';

  @override
  String get chat_replyPhoto => 'Photo';

  @override
  String get chat_replyPlay => 'Play';

  @override
  String get chat_replyStop => 'Stop';

  @override
  String chat_replyVideo(int seconds) {
    return 'Video (${seconds}s)';
  }

  @override
  String chat_replyVoice(int seconds) {
    return 'Voice message (${seconds}s)';
  }

  @override
  String get chat_addReaction => 'Reakció hozzáadása';

  @override
  String get chat_me => 'Nekem';

  @override
  String get reaction_report => 'Emoji reakciók';

  @override
  String get emojiCategorySmileys => 'Hangulatjelek';

  @override
  String get emojiGroup_people => 'People';

  @override
  String get emojiGroup_animals => 'Animals & nature';

  @override
  String get emojiGroup_food => 'Food & drink';

  @override
  String get emojiGroup_travel => 'Travel & places';

  @override
  String get emojiGroup_activities => 'Activities';

  @override
  String get emojiGroup_symbols => 'Symbols';

  @override
  String get emojiGroup_flags => 'Flags';

  @override
  String get emojiSearch_hint => 'Search emoji';

  @override
  String get emojiSearch_none => 'No emoji match';

  @override
  String get emojiCategoryGestures => 'Gesztusok';

  @override
  String get emojiCategoryHearts => 'Szívek';

  @override
  String get emojiCategoryObjects => 'Objektumok';

  @override
  String get gifPicker_title => 'Válassz egy GIF-et';

  @override
  String get gifPicker_searchHint => 'GIF-ek keresése...';

  @override
  String get gifPicker_poweredBy => 'Üzemeltető: GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nem található GIF';

  @override
  String get gifPicker_failedLoad => 'Nem sikerült betölteni a GIF-eket';

  @override
  String get gifPicker_failedSearch => 'Nem sikerült a GIF-ek keresése';

  @override
  String get gifPicker_noInternet => 'Nincs internet kapcsolat';

  @override
  String get debugLog_appTitle => 'Alkalmazás hibakeresési naplója';

  @override
  String get debugLog_bleTitle => 'BLE hibakeresési napló';

  @override
  String get debugLog_copyLog => 'Napló másolása';

  @override
  String get debugLog_clearLog => 'Napló törlése';

  @override
  String get debugLog_copied => 'Hibakeresési napló másolva';

  @override
  String get debugLog_bleCopied => 'BLE napló másolva';

  @override
  String get debugLog_noEntries => 'Még nincsenek hibakeresési naplók';

  @override
  String get debugLog_enableInSettings =>
      'Engedélyezze az alkalmazás hibakeresési bejelentkezési beállításait';

  @override
  String get debugLog_frames => 'Keretek';

  @override
  String get debugLog_rawLogRx => 'Nyers Log-RX';

  @override
  String get debugLog_noBleActivity => 'Még nincs BLE tevékenység';

  @override
  String debugFrame_length(int count) {
    return 'Keret hossza: $count bájt';
  }

  @override
  String debugFrame_command(String value) {
    return 'Parancs: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Szöveges üzenet keret:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Cél PubKey: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Időbélyeg: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Zászlók: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Szöveg típusa: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Egyszerű';

  @override
  String debugFrame_text(String text) {
    return '- Szöveg: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Hex dump:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ugrások',
      one: 'ugrás',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Távolítsa el az útvonalat';

  @override
  String get chat_repeaterPathMainMesh => 'Main mesh';

  @override
  String get chat_repeaterPathMediaMesh => 'MediaMesh';

  @override
  String get chat_repeaterPathRadioUnknown => 'Radio not reported';

  @override
  String get chat_noPathHistoryYet =>
      'Még nincs úttörténet.\nÜzenet küldése utak felfedezéséhez.';

  @override
  String get chat_pathCleared =>
      'Út megtisztítva. A következő üzenet újra felfedezi az útvonalat.';

  @override
  String get chat_fullPath => 'Teljes útvonal';

  @override
  String get routing_title => 'Útválasztás';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Kézi';

  @override
  String get routing_modeDirect => 'Közvetlen';

  @override
  String get routing_modeAutoHint =>
      'Automatikusan kiválasztja a legismertebb utat, és flood módot használ, ha nem ismert.';

  @override
  String get routing_modeFloodHint =>
      'Minden átjátszón keresztül sugároz. A legmegbízhatóbb, de több műsoridőt használ.';

  @override
  String get routing_modeManualHint =>
      'Mindig pontosan az Ön által megadott útvonalon küld.';

  @override
  String get routing_modeDirectHint =>
      'Mindig közvetlenül ennek a névjegynek küld, átjátszó ugrások nélkül. Akkor használja, ha rádiótávolságon belül van.';

  @override
  String get routing_currentRoute => 'Jelenlegi útvonal';

  @override
  String get routing_directNoHops => 'Közvetlen – nincs átjátszó ugrás';

  @override
  String get routing_noPathYet =>
      'Még nincs út. A következő üzenet flood módban megy.';

  @override
  String get routing_floodBroadcast => 'Minden átjátszón keresztül sugározd';

  @override
  String get routing_editPath => 'Útvonal szerkesztése';

  @override
  String get routing_forgetPath => 'Felejtsd el az utat';

  @override
  String get routing_knownPaths => 'Ismert utak';

  @override
  String get routing_knownPathsHint =>
      'Koppintson egy elérési útra a váltáshoz.';

  @override
  String get routing_inUse => 'Használatban';

  @override
  String get routing_qualityStrong => 'Erős első ugrás';

  @override
  String get routing_qualityGood => 'Jó első ugrás';

  @override
  String get routing_qualityFair => 'Tisztességes első ugrás';

  @override
  String get routing_qualityWorked => 'Szállított';

  @override
  String get routing_qualityFlood => 'Flood útján hallott';

  @override
  String get routing_qualityUntested => 'Nem tesztelt';

  @override
  String routing_lastWorked(String when) {
    return 'dolgozott $when';
  }

  @override
  String get routing_neverWorked => 'soha nem erősítették meg';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes kézbesítve, $failures sikertelen';
  }

  @override
  String get routing_floodDelivery => 'Flood szállítás';

  @override
  String get pathEditor_title => 'Építsd meg az útvonalat';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count 64 ugrásból';
  }

  @override
  String get pathEditor_noHops =>
      'Még nincs ugrás. Koppintson az alábbi átjátszókra, ha sorrendben szeretné felvenni őket, vagy mentse ugrás nélkül a közvetlen küldéshez.';

  @override
  String get pathEditor_addHops => 'Sorrendben adjuk hozzá az ugrásokat';

  @override
  String get pathEditor_searchRepeaters => 'Ismétlő keresése';

  @override
  String get pathEditor_advancedHex => 'Haladó: nyers hexadecimális útvonal';

  @override
  String get pathEditor_hexLabel => 'Hexadecimális előtagok';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count hexadecimális karakter ugrásonként, vesszővel elválasztva';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Érvénytelen: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maximum 64 ugrás';

  @override
  String get pathEditor_usePath => 'Használja ezt az utat';

  @override
  String get pathEditor_removeHop => 'Távolítsa el az ugrást';

  @override
  String get pathEditor_unknownHop => 'Ismeretlen átjátszó';

  @override
  String get chat_pathSavedLocally =>
      'Helyben mentve. Csatlakozás a szinkronizáláshoz.';

  @override
  String get chat_pathDeviceConfirmed => 'Az eszköz megerősítve.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Az eszköz még nincs megerősítve.';

  @override
  String get chat_type => 'Írja be';

  @override
  String get chat_path => 'Útvonal';

  @override
  String get chat_viewPathOnMap => 'Útvonal megtekintése a térképen';

  @override
  String get chat_publicKey => 'Nyilvános kulcs';

  @override
  String get chat_floodForced => 'Flood (kényszerített)';

  @override
  String get chat_directForced => 'Közvetlen (kényszerített)';

  @override
  String get chat_edit => 'Edit';

  @override
  String get chat_editTitle => 'Edit message';

  @override
  String get chat_editHint =>
      'Only the change is sent. Apps without editing show it as a correction.';

  @override
  String get chat_editTooLong => 'This change is too long to send as an edit.';

  @override
  String get chat_editFailed => 'Couldn\'t send the edit.';

  @override
  String get chat_edited => '(edited)';

  @override
  String chat_hopsForced(int count) {
    return '$count ugrás (kényszerített)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatikus)';

  @override
  String get chat_direct => 'Közvetlen';

  @override
  String get chat_poiShared => 'POI megosztva';

  @override
  String get contactShare_headerOutgoing => 'Megosztottál egy névjegyet';

  @override
  String get contactShare_headerIncoming => 'Megosztott egy névjegyet';

  @override
  String get contactShare_add => 'Névjegy hozzáadása';

  @override
  String get contactShare_adding => 'Névjegy hozzáadása...';

  @override
  String get contactShare_saved => 'Mentve';

  @override
  String get contactShare_addAgain => 'Hozzáadás újra';

  @override
  String get contactShare_isYou => 'Ez te vagy';

  @override
  String get contactShare_shareAction => 'Névjegy megosztása';

  @override
  String get contactShare_pickerTitle => 'Névjegy megosztása';

  @override
  String get contactShare_myContact => 'Saját névjegyem';

  @override
  String get contactShare_searchHint => 'Névjegyek keresése';

  @override
  String get contactShare_noContacts => 'Nem található névjegy';

  @override
  String contactShare_preview(String name) {
    return 'Megosztott névjegy: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Megosztott egy névjegyet: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Olvasatlan: $count';
  }

  @override
  String get chat_markAsUnread => 'Megjelölés olvasatlanként';

  @override
  String get chat_newMessages => 'Új üzenetek';

  @override
  String get chat_today => 'Ma';

  @override
  String get chat_yesterday => 'Tegnap';

  @override
  String get chat_openLink => 'Link megnyitása?';

  @override
  String get chat_openLinkConfirmation =>
      'Meg akarja nyitni ezt a hivatkozást a böngészőjében?';

  @override
  String get chat_open => 'Nyitott';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Nem sikerült megnyitni a linket: $url';
  }

  @override
  String chat_dayChanged(String date) {
    return 'Day changed to $date';
  }

  @override
  String get chat_invalidLink => 'Érvénytelen linkformátum';

  @override
  String get map_title => 'Térkép';

  @override
  String get map_searchHint =>
      'Keresés a csomópont nevében vagy azonosítójában';

  @override
  String get map_activity => 'Tevékenység';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Legutóbbi';

  @override
  String get map_stale => 'Állott';

  @override
  String get map_visible => 'Látható';

  @override
  String get map_hidden => 'Rejtett';

  @override
  String get map_centerOnNode => 'Középre a csomóponton';

  @override
  String get map_centerOnMe => 'Középre a saját helyemre';

  @override
  String get map_details => 'Részletek';

  @override
  String get map_noGps => 'Nincs GPS';

  @override
  String get map_noResults => 'Nincsenek megfelelő csomópontok';

  @override
  String get map_lineOfSight => 'Látóvonal';

  @override
  String get map_losScreenTitle => 'Látóvonal';

  @override
  String get map_noNodesWithLocation =>
      'Nincsenek helyadatokkal rendelkező csomópontok';

  @override
  String get map_noNodesLocationHint =>
      'Nincsenek friss helyzetű csomópontok. Bővítse az időszűrőt, vagy állítsa be a saját helyét a Beállításokban.';

  @override
  String get map_nodesNeedGps =>
      'A csomópontoknak meg kell osztaniuk GPS-koordinátáikat\nhogy megjelenjen a térképen';

  @override
  String map_nodesCount(int count) {
    return 'Csomópontok: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pins: $count';
  }

  @override
  String get map_chat => 'Csevegés';

  @override
  String get map_repeater => 'Ismétlő';

  @override
  String get map_room => 'Szoba';

  @override
  String get map_sensor => 'Érzékelő';

  @override
  String get map_pinDm => 'Pin (DM)';

  @override
  String get map_pinPrivate => 'Pin (privát)';

  @override
  String get map_pinPublic => 'Pin (nyilvános)';

  @override
  String get map_lastSeen => 'Utoljára látott';

  @override
  String get map_from => 'Tól';

  @override
  String get map_source => 'Forrás';

  @override
  String get map_flags => 'Zászlók';

  @override
  String get map_type => 'Írja be';

  @override
  String get map_path => 'Útvonal';

  @override
  String get map_location => 'hely';

  @override
  String get map_estLocation => 'Becsült hely';

  @override
  String get map_publicKey => 'Nyilvános kulcs';

  @override
  String get map_publicKeyPrefixHint => 'pl. ab12';

  @override
  String get map_shareMarkerHere => 'Oszd meg a jelölőt itt';

  @override
  String get map_setAsMyLocation => 'Beállítás helyemként';

  @override
  String get map_pinLabel => 'Kitűzött címke';

  @override
  String get map_label => 'Címke';

  @override
  String get map_labelUpdateHint =>
      'Ha ugyanazt a címkét használja, mint korábban, a jelölő frissül a MeshCore Open-t használó címzetteknél.';

  @override
  String get map_pointOfInterest => 'Érdekes pont';

  @override
  String get map_sendToContact => 'Elküldés a kapcsolattartónak';

  @override
  String get map_sendToChannel => 'Küldés a csatornára';

  @override
  String get map_noChannelsAvailable => 'Nincs elérhető csatorna';

  @override
  String get map_publicLocationShare => 'Nyilvános helymegosztás';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Arra készül, hogy megosszon egy helyet itt: $channelLabel. Ez a csatorna nyilvános, és a PSK birtokában bárki láthatja.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Csatlakozzon egy eszközhöz a jelölők megosztásához';

  @override
  String get map_filterNodes => 'Csomópontok szűrése';

  @override
  String get map_nodeTypes => 'Csomópont típusok';

  @override
  String get map_chatNodes => 'Chat csomópontok';

  @override
  String get map_repeaters => 'Ismétlők';

  @override
  String get map_otherNodes => 'Egyéb csomópontok';

  @override
  String get map_showOnlineLinks =>
      'Online térkép kapcsolatainak megjelenítése';

  @override
  String get map_rooms => 'Rooms';

  @override
  String get map_sensors => 'Sensors';

  @override
  String get map_showOverlaps => 'Repeater Key átfedések';

  @override
  String get map_keyPrefix => 'Kulcselőtag';

  @override
  String get map_filterByKeyPrefix => 'Szűrés kulcs előtagja szerint';

  @override
  String get map_publicKeyPrefix => 'Nyilvános kulcs előtagja';

  @override
  String get map_markers => 'Jelölők';

  @override
  String get map_showSharedMarkers => 'Megosztott jelölők megjelenítése';

  @override
  String get map_showGuessedLocations =>
      'Talált csomópont-helyek megjelenítése';

  @override
  String get map_clusterNodes => 'Közeli csomópontok csoportosítása';

  @override
  String get map_groupChip => 'Csoportok';

  @override
  String get map_clusterNodesSubtitle =>
      'Kicsinyített nézetben a közeli csomópontok egyetlen számozott körként jelennek meg';

  @override
  String get map_showDiscoveryContacts => 'Felfedezési névjegyek megjelenítése';

  @override
  String get map_guessedLocation => 'Talált hely';

  @override
  String get map_lastSeenTime => 'Utoljára látott időpont';

  @override
  String get map_sharedPin => 'Megosztott gombostű';

  @override
  String get map_sharedAt => 'Megosztva';

  @override
  String get map_joinRoom => 'Csatlakozz a szobához';

  @override
  String get map_manageRepeater => 'Repeater kezelése';

  @override
  String get map_manageServer => 'Kiszolgáló kezelése';

  @override
  String get map_tapToAdd =>
      'Érintse meg a csomópontokat, hogy hozzáadja őket az útvonalhoz.';

  @override
  String get map_runTrace => 'Futtatási útvonal nyomkövetése';

  @override
  String get map_runTraceWithReturnPath => 'Térj vissza ugyanazon az úton.';

  @override
  String get map_removeLast => 'Utolsó eltávolítása';

  @override
  String get map_pathTraceCancelled => 'Útvonal nyomkövetés törölve.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Koppints további csomópontokra ugrások hozzáadásához, válaszd ki a nyomkövetés visszatérését, majd koppints az Útvonal-nyomkövetés indítása gombra.';

  @override
  String get map_pathTraceModeRoundTrip => 'Oda-vissza';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'A nyomkövetés ezeken az ugrásokon át megy ki, és ugyanazon az úton jön vissza.';

  @override
  String get map_pathTraceModeAsEntered => 'Megadott sorrendben';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'A nyomkövetés pontosan ezeket az ugrásokat követi. A hozzád visszavezető ugrásokat magadnak kell hozzáadnod.';

  @override
  String get map_pathTraceViewLast => 'Utolsó eredmény megtekintése';

  @override
  String get manualTrace_menuItem => 'Útvonal-nyomkövetés hashek alapján';

  @override
  String get manualTrace_inputLabel => 'Átjátszó hashek';

  @override
  String manualTrace_helper(String example) {
    return 'Példa: $example. Vesszővel vagy szóközzel válaszd el.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Ugrások ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Ismeretlen csomópont';

  @override
  String get manualTrace_enterHashes => 'Add meg a hasheket';

  @override
  String get manualTrace_run => 'Útvonal-nyomkövetés indítása';

  @override
  String get manualTrace_notConnected =>
      'Csatlakozz egy rádióhoz a nyomkövetés indításához';

  @override
  String get manualTrace_errorInvalidHex =>
      'Csak hexadecimális karakterek (0-9, A-F) engedélyezettek';

  @override
  String get manualTrace_errorOddLength =>
      'Minden hashnek páros számú hexadecimális karakterből kell állnia, az ugrásmérettel egyezően';

  @override
  String get manualTrace_errorMixedWidths =>
      'Minden hashnek azonos hosszúságúnak kell lennie';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'A hasheknek 1, 2 vagy 3 bájtosnak kell lenniük (2, 4 vagy 6 hexadecimális karakter)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Az útvonal túl hosszú (legfeljebb $max bájt)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Túl sok ugrás egyetlen nyomkövetési kéréshez. Távolíts el néhány ugrást, vagy válaszd a „Megadott sorrendben” lehetőséget.';

  @override
  String get mapCache_title => 'Offline térképgyorsítótár';

  @override
  String get mapCache_selectAreaFirst =>
      'Válassza ki a gyorsítótárba helyezendő területet';

  @override
  String get mapCache_noTilesToDownload =>
      'Ehhez a területhez nem lehet letölteni csempét';

  @override
  String get mapCache_downloadTilesTitle => 'Csempe letöltése';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Letölti a $count csempét offline használatra?';
  }

  @override
  String get mapCache_downloadAction => 'Letöltés';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Gyorsítótárazott $count csempe';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Gyorsítótárazott $downloaded csempe ($failed sikertelen)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Offline gyorsítótár törlése';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Eltávolítja az összes gyorsítótárazott térképcsempét?';

  @override
  String get mapCache_offlineCacheCleared => 'Offline gyorsítótár törölve';

  @override
  String get mapCache_noAreaSelected => 'Nincs kiválasztott terület';

  @override
  String get mapCache_cacheArea => 'Gyorsítótár terület';

  @override
  String get mapCache_useCurrentView => 'Az aktuális nézet használata';

  @override
  String get mapCache_zoomRange => 'Zoom tartomány';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Becsült csempék: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Letöltve $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Letöltés csempe';

  @override
  String get mapCache_clearCacheButton => 'Törölje a gyorsítótárat';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Sikertelen letöltések: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Cached tiles';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Cached tile summary';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Offline bulk downloads are disabled for $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Offline bulk downloads are disabled for $source in this app configuration.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Source: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Cached tiles for source: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Cached in selected area/zoom: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Approx cache size: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'É $north, D $south, K $east, Ny $west';
  }

  @override
  String get time_justNow => 'Éppen most';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes perce';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hoursórája';
  }

  @override
  String time_daysAgo(int days) {
    return '${days}napja';
  }

  @override
  String get time_hour => 'óra';

  @override
  String get time_hours => 'óra';

  @override
  String get time_day => 'nap';

  @override
  String get time_days => 'napokon';

  @override
  String get time_week => 'hét';

  @override
  String get time_weeks => 'hét';

  @override
  String get time_month => 'hónap';

  @override
  String get time_months => 'hónap';

  @override
  String get time_minutes => 'jegyzőkönyv';

  @override
  String get time_allTime => 'Minden idők';

  @override
  String get dialog_disconnect => 'Leválasztás';

  @override
  String get dialog_disconnectConfirm =>
      'Biztosan le akarja kapcsolni ezt az eszközt?';

  @override
  String get login_repeaterLogin => 'Ismétlő bejelentkezés';

  @override
  String get login_roomLogin => 'Szobaszerver bejelentkezés';

  @override
  String get login_password => 'Jelszó';

  @override
  String get login_enterPassword => 'Adja meg a jelszót';

  @override
  String get login_showPassword => 'Jelszó megjelenítése';

  @override
  String get login_hidePassword => 'Jelszó elrejtése';

  @override
  String get login_savePassword => 'Jelszó mentése';

  @override
  String get login_savePasswordSubtitle =>
      'A jelszó biztonságosan lesz tárolva ezen az eszközön';

  @override
  String get login_repeaterDescription =>
      'Az adminisztrátori jelszó feloldja a beállításokat és a CLI-t. A vendégjelszó (vagy üresen hagyva) csak az állapotot mutatja.';

  @override
  String get login_roomDescription =>
      'Adja meg a szoba jelszavát a vendég vagy adminisztrátori hozzáféréshez.';

  @override
  String get login_advanced => 'Fejlett';

  @override
  String get login_routing => 'Útválasztás';

  @override
  String get login_routingMode => 'Útválasztási mód';

  @override
  String get login_autoUseSavedPath =>
      'Automatikus (mentett útvonal használata)';

  @override
  String get login_forceFloodMode => 'Flood mód kényszerítése';

  @override
  String get login_managePaths => 'Útvonalak kezelése';

  @override
  String get login_login => 'Bejelentkezés';

  @override
  String login_attempt(int current, int max) {
    return 'Kísérlet $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Sikertelen bejelentkezés: $error';
  }

  @override
  String get login_failedMessage =>
      'Sikertelen bejelentkezés. Vagy hibás a jelszó, vagy az átjátszó nem érhető el.';

  @override
  String get common_reload => 'Újratöltés';

  @override
  String get common_clear => 'Világos';

  @override
  String get common_clearSearch => 'Keresés törlése';

  @override
  String get path_currentPathLabel => 'Jelenlegi útvonal';

  @override
  String get path_noRepeatersFound =>
      'Nem található átjátszó vagy szobaszerver.';

  @override
  String get publicMedia_title => 'Photos and voice on Public';

  @override
  String get publicMedia_subtitle =>
      'Photos, voice messages and push-to-talk on Public and #public. Everyone on the mesh shares these channels, so this is off by default.';

  @override
  String get publicMedia_warning => 'Only switch this on in an emergency.';

  @override
  String get publicMedia_offTitle => 'Photos and voice are off here';

  @override
  String get publicMedia_offBody =>
      'Everyone on the mesh shares Public and #public, so photos, voice messages and push-to-talk are off on them. Please use another channel.';

  @override
  String get publicMedia_offTooltip => 'Photos and voice are off on Public';

  @override
  String get publicMedia_turnedOn =>
      'Photos and voice are on for Public and #public. Switch them off when the emergency is over.';

  @override
  String get publicMedia_turnedOff =>
      'Photos and voice are off on Public and #public';

  @override
  String get repeater_management => 'Átjátszó kezelése';

  @override
  String get room_management => 'Szobaszerver-kezelés';

  @override
  String get repeater_guest => 'Átjátszó információ';

  @override
  String get room_guest => 'Szobaszerver információ';

  @override
  String get repeater_managementTools => 'Kezelőeszközök';

  @override
  String get repeater_guestTools => 'Vendégeszközök';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'VENDÉG';

  @override
  String get repeater_status => 'Állapot';

  @override
  String get repeater_statusSubtitle =>
      'Tekintse meg az átjátszó állapotát, a statisztikákat és a szomszédokat';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Tekintse meg az érzékelők telemetriáját és a rendszerstatisztikát';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Parancsok küldése az átjátszónak';

  @override
  String get repeater_neighbors => 'Szomszédok';

  @override
  String get repeater_neighborsSubtitle =>
      'Tekintse meg a nulla ugrású szomszédokat.';

  @override
  String get repeater_settings => 'Beállítások';

  @override
  String get repeater_settingsSubtitle => 'Állítsa be az átjátszó paramétereit';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Óra szinkronizálás bejelentkezés után';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Az Alapértelmezett az alkalmazás Átjátszók és szobák beállítását követi. A Be és a Ki csak erre az átjátszóra vonatkozik.';

  @override
  String get repeater_clockSyncDefault => 'Alapért.';

  @override
  String get repeater_clockSyncOn => 'Be';

  @override
  String get repeater_clockSyncOff => 'Ki';

  @override
  String get repeater_statusTitle => 'Átjátszó állapota';

  @override
  String get repeater_routingMode => 'Útválasztási mód';

  @override
  String get repeater_refresh => 'Frissítés';

  @override
  String get repeater_statusRequestTimeout =>
      'Az állapotkérés túllépte az időkorlátot.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Hiba az állapot betöltésekor: $error';
  }

  @override
  String get repeater_systemInformation => 'Rendszerinformációk';

  @override
  String get repeater_battery => 'Akkumulátor';

  @override
  String get repeater_clockAtLogin => 'Óra (bejelentkezéskor)';

  @override
  String get repeater_uptime => 'Üzemidő';

  @override
  String get repeater_queueLength => 'Sor hossza';

  @override
  String get repeater_debugFlags => 'Hibakeresési jelzők';

  @override
  String get repeater_radioStatistics => 'Rádióstatisztika';

  @override
  String get repeater_lastRssi => 'Utolsó RSSI';

  @override
  String get repeater_lastSnr => 'Utolsó SNR';

  @override
  String get repeater_noiseFloor => 'Zajpadló';

  @override
  String get repeater_txAirtime => 'TX adásidő';

  @override
  String get repeater_rxAirtime => 'RX adásidő';

  @override
  String get repeater_chanUtil => 'Csatornahasználat';

  @override
  String get repeater_packetStatistics => 'Csomagstatisztika';

  @override
  String get repeater_sent => 'Küldött';

  @override
  String get repeater_received => 'Fogadva';

  @override
  String get repeater_duplicates => 'Ismétlődések';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days nap $hoursó ${minutes}p ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hoursó ${minutes}p ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Összesen: $total, Flood: $flood, Közvetlen: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Összesen: $total, Flood: $flood, Közvetlen: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Közvetlen: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Összesen: $total';
  }

  @override
  String get repeater_settingsTitle => 'Átjátszó beállításai';

  @override
  String get repeater_basicSettings => 'Alapbeállítások';

  @override
  String get repeater_repeaterName => 'Átjátszó neve';

  @override
  String get repeater_repeaterNameHelper => 'Az átjátszó megjelenítési neve';

  @override
  String get repeater_adminPassword => 'Admin jelszó';

  @override
  String get repeater_adminPasswordHelper => 'Teljes hozzáférési jelszó';

  @override
  String get repeater_guestPassword => 'Vendégjelszó';

  @override
  String get repeater_guestPasswordHelper =>
      'Csak olvasható hozzáférési jelszó';

  @override
  String get repeater_radioSettings => 'Rádióbeállítások';

  @override
  String get repeater_frequencyMhz => 'Frekvencia (MHz)';

  @override
  String get repeater_frequencyHelper => '300-2500 MHz';

  @override
  String get repeater_txPower => 'TX teljesítmény';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Sávszélesség';

  @override
  String get repeater_spreadingFactor => 'Szórási tényező';

  @override
  String get repeater_codingRate => 'Kódolási arány';

  @override
  String get repeater_locationSettings => 'Helybeállítások';

  @override
  String get repeater_latitude => 'Földrajzi szélesség';

  @override
  String get repeater_latitudeHelper => 'Tizedfokok (pl. 37,7749)';

  @override
  String get repeater_longitude => 'Földrajzi hosszúság';

  @override
  String get repeater_longitudeHelper => 'Tizedfokok (pl. -122,4194)';

  @override
  String get repeater_features => 'Jellemzők';

  @override
  String get repeater_packetForwarding => 'Csomagtovábbítás';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Az átjátszó engedélyezése a csomagok továbbításához';

  @override
  String get repeater_guestAccess => 'Vendég hozzáférés';

  @override
  String get repeater_guestAccessSubtitle =>
      'Csak olvasási hozzáférés engedélyezése a vendégek számára';

  @override
  String get repeater_privacyMode => 'Adatvédelmi mód';

  @override
  String get repeater_privacyModeSubtitle =>
      'Név/hely elrejtése a hirdetésekben';

  @override
  String get repeater_advertisementSettings => 'Hirdetésbeállítások';

  @override
  String get repeater_localAdvertInterval => 'Helyi hirdetési intervallum';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String get repeater_floodAdvertInterval => 'Flood hirdetési intervallum';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours óra';
  }

  @override
  String get repeater_encryptedAdvertInterval => 'Titkosított hirdetési időköz';

  @override
  String get repeater_dangerZone => 'Veszélyzóna';

  @override
  String get repeater_rebootRepeater => 'Átjátszó újraindítása';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Indítsa újra az átjátszó eszközt';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Biztosan újraindítja ezt az átjátszót?';

  @override
  String get repeater_regenerateIdentityKey => 'Identitáskulcs újragenerálása';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Új nyilvános/privát kulcspár létrehozása';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Ez új identitást generál az átjátszó számára. Folytatja?';

  @override
  String get repeater_eraseFileSystem => 'Fájlrendszer törlése';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Formázza meg az átjátszó fájlrendszert';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'FIGYELMEZTETÉS: Ezzel törli az átjátszón lévő összes adatot. Ezt nem lehet visszavonni!';

  @override
  String get repeater_eraseSerialOnly =>
      'A törlés csak soros konzolon érhető el.';

  @override
  String repeater_commandSent(String command) {
    return 'Parancs elküldve: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Hiba a parancs küldésekor: $error';
  }

  @override
  String get repeater_confirm => 'Erősítse meg';

  @override
  String get repeater_settingsSaved => 'A beállítások sikeresen elmentve';

  @override
  String get repeater_rxGain => 'Megnövelt RX erősítés';

  @override
  String get repeater_rxGainHelper =>
      'Nagyobb érzékenység, nagyobb áramfelvétel (csak SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Multi-ACK';

  @override
  String get repeater_multiAcksSubtitle =>
      'Nyugtázza az üzeneteket több úton a jobb kézbesítés érdekében';

  @override
  String get repeater_networkHealth => 'Hálózat állapota';

  @override
  String get repeater_loopDetect => 'Hurokérzékelés';

  @override
  String get repeater_loopDetectHelper =>
      'Dobd el az útválasztó huroknak tűnő flood csomagokat';

  @override
  String get repeater_loopDetectOff => 'Ki';

  @override
  String get repeater_loopDetectMinimal => 'Minimális';

  @override
  String get repeater_loopDetectModerate => 'Mérsékelt';

  @override
  String get repeater_loopDetectStrict => 'Szigorú';

  @override
  String get repeater_dutyCycle => 'Üzemi ciklus';

  @override
  String get repeater_dutyCycleHelper => 'Az adásidő maximális százaléka';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Üzemeltető információ';

  @override
  String get repeater_ownerInfoHelper =>
      'Nyilvános metaadatok ehhez az átjátszóhoz';

  @override
  String get repeater_floodMax => 'Flood max ugrás';

  @override
  String get repeater_floodMaxHelper =>
      'Maximum ugrások, amelyeket egy flood csomag utazhat (0-64)';

  @override
  String get repeater_advancedSettings => 'Speciális';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Finomhangolási beállítások tapasztalt üzemeltetőknek';

  @override
  String get repeater_pathHashMode =>
      'Csomópont-azonosító mérete az útvonalakban';

  @override
  String get repeater_pathHashModeHelper =>
      'Ennek az átjátszónak az azonosítója az általa küldött hirdetések útvonalában: 1 bájt (256 azonosító, legfeljebb 64 ugrás), 2 bájt (65 ezer azonosító, legfeljebb 32 ugrás), 3 bájt (16 millió azonosító, legfeljebb 21 ugrás). A továbbítást nem befolyásolja; a v1.14+ átjátszók minden méretet továbbítanak, de a régebbi firmware eldobja a 2 vagy 3 bájtos azonosítójú csomagokat.';

  @override
  String get repeater_keySettings => 'Azonosítókulcsok módosítása';

  @override
  String get repeater_keySettingsSubtitle =>
      'A nyilvános/privát kulcspár módosítása';

  @override
  String get repeater_prvKey => 'Privát kulcs';

  @override
  String get repeater_prvKeyHelper =>
      'Új privát kulcs az átjátszóhoz, 128 karakteres hexadecimális karakterlánc.';

  @override
  String get repeater_generatePrvKey => 'Véletlenszerű kulcspár generálása';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Kulcspár keresésének megszakítása';

  @override
  String get repeater_pubKey => 'Nyilvános kulcs';

  @override
  String get repeater_pubKeyHelper =>
      'Ez a létrehozott privát kulcshoz tartozó nyilvános kulcs. Közvetlenül nem állítható be.';

  @override
  String get repeater_pubKeyPrefix => 'Kívánt előtag';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Olyan nyilvános kulcsot keres, amely ezekkel a hexadecimális számjegyekkel kezdődik. Várható próbálkozások száma: $tries.';
  }

  @override
  String get repeater_txDelay => 'Flood TX késleltetés';

  @override
  String get repeater_txDelayHelper =>
      'Újraküldési térköz a flood forgalomhoz, a csomag adásidejének szorzójaként (0-2, alapértelmezett 0,5). Magasabb = kevesebb ütközés, de lassabb szállítás.';

  @override
  String get repeater_directTxDelay => 'Közvetlen TX késleltetés';

  @override
  String get repeater_directTxDelayHelper =>
      'A közvetlen (nem flood) forgalom újraküldési térköze a csomag adásidejének szorzójaként (0-2, alapértelmezett 0,3).';

  @override
  String get repeater_intThresh => 'Interferencia küszöb';

  @override
  String get repeater_intThreshHelper =>
      'A rádió zajszint-kalibrációjának átadott küszöbérték, amely felett a rádió elutasítja az interferenciát. A 0 letiltja – csak akkor emelje, ha zajos sávban RX hibákat lát.';

  @override
  String get repeater_agcResetInterval => 'AGC reset intervallum';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Milyen gyakran kell visszaállítani a rádió automatikus erősítésszabályozását, hogy helyreálljon a beragadt erősítési állapotból. A másodpercek, 4 többszörösére csökkentve. 0 letiltja az időszakos visszaállításokat.';

  @override
  String get repeater_actionsTitle => 'Műveletek';

  @override
  String get repeater_sendAdvert => 'Flood hirdetés küldése';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Küldjön flood hirdetést a hálózaton keresztül';

  @override
  String get repeater_sendAdvertZeroHop => 'Zéró ugrású hirdetés küldése';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Egyugrásos hirdetés sugárzása (közvetítés nélkül)';

  @override
  String get repeater_clockSync => 'Óra szinkronizálása most';

  @override
  String get repeater_clockSyncSubtitle =>
      'A telefon idejének átküldése az átjátszóra';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action sikerült';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action sikertelen: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'A beállítások mentve – az érvénybe lépéshez indítsa újra az átjátszót';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Néhány beállítás nem sikerült: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Hiba a beállítások mentésekor: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Frissítse a rádióbeállításokat';

  @override
  String get repeater_refreshPrivacyMode => 'Frissítse az adatvédelmi módot';

  @override
  String get repeater_refreshAll => 'Összes frissítése';

  @override
  String get repeater_settingsNotLoaded =>
      'A beállításokat még nem töltöttük le erről az átjátszóról.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Néhány beállítást nem sikerült betölteni. Az újrapróbálkozáshoz használja a frissítés gombokat.';

  @override
  String repeater_refreshed(String label) {
    return '$label frissítve';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Hiba a $label frissítésekor';
  }

  @override
  String get repeater_cliTitle => 'Átjátszó CLI';

  @override
  String get repeater_debugNextCommand => 'Következő parancs hibakeresése';

  @override
  String get repeater_commandHelp => 'Parancssúgó';

  @override
  String get repeater_clearHistory => 'Törölje az előzményeket';

  @override
  String get repeater_noCommandsSent => 'Még nem küldtek parancsot';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Írjon be egy parancsot alább, vagy használjon gyorsparancsokat';

  @override
  String get repeater_enterCommandHint => 'Írja be a parancsot...';

  @override
  String get repeater_previousCommand => 'Előző parancs';

  @override
  String get repeater_nextCommand => 'Következő parancs';

  @override
  String get repeater_enterCommandFirst => 'Először írjon be egy parancsot';

  @override
  String get repeater_cliCommandFrameTitle => 'CLI parancskeret';

  @override
  String repeater_cliCommandError(String error) {
    return 'Hiba: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Név lekérése';

  @override
  String get repeater_cliQuickGetRadio => 'Rádió lekérése';

  @override
  String get repeater_cliQuickGetTx => 'TX lekérése';

  @override
  String get repeater_cliQuickNeighbors => 'Szomszédok';

  @override
  String get repeater_cliQuickVersion => 'Verzió';

  @override
  String get repeater_cliQuickAdvertise => 'Hirdetés';

  @override
  String get repeater_cliQuickClock => 'Óra';

  @override
  String get repeater_cliQuickClockSync => 'Óra szinkronizálás';

  @override
  String get repeater_cliQuickDiscovery => 'Fedezze fel a szomszédokat';

  @override
  String get repeater_cliHelpAdvert => 'Hirdetési csomagot küld';

  @override
  String get repeater_cliHelpReboot =>
      'Újraindítja az eszközt. (megjegyzendő, hogy \"Időtúllépés\" jelenik meg, ami normális)';

  @override
  String get repeater_cliHelpClock =>
      'Megjeleníti az aktuális időt az eszköz órájánként.';

  @override
  String get repeater_cliHelpPassword =>
      'Új rendszergazdai jelszót állít be az eszközhöz.';

  @override
  String get repeater_cliHelpVersion =>
      'Megmutatja az eszköz verzióját és a firmware felépítési dátumát.';

  @override
  String get repeater_cliHelpClearStats =>
      'Nullára állítja a különböző statisztikai számlálókat.';

  @override
  String get repeater_cliHelpSetAf => 'Beállítja az adásidő-tényezőt.';

  @override
  String get repeater_cliHelpSetTx =>
      'A LoRa adási teljesítményét dBm-ben állítja be. (újraindítás az alkalmazáshoz)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Engedélyezi vagy letiltja a csomópont átjátszó szerepét.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Szobaszerver) Ha \'be\', akkor az üres jelszó bejelentkezés engedélyezett, de nem lehet postázni a szobába. (csak olvasható)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Beállítja a bejövő flood csomag ugrásainak maximális számát (ha >= max, a csomag nem kerül továbbításra)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Beállítja az interferencia küszöböt (DB-ben). Az alapértelmezett érték 14. Állítsa 0-ra a csatornainterferencia-érzékelés letiltásához.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Beállítja az Auto Gain Controller alaphelyzetbe állításának intervallumát. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Engedélyezi vagy letiltja a „dupla ACK” funkciót.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Beállítja a helyi (nulla ugrású) hirdetési csomag küldésének időzítési időközét percekben. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Beállítja az időzítő intervallumát órákban a flood hirdetési csomag küldéséhez. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Beállítja/frissíti a vendég jelszavát. (Átjátszók esetén a vendégbejelentkezés elküldheti a \"Statisztikák lekérése\" kérést)';

  @override
  String get repeater_cliHelpSetName => 'Beállítja a hirdetés nevét.';

  @override
  String get repeater_cliHelpSetLat =>
      'Beállítja a hirdetéstérkép szélességi fokát. (tizedes fok)';

  @override
  String get repeater_cliHelpSetLon =>
      'Beállítja a hirdetési térkép hosszúsági fokát. (tizedes fok)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Teljesen új rádióparamétereket állít be, és elmenti a beállításokhoz. Az alkalmazáshoz \"reboot\" parancs szükséges.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Beállítja a (kísérleti) bázist (az effektushoz > 1-nek kell lennie) a fogadott csomagok enyhe késleltetéséhez, a jelerősség/pontszám alapján. A letiltáshoz állítsa 0-ra.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Beállít egy tényezőt, megszorozva az adásidővel egy flood módú csomaghoz és egy véletlenszerű résrendszerhez, hogy késleltesse a továbbítását. (az ütközések valószínűségének csökkentése érdekében)';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Ugyanaz, mint a txdelay, de véletlenszerű késleltetés alkalmazására a közvetlen módú csomagok továbbítására.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Híd engedélyezése/letiltása.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Állítsa be a késleltetést a csomagok újraküldése előtt.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Válassza ki, hogy a híd a fogadott vagy az elküldött csomagokat küldje-e újra.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Soros kapcsolat átviteli sebességének beállítása rs232 hidakhoz.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Állítsa be a hídtitkot espnow hidakhoz.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Egyéni tényezőt állít be a jelentett akkumulátorfeszültség beállításához (csak bizonyos paneleken támogatott).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Ideiglenes rádióparamétereket állít be a megadott számú percre, majd visszaáll az eredeti rádióparaméterekre. (NEM menti a beállításokba).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Módosítja az ACL-t. Eltávolítja a megfelelő bejegyzést (pubkey előtag alapján), ha az „engedélyek” értéke nulla. Új bejegyzést ad hozzá, ha a pubkey-hex teljes hosszúságú, és jelenleg nincs az ACL-ben. Frissíti a bejegyzést a pubkey előtag egyeztetésével. Az engedélybitek firmware-szerepkörönként változnak, de az alacsony 2 bit a következő: 0 (Vendég), 1 (Csak olvasható), 2 (Olvasás, írás), 3 (Adminisztrátor)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Megjeleníti a híd típusát: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Elindítja a csomagnaplózást a fájlrendszerbe.';

  @override
  String get repeater_cliHelpLogStop =>
      'Leállítja a csomagok naplózását a fájlrendszerbe.';

  @override
  String get repeater_cliHelpLogErase =>
      'Törli a csomagnaplókat a fájlrendszerből.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Megjeleníti a nulla ugrású hirdetéseken keresztül hallható egyéb átjátszó csomópontok listáját. Minden sor id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Eltávolítja az első egyező bejegyzést (a pubkey előtag (hex) alapján) a szomszédok listájából.';

  @override
  String get repeater_cliHelpRegion =>
      '(csak soros) Felsorolja az összes meghatározott régiót és az aktuális flood engedélyeket.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'MEGJEGYZÉS: ez egy speciális többparancsos hívás. Minden következő parancs egy régiónév (szóközökkel behúzva a szülőhierarchiát jelölve, legalább egy szóközzel). Üres sor/parancs küldésével zárható le.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Régiót keres adott név előtaggal (vagy \"*\" a globális hatókörhöz). A válasz a következővel: \"-> régiónév (szülőnév) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Adott névvel rendelkező régiódefiníció hozzáadása vagy frissítése.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Eltávolítja a megadott nevű régiódefiníciót. (pontosan meg kell egyeznie, és nem lehetnek alárendelt régiók)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Beállítja az \'F\'lood engedélyt az adott régióhoz. (\"*\" a globális/örökölt hatókörre)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Eltávolítja az \'F\'lood engedélyt az adott régióhoz. (MEGJEGYZÉS: ebben a szakaszban NEM tanácsos ezt használni a globális/örökölt hatókörön!!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Az aktuális „otthoni” régióval válaszol. (Egyelőre sehol nincs alkalmazva, a jövőre fenntartva)';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Beállítja az „otthoni” régiót.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Megőrzi a régiólistát/leképezést a tárhelyen.';

  @override
  String get repeater_cliHelpGps =>
      'Megadja a gps állapotát. Ha a gps ki van kapcsolva, csak azt válaszolja, hogy ki; ha be van kapcsolva, akkor ezt válaszolja: be, állapot, fix, műholdak száma';

  @override
  String get repeater_cliHelpGpsOnOff => 'Ki-/bekapcsolja a gps tápellátását.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Szinkronizálja a csomópont idejét a gps órával.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Beállítja a csomópont pozícióját a gps koordinátákra és menti a beállításokat.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Megadja a csomópont helyhirdetési konfigurációját:\n- nincs: ne adja meg a helyet a hirdetésekben\n- megosztás: GPS hely megosztása (a SensorManagerből)\n- preferenciák: a beállításokban tárolt hely hirdetése';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Beállítja a helyhirdetés konfigurációját.';

  @override
  String get repeater_commandsListTitle => 'Parancslista';

  @override
  String get repeater_commandsListNote =>
      'MEGJEGYZÉS: a különféle \"set ...\" parancsokhoz van egy \"get ...\" parancs is.';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid =>
      'Érvénytelen frekvencia (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9-től 30 dBm-ig';

  @override
  String get repeater_recvErrors => 'Vételi hibák';

  @override
  String get room_postsStored => 'Bejegyzések';

  @override
  String get room_postsPushed => 'Kiküldött bejegyzések';

  @override
  String get repeater_cliRegionLoadActive =>
      'Régióbetöltési mód: soronként küldjön egy régiónevet, szóközökkel behúzva a szülője alá (a név után F hozzáadásával engedélyezhető a flood). A sorokra nem érkezik válasz. Egy üres sor küldésével fejezze be, majd a \"region save\" paranccsal mentse az eredményt.';

  @override
  String get repeater_cliRegionLoadHint => 'Régiósor, vagy üres a befejezéshez';

  @override
  String get repeater_cliRegionLoadEnd => '(régióbetöltés vége)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Egy paranccsal régiók láncát határozza meg: minden név az előző alá kerül; a \"name,parent\" hozzáadja a nevet, majd a megadott szülő alatt folytatja. Válaszként a régiólistát adja.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Beállítja a hatókör nélküli flood csomagok továbbításának maximális ugrásszámát (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Beállítja a flood hirdetések továbbításának maximális ugrásszámát (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Megjeleníti a hatókör nélküli flood csomagok maximális ugrásszámát.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Megjeleníti a flood hirdetések maximális ugrásszámát.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Ki-/bekapcsolja a LoRa front-end modul RX erősítését (LNA). Az ezzel nem rendelkező áramkörök válasza \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Ki-/bekapcsolja a LoRa front-end modul TX erősítését (PA). Az ezzel nem rendelkező áramkörök válasza \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Megjeleníti, hogy a LoRa front-end modul RX erősítése be van-e kapcsolva.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Megjeleníti, hogy a LoRa front-end modul TX erősítése be van-e kapcsolva.';

  @override
  String get repeater_bridgeNote =>
      'Csak híddal (RS232 vagy ESP-NOW) épített firmware-en érhető el.';

  @override
  String get repeater_general => 'Általános';

  @override
  String get repeater_settingsCategory => 'Beállítások';

  @override
  String get repeater_bridge => 'Híd';

  @override
  String get repeater_logging => 'Naplózás';

  @override
  String get repeater_neighborsRepeaterOnly => 'Szomszédok (csak átjátszó)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Régiókezelés (csak átjátszó)';

  @override
  String get repeater_regionNote =>
      'Régióparancsok kerültek bevezetésre a régiódefiníciók és engedélyek kezelésére.';

  @override
  String get repeater_gpsManagement => 'GPS kezelés';

  @override
  String get repeater_gpsNote =>
      'A gps parancs bevezetésre került a helyhez kapcsolódó témák kezeléséhez.';

  @override
  String get repeater_getCategory => 'Értékek lekérése';

  @override
  String get repeater_powerMgmt => 'Energiagazdálkodás';

  @override
  String get repeater_sensors => 'Érzékelők';

  @override
  String get repeater_cliHelpPowerOff =>
      'Kikapcsolja a készüléket. (nem várható válasz)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Visszaállítja az órát egy ismert kezdőidőpontra, és újraindítja az eszközt.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Zéró ugrású hirdetést küld (csak a közvetlen szomszédok számára).';

  @override
  String get repeater_cliHelpStartOta =>
      'Elindít egy vezeték nélküli firmware-frissítést a támogatott paneleken.';

  @override
  String get repeater_cliHelpTime =>
      'Beállítja az eszköz óráját a megadott Unix-időbélyegre (másodpercben). Az óra nem állítható visszafelé.';

  @override
  String get repeater_cliHelpBoard =>
      'Megmutatja a panel gyártóját/hardverazonosítóját.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Csomópont-felderítési kérelmet küld a közeli szomszédoknak. (Csak átjátszó)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Megmutatja, hogy az energiatakarékos mód be vagy ki van-e kapcsolva.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Engedélyezi vagy letiltja az energiatakarékos módot (ahol támogatott).';

  @override
  String get repeater_cliHelpErase =>
      '(Csak soros) Formázza az eszköz fájlrendszerét. Törli az összes beállítást és névjegyet.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Beállítja a maximális megengedett adási munkaciklust százalékban (1-100). Belsőleg állítja be az adásidő-tényezőt.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Lecseréli az eszközazonosító privát kulcsot. Az érvénybe lépéshez újraindítás szükséges. Új nyilvános kulcsot generál.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(csak SX126x) Bekapcsolja a megnövelt RX-erősítést a jobb érzékenység érdekében nagyobb áramfelvétel mellett.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Beállítja a hirdetésekben szereplő tulajdonos elérhetőségi adatait. Új sorokhoz használja a „|” jelet.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Beállítja az átjátszó hirdetéseiben használt csomópont-azonosító méretét: 0 = 1 bájt (legfeljebb 64 ugrás), 1 = 2 bájt (legfeljebb 32 ugrás), 2 = 3 bájt (legfeljebb 21 ugrás). A 3 fenntartott. Nem befolyásolja, hogy mely méreteket továbbítja. v1.14+ firmware szükséges.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Beállítja az útválasztási hurok észlelésének érzékenységét: ki, minimális, közepes vagy szigorú.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Csak soros) Gyorsan beállítja csak a frekvenciát. Újraindítás szükséges. A teljes rádióparaméterekhez inkább a „set radio” parancsot használja.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Csak ESPNow bridge) Beállítja a híd által használt WiFi csatornát (1-14).';

  @override
  String get repeater_cliHelpGetName =>
      'Megjeleníti a konfigurált csomópont nevét.';

  @override
  String get repeater_cliHelpGetRole =>
      'Megmutatja a firmware szerepkörét (Repeater, Room Server stb.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Megjeleníti az eszköz nyilvános kulcsát.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Csak soros) Az eszköz privát kulcsát mutatja. Kezelje titokként.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Megmutatja, hogy a csomagtovábbítás (átjátszó szerepkör) be vagy ki van-e kapcsolva.';

  @override
  String get repeater_cliHelpGetTx =>
      'Az aktuális TX teljesítményt mutatja dBm-ben.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Megjeleníti a beállított rádiófrekvenciát MHz-ben.';

  @override
  String get repeater_cliHelpGetRadio =>
      'A teljes rádióparamétereket mutatja: frekvencia, sávszélesség, szórási tényező, kódolási arány.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(csak SX126x) Megjeleníti az RX megnövelt erősítési állapotát.';

  @override
  String get repeater_cliHelpGetAf =>
      'Megmutatja az aktuális adásidő-tényezőt.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Megjeleníti az aktuális megengedett munkaciklust százalékban.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'A csatorna interferencia küszöbértékét mutatja dB-ben.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Az AGC reset intervallumát mutatja másodpercben.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Megmutatja, hogy a dupla ACK mód be van-e kapcsolva (1) vagy ki (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Megmutatja, hogy a vendégek csak olvasási hozzáférése engedélyezett-e.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'A helyi hirdetési intervallumot mutatja percben.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Megjeleníti a flood hirdetés intervallumát órákban.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Megjeleníti a beállított vendégjelszót.';

  @override
  String get repeater_cliHelpGetLat =>
      'Megjeleníti a beállított szélességi fokot.';

  @override
  String get repeater_cliHelpGetLon => 'A beállított hosszúságot mutatja.';

  @override
  String get repeater_cliHelpGetRxDelay => 'Az rxdelay alapértékét mutatja.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Megjeleníti a flood mód txdelay tényezőjét.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'A közvetlen módú txdelay tényezőt mutatja.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Megmutatja a maximális flood ugrás számát.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Megjeleníti a tulajdonos kapcsolatfelvételi adatait.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Megjeleníti a hirdetésekben használt csomópont-azonosító méretét (0 = 1 bájt, 1 = 2 bájt, 2 = 3 bájt).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'A hurokérzékelés érzékenységét mutatja.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Csak soros) Felsorolja a hozzáférés-vezérlési bejegyzéseket az átjátszón.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Megmutatja, hogy a híd engedélyezve van-e.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'A híd késleltetését mutatja ms-ban.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Megmutatja, hogy a híd RX vagy TX csomagokat naplóz-e.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(csak RS232 híd) A híd adatátviteli sebességét mutatja.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(csak ESPNow bridge) A híd WiFi csatornáját mutatja.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Csak ESPNow bridge) Megjeleníti a híd megosztott titkát.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Csak NRF52) A rendszerbetöltő verzióját mutatja.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Az ADC szorzót mutatja (akkumulátor-feszültség skálázás).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Jelzi, hogy a panel támogatja-e az energiagazdálkodást.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Az aktuális áramforrást mutatja: külső vagy akkumulátor.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Megmutatja a legutóbbi alaphelyzetbe állítás és leállítás okait.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Megmutatja a rendszerindítási akkumulátorfeszültséget mV-ban.';

  @override
  String get repeater_cliHelpSensorGet =>
      'Kulcs segítségével beolvassa az egyéni szenzorbeállítást.';

  @override
  String get repeater_cliHelpSensorSet => 'Egyéni szenzorbeállítást ír.';

  @override
  String get repeater_cliHelpSensorList =>
      'Felsorolja az összes egyéni érzékelőbeállítást, oldalszámozással az opcionális kezdőindexből.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Megjeleníti az aktuális alapértelmezett régióhatókört.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Beállítja az alapértelmezett régió hatókört. A törléshez használja a \"<null>\" parancsot.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Felsorolja azokat a régiókat, amelyek lehetővé teszik a flood forgalmat.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Felsorolja azokat a régiókat, amelyek megtagadják a flood forgalmat.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Csak soros) Csomag szintű statisztikákat jelenít meg.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Csak soros) Rádióstatisztikák megjelenítése.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Csak soros) Az alapvető firmware-statisztikák megjelenítése.';

  @override
  String get telemetry_receivedData => 'Fogadott telemetriai adatok';

  @override
  String get telemetry_requestTimeout =>
      'A telemetriai kérés időtúllépése lejárt.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Hiba a telemetria betöltésekor: $error';
  }

  @override
  String get telemetry_noData => 'Nincsenek telemetriai adatok.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Csatorna $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Akkumulátor';

  @override
  String get telemetry_voltageLabel => 'Feszültség';

  @override
  String get telemetry_mcuTemperatureLabel => 'MCU hőmérséklet';

  @override
  String get telemetry_temperatureLabel => 'Hőmérséklet';

  @override
  String get telemetry_currentLabel => 'Jelenlegi';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / ${volts}V';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '${volts}V';
  }

  @override
  String telemetry_currentValue(String amps) {
    return '${amps}A';
  }

  @override
  String telemetry_temperatureValue(String celsius, String fahrenheit) {
    return '$celsius°C / $fahrenheit°F';
  }

  @override
  String get telemetry_digitalInputLabel => 'Digitális bemenet';

  @override
  String get telemetry_digitalOutputLabel => 'Digitális kimenet';

  @override
  String get telemetry_analogInputLabel => 'Analóg bemenet';

  @override
  String get telemetry_analogOutputLabel => 'Analóg kimenet';

  @override
  String get telemetry_genericLabel => 'Általános érzékelő';

  @override
  String get telemetry_luminosityLabel => 'Fényesség';

  @override
  String get telemetry_presenceLabel => 'Jelenlét';

  @override
  String get telemetry_humidityLabel => 'Nedvesség';

  @override
  String get telemetry_accelerometerLabel => 'Gyorsulásmérő';

  @override
  String get telemetry_pressureLabel => 'Nyomás';

  @override
  String get telemetry_altitudeLabel => 'Magasság';

  @override
  String get telemetry_frequencyLabel => 'Frekvencia';

  @override
  String get telemetry_percentageLabel => 'Százalék';

  @override
  String get telemetry_concentrationLabel => 'Koncentráció';

  @override
  String get telemetry_powerLabel => 'Hatalom';

  @override
  String get telemetry_distanceLabel => 'Távolság';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Irány';

  @override
  String get telemetry_timeLabel => 'Idő';

  @override
  String get telemetry_gyrometerLabel => 'Girométer';

  @override
  String get telemetry_colourLabel => 'Szín';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Kapcsoló';

  @override
  String get telemetry_polylineLabel => 'Vonallánc';

  @override
  String telemetry_altitudeValue(String meters) {
    return '$meters m';
  }

  @override
  String telemetry_frequencyValue(String hertz) {
    return '$hertz Hz';
  }

  @override
  String telemetry_pressureValue(String hpa) {
    return '$hpa hPa';
  }

  @override
  String telemetry_luminosityValue(String lux) {
    return '$lux lx';
  }

  @override
  String telemetry_powerValue(String watts) {
    return '$watts W';
  }

  @override
  String telemetry_distanceValue(String meters) {
    return '$meters m';
  }

  @override
  String telemetry_energyValue(String kilowattHours) {
    return '$kilowattHours kWh';
  }

  @override
  String telemetry_directionValue(String degrees) {
    return '$degrees°';
  }

  @override
  String telemetry_concentrationValue(String ppm) {
    return '$ppm ppm';
  }

  @override
  String telemetry_percentageValue(String percent) {
    return '$percent%';
  }

  @override
  String telemetry_analogValue(String value) {
    return '$value';
  }

  @override
  String get telemetry_autoFetchQuantity => 'Mennyiséget kér';

  @override
  String get telemetry_error => 'Nem sikerült lekérni az adatokat';

  @override
  String get neighbors_receivedData => 'Szomszédok adatok fogadása';

  @override
  String get neighbors_requestTimedOut => 'A szomszédok kérése lejárt.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Hiba a szomszédok betöltésekor: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Ismétlők Szomszédok';

  @override
  String get neighbors_noData =>
      'A szomszédokról nem állnak rendelkezésre adatok.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Ismeretlen $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Hallva: $time ezelőtt';
  }

  @override
  String get channelPath_title => 'Csomag elérési útja';

  @override
  String get channelPath_viewMap => 'Térkép megtekintése';

  @override
  String get channelSearch_menu => 'Search';

  @override
  String get channelSearch_hint => 'Search this channel';

  @override
  String get channelSearch_close => 'Close search';

  @override
  String get channelSearch_noResults => 'No messages match';

  @override
  String channelSearch_count(int count) {
    return 'Messages found: $count';
  }

  @override
  String get channelSearch_notFound => 'That message is no longer stored';

  @override
  String get channelPath_otherObservedPaths => 'Egyéb megfigyelt utak';

  @override
  String get channelPath_repeaterHops => 'Átjátszó ugrások';

  @override
  String get channelPath_noHopDetails =>
      'Ennél a csomagnál az ugrásrészletek nincsenek megadva.';

  @override
  String get channelPath_messageDetails => 'Üzenet részletei';

  @override
  String get channelPath_senderLabel => 'Feladó';

  @override
  String get channelPath_timeLabel => 'Idő';

  @override
  String get channelPath_repeatsLabel => 'Ismétlődik';

  @override
  String channelPath_pathLabel(int index) {
    return '$index elérési út';
  }

  @override
  String get channelPath_observedLabel => 'Megfigyelt';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Megfigyelt útvonal $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Nincsenek helyadatok';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Ismeretlen';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Közvetlen';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 / $total ugrás';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed / $total ugrás';
  }

  @override
  String get channelPath_mapTitle => 'Útvonal térkép';

  @override
  String get channelPath_noRepeaterLocations =>
      'Nincs elérhető átjátszó hely ehhez az útvonalhoz.';

  @override
  String channelPath_primaryPath(int index) {
    return '$index elérési út (elsődleges)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Útvonal';

  @override
  String get channelPath_observedPathHeader => 'Megfigyelt ösvény';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Ehhez a csomaghoz nem állnak rendelkezésre ugrási részletek.';

  @override
  String get channelPath_unknownRepeater => 'Ismeretlen Repeater';

  @override
  String get community_title => 'Közösség';

  @override
  String get community_create => 'Közösség létrehozása';

  @override
  String get community_createDesc =>
      'Hozzon létre egy új közösséget, és ossza meg QR-kóddal.';

  @override
  String get community_join => 'Csatlakozik';

  @override
  String get community_joinTitle => 'Csatlakozz a közösséghez';

  @override
  String community_joinConfirmation(String name) {
    return 'Szeretnél csatlakozni a \"$name\" közösséghez?';
  }

  @override
  String get community_scanQr => 'Közösségi QR beolvasása';

  @override
  String get community_scanInstructions =>
      'Irányítsa a kamerát egy közösségi QR-kódra';

  @override
  String get community_showQr => 'QR-kód megjelenítése';

  @override
  String get community_publicChannel => 'Közösségi Nyilvános';

  @override
  String get community_hashtagChannel => 'Közösségi hashtag';

  @override
  String get community_name => 'Közösség neve';

  @override
  String get community_enterName => 'Adja meg a közösség nevét';

  @override
  String community_created(String name) {
    return 'A \"$name\" közösség létrehozva';
  }

  @override
  String community_joined(String name) {
    return 'Csatlakozott a \"$name\" közösséghez';
  }

  @override
  String get community_qrTitle => 'Közösség megosztása';

  @override
  String community_qrInstructions(String name) {
    return 'Olvassa be ezt a QR-kódot a \"$name\" csoporthoz való csatlakozáshoz';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'A közösségi hashtag csatornákhoz csak a közösség tagjai csatlakozhatnak';

  @override
  String get community_invalidQrCode => 'Érvénytelen közösségi QR-kód';

  @override
  String get community_alreadyMember => 'Már tag';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Ön már tagja a(z) \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Közösségi nyilvános csatorna hozzáadása';

  @override
  String get community_addPublicChannelHint =>
      'Nyilvános csatorna automatikus hozzáadása ehhez a közösséghez';

  @override
  String get community_noCommunities => 'Még nem csatlakozott közösség';

  @override
  String get community_scanOrCreate =>
      'Olvassa be a QR-kódot, vagy hozzon létre egy közösséget a kezdéshez';

  @override
  String get community_manageCommunities => 'Közösségek kezelése';

  @override
  String get community_delete => 'Kilépés a közösségből';

  @override
  String community_deleteConfirm(String name) {
    return 'Kilép a(z) „$name” programból?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Ezzel $count csatornát és azok üzeneteit is törli.';
  }

  @override
  String community_deleted(String name) {
    return 'Kilépett a \"$name\" közösségből';
  }

  @override
  String get community_regenerateSecret => 'Regeneráld a Titkot';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Újragenerálja a titkos kulcsot a következőhöz: \"$name\"? A kommunikáció folytatásához minden tagnak be kell olvasnia az új QR-kódot.';
  }

  @override
  String get community_regenerate => 'Regenerátum';

  @override
  String community_secretRegenerated(String name) {
    return 'Titok újra létrehozva a következőhöz: \"$name\"';
  }

  @override
  String get community_updateSecret => 'Frissítse a Titkot';

  @override
  String get compressionStrip_title => 'Compression in chats';

  @override
  String get compressionStrip_subtitle =>
      'Show the Compression bar (SMAZ, Cyr2Lat) at the top of each chat. A chat already using compression always shows it, so it can be turned off';

  @override
  String connectSheet_bluetoothOff(String name) {
    return 'Bluetooth is off. Turn it on to connect to $name.';
  }

  @override
  String community_secretUpdated(String name) {
    return 'Titok frissítve a következőhöz: \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Olvassa be az új QR-kódot a „$name” titkának frissítéséhez';
  }

  @override
  String get community_addHashtagChannel => 'Közösségi hashtag hozzáadása';

  @override
  String get community_addHashtagChannelDesc =>
      'Adj hozzá egy hashtag-csatornát ehhez a közösséghez';

  @override
  String get community_selectCommunity => 'Válassza a Közösség lehetőséget';

  @override
  String get community_regularHashtag => 'Rendszeres hashtag';

  @override
  String get community_regularHashtagDesc =>
      'Nyilvános hashtag (bárki csatlakozhat)';

  @override
  String get community_communityHashtag => 'Közösségi hashtag';

  @override
  String get community_communityHashtagDesc =>
      'Privát a közösség tagjai számára';

  @override
  String community_forCommunity(String name) {
    return '$name';
  }

  @override
  String get listFilter_tooltip => 'Szűrés és rendezés';

  @override
  String get listFilter_sortBy => 'Rendezés';

  @override
  String get listFilter_latestMessages => 'Legújabb üzenetek';

  @override
  String get listFilter_heardRecently => 'Nemrég hallottam';

  @override
  String get listFilter_az => 'A-Z';

  @override
  String get listFilter_filters => 'Szűrők';

  @override
  String get listFilter_all => 'Minden';

  @override
  String get listFilter_favorites => 'Kedvencek';

  @override
  String get listFilter_addToFavorites => 'Hozzáadás a kedvencekhez';

  @override
  String get listFilter_removeFromFavorites => 'Eltávolítás a kedvencek közül';

  @override
  String get listFilter_users => 'Felhasználók';

  @override
  String get liveTraffic_title => 'Live traffic';

  @override
  String get liveTraffic_subtitle =>
      'Show packets your radio hears moving along the repeaters they came through';

  @override
  String get liveTraffic_show => 'Show live traffic';

  @override
  String get liveTraffic_hide => 'Hide live traffic';

  @override
  String get liveTraffic_onHint =>
      'Live traffic on: packets your radio hears run along their path, coloured by type.';

  @override
  String get liveTraffic_colours => 'Colours';

  @override
  String get liveTraffic_coloursSubtitle =>
      'What each live traffic colour means';

  @override
  String get liveTraffic_legendTitle => 'Live traffic colours';

  @override
  String get liveTraffic_legendHint =>
      'Each packet your radio hears runs from repeater to repeater toward you, and each point it passes pulses. Repeaters with no location on the map are left out.';

  @override
  String get liveTraffic_legendUnreached =>
      'Faint dashes: the rest of a trace\'s route, not reached yet';

  @override
  String get liveTraffic_legendRings =>
      'Hollow rings: carried on MediaMesh (radio2)';

  @override
  String get liveTraffic_legendSonar =>
      'Ripples with a dB label: a trace on MediaMesh, at each repeater it reached';

  @override
  String liveTraffic_sonarLabel(String snr) {
    return '$snr dB on radio2';
  }

  @override
  String get liveTraffic_legendGhost =>
      'Grey dashes and dot: a repeater with no location, placed between known ones';

  @override
  String get liveTraffic_typeAdvert => 'Advert';

  @override
  String get liveTraffic_typeChannel => 'Channel message';

  @override
  String get liveTraffic_typeDirect => 'Direct message';

  @override
  String get liveTraffic_typeAck => 'Acknowledgement';

  @override
  String get liveTraffic_typeRequest => 'Request';

  @override
  String get liveTraffic_typeResponse => 'Response';

  @override
  String get liveTraffic_typeTrace => 'Trace';

  @override
  String get liveTraffic_typePath => 'Path';

  @override
  String get liveTraffic_typeAnonRequest => 'Anonymous request';

  @override
  String get liveTraffic_typeGroupData => 'Group data (photos, voice)';

  @override
  String get liveTraffic_typeMultipart => 'Multipart';

  @override
  String get liveTraffic_typeControl => 'Control';

  @override
  String get liveTraffic_typeRawCustom => 'Raw custom';

  @override
  String get listFilter_repeaters => 'Ismétlők';

  @override
  String get listFilter_roomServers => 'Szobaszerverek';

  @override
  String get listFilter_unreadOnly => 'Csak olvasatlan';

  @override
  String get listFilter_newGroup => 'Új csoport';

  @override
  String get pathTrace_you => 'Te';

  @override
  String get pathTrace_failed => 'Az útvonal nyomon követése nem sikerült.';

  @override
  String get pathTrace_notAvailable => 'Útvonal nyomkövetés nem érhető el.';

  @override
  String get pathTrace_refreshTooltip => 'Path Trace frissítése.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Egy vagy több ugrás helye hiányzik!';

  @override
  String get pathTrace_clearTooltip => 'Tiszta útvonal.';

  @override
  String get losSelectStartEnd =>
      'Válassza ki a LOS kezdő és záró csomópontját.';

  @override
  String losRunFailed(String error) {
    return 'A rálátás ellenőrzése sikertelen: $error';
  }

  @override
  String get losClearAllPoints => 'Törölje az összes pontot';

  @override
  String get losRunToViewElevationProfile =>
      'Futtassa a LOS-t a magassági profil megtekintéséhez';

  @override
  String get losMenuTitle => 'LOS menü';

  @override
  String get losMenuSubtitle =>
      'Érintse meg a csomópontokat, vagy tartsa lenyomva a térképet az egyéni pontokhoz';

  @override
  String get losShowDisplayNodes => 'Megjelenítési csomópontok megjelenítése';

  @override
  String get losCustomPoints => 'Egyedi pontok';

  @override
  String losCustomPointLabel(int index) {
    return 'Egyéni $index';
  }

  @override
  String get losPointA => 'A pont';

  @override
  String get losPointB => 'B pont';

  @override
  String losAntennaA(String value, String unit) {
    return 'A antenna: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'B antenna: $value $unit';
  }

  @override
  String get losRun => 'Futtassa a LOS-t';

  @override
  String get losNoElevationData => 'Nincsenek magassági adatok';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, tiszta LOS, minimális távolság $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, blokkolta: $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: ellenőrzés...';

  @override
  String get losStatusNoData => 'LOS: nincs adat';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total tiszta, $blocked blokkolva, $unknown ismeretlen';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Egy vagy több mintához nem állnak rendelkezésre magassági adatok.';

  @override
  String get losErrorInvalidInput =>
      'Érvénytelen pontok/emelkedési adatok a LOS számításhoz.';

  @override
  String get losRenameCustomPoint => 'Egyéni pont átnevezése';

  @override
  String get losPointName => 'Pont neve';

  @override
  String get losShowPanelTooltip => 'LOS panel megjelenítése';

  @override
  String get losHidePanelTooltip => 'LOS panel elrejtése';

  @override
  String get losElevationAttribution =>
      'Magassági adatok: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Rádióhorizont';

  @override
  String get losLegendLosBeam => 'LOS gerenda';

  @override
  String get losLegendTerrain => 'Terep';

  @override
  String get losBlockedSpotsTitle => 'Blokkolt helyek';

  @override
  String get losBlockedSpotsHint =>
      'Koppintson egy blokkolt helyre, hogy kijelölje azt a térképen.';

  @override
  String losBlockedSpotChip(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit • $obstruction $heightUnit';
  }

  @override
  String get losSelectedObstructionTitle => 'Kiválasztott akadály';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Letiltja: $obstruction $heightUnit, $distanceFromA A-tól és $distanceFromB B-től ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Frekvencia';

  @override
  String get losFrequencyInfoTooltip => 'Tekintse meg a számítás részleteit';

  @override
  String get losFrequencyDialogTitle => 'Rádióhorizont számítás';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'A k=$baselineK értéktől kezdve $baselineFreq MHz-en a számítás az aktuális $frequencyMHz MHz-es sávhoz igazítja a k-tényezőt, amely meghatározza az ívelt rádióhorizont-sapkát.';
  }

  @override
  String get contacts_pathTrace => 'Út nyom';

  @override
  String get contacts_ping => 'Ping';

  @override
  String get contacts_showQrCode => 'Show QR code';

  @override
  String get contacts_playBySound => 'Share by Sound Link';

  @override
  String get contacts_shareQrInstructions =>
      'Scan with NEXIS Mesh or the MeshCore app to add this contact.';

  @override
  String get contacts_repeaterPathTrace =>
      'Útvonal nyomkövetése az átjátszóhoz';

  @override
  String get contacts_repeaterPing => 'Ping átjátszó';

  @override
  String get contacts_roomPathTrace => 'Útvonal nyomkövetése a szobaszerverhez';

  @override
  String get contacts_roomPing => 'Ping szoba szerver';

  @override
  String get contacts_chatTraceRoute => 'Út nyomvonala';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Útvonal nyomon követése ide: $name';
  }

  @override
  String get contacts_clipboardEmpty => 'A vágólap üres.';

  @override
  String get contacts_invalidAdvertFormat =>
      'Érvénytelen kapcsolattartási adatok';

  @override
  String get contacts_contactImported => 'A névjegy importálása megtörtént.';

  @override
  String get contacts_contactImportFailed =>
      'Nem sikerült importálni a névjegyet.';

  @override
  String get discoveredContacts_export => 'Felfedezett kapcsolatok exportálása';

  @override
  String get discoveredContacts_import => 'Felfedezett kapcsolatok importálása';

  @override
  String discoveredContacts_exported(String path) {
    return 'A felfedezett kapcsolatok exportálva ide: $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'A felfedezett kapcsolatok exportálása nem sikerült: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return '$count felfedezett kapcsolat importálva.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Az importfájlban nem találhatók kapcsolatok.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Importálva: $imported, kihagyva már ismert: $skipped, olvashatatlan bejegyzés: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'A fájl nem felfedezett kapcsolatok exportja.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Az importfájl túl nagy (legfeljebb $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'A felfedezett kapcsolatok importálása nem sikerült: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Zero Hop hirdetés';

  @override
  String get contacts_floodAdvert => 'Flood hirdetés';

  @override
  String get contacts_copyAdvertToClipboard => 'Hirdetés másolása a vágólapra';

  @override
  String get contacts_addContactFromClipboard =>
      'Névjegy hozzáadása a vágólapról';

  @override
  String get contacts_scanQrCode => 'QR-kód beolvasása';

  @override
  String get contacts_scanQrInstructions =>
      'Irányítsa a kamerát a MeshCore névjegy QR-kódjára';

  @override
  String get contacts_qrFromGallery => 'QR-kód beolvasása a galériából';

  @override
  String get contacts_noQrCodeFound =>
      'A kiválasztott képen nem található QR-kód.';

  @override
  String get contacts_qrGalleryFailed => 'A galéria nem nyitható meg.';

  @override
  String get contacts_ShareContact => 'Névjegy másolása a vágólapra';

  @override
  String get contacts_ShareContactZeroHop => 'Kapcsolat megosztása hirdetéssel';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Az elérhetőséget hirdetéssel küldték el.';

  @override
  String get coverage_share => 'Share coverage points';

  @override
  String get coverage_shareHelp =>
      'Sends what you record to the analyzer below, signed by your radio, so its coverage map is checked against real measurements. It shows them as 500 m hexagons, leaves out where each trip starts and ends, and never says whose they are. Off: nothing leaves your phone.';

  @override
  String get coverage_analyzer => 'Analyzer';

  @override
  String get coverage_analyzerHelp =>
      'Where the points go. Outside CascadiaMesh? Enter your area\'s analyzer: its upload address, or just its address.';

  @override
  String get coverage_analyzerBad => 'That isn\'t a web address';

  @override
  String get coverage_sendNow => 'Send now';

  @override
  String get coverage_sending => 'Sending…';

  @override
  String coverage_sent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points sent',
      one: '1 point sent',
      zero: 'Nothing new to send',
    );
    return '$_temp0';
  }

  @override
  String coverage_sentAlready(int count, int already) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points sent, $already it already had',
      one: '1 point sent, $already it already had',
      zero: 'Nothing new: the analyzer has all $already',
    );
    return '$_temp0';
  }

  @override
  String get coverage_shareNotConnected =>
      'Connect the radio that recorded them: points are signed by its key.';

  @override
  String coverage_shareError(String error) {
    return 'Couldn\'t send: $error';
  }

  @override
  String get coverage_removeMine => 'Remove my points from the analyzer';

  @override
  String coverage_removeConfirm(String analyzer) {
    return 'Remove every coverage point this radio sent to $analyzer? Points on this phone stay, and sharing switches off.';
  }

  @override
  String coverage_removed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points removed',
      one: '1 point removed',
      zero: 'The analyzer had no points from this radio',
    );
    return '$_temp0';
  }

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Nem sikerült elküldeni a névjegyet.';

  @override
  String get contacts_contactAdvertCopied => 'A hirdetés a vágólapra másolva.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'A hirdetés vágólapra másolása nem sikerült.';

  @override
  String get notification_activityTitle => 'MeshCore tevékenység';

  @override
  String get notification_lowBatteryTitle => 'Alacsony akkumulátorszint';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return '$deviceName akkumulátora $percent%-on van';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'üzenetek',
      one: 'üzenet',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'csatornaüzenetek',
      one: 'csatornaüzenet',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'új csomópontok',
      one: 'új csomópont',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Új $contactType felfedezve';
  }

  @override
  String get notification_receivedNewMessage => 'Új üzenet érkezett';

  @override
  String get notification_sharedLocation => 'Megosztott egy helyet';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Megosztott egy helyet: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Reagált: $emoji';
  }

  @override
  String get notification_sentGif => 'GIF-et küldött';

  @override
  String get notification_sentImage => 'Képet küldött';

  @override
  String get notification_actionReply => 'Válasz';

  @override
  String get notification_actionMarkRead => 'Megjelölés olvasottként';

  @override
  String get notification_actionMuteChannel => 'Csatorna némítása';

  @override
  String get notification_replyHint => 'Üzenet';

  @override
  String get notification_you => 'Ön';

  @override
  String get notification_replyFailedTitle => 'A válasz nem lett elküldve';

  @override
  String get notification_replyNotConnected =>
      'Nincs csatlakozás rádióhoz. Csatlakozzon újra a NEXIS Mesh alkalmazásban, és küldje el a választ újra.';

  @override
  String get notification_replyTooLong =>
      'A válasz túl hosszú ahhoz, hogy értesítésből küldhető legyen. Küldje el helyette a NEXIS Mesh alkalmazásból.';

  @override
  String get notification_replyUnavailable =>
      'Ez a beszélgetés már nincs a csatlakoztatott rádión.';

  @override
  String get notification_replySendFailed =>
      'Előfordulhat, hogy a válasz nem ment el. Ellenőrizze a NEXIS Mesh alkalmazásban, és próbálja újra.';

  @override
  String get notification_replyAppNotRunning =>
      'A NEXIS Mesh nem fut. Nyissa meg, és küldje el a választ újra.';

  @override
  String get settings_exportBookmarks =>
      'Könyvjelzők exportálása Markdown formátumba';

  @override
  String get settings_exportBookmarksSubtitle =>
      'A könyvjelzős üzenetek megosztása vagy mentése Markdown fájlként.';

  @override
  String get settings_exportBookmarksSuccess => 'A könyvjelzők exportálva.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Nincs exportálható könyvjelző.';

  @override
  String get settings_gpxExportRepeaters =>
      'Ismétlők / szobaszerver exportálása GPX-be';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Exportálja az átjátszókat / szobaszervereket a hellyel GPX-fájlba.';

  @override
  String get settings_gpxExportContacts => 'Exportáljon társokat a GPX-be';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'A hellyel rendelkező kísérőket GPX-fájlba exportálja.';

  @override
  String get settings_gpxExportAll => 'Az összes névjegy exportálása a GPX-be';

  @override
  String get settings_gpxExportAllSubtitle =>
      'A hellyel rendelkező összes névjegyet GPX-fájlba exportálja.';

  @override
  String get settings_gpxExportSuccess => 'A GPX fájl sikeresen exportálva.';

  @override
  String get settings_gpxExportNoContacts =>
      'Nincsenek exportálandó névjegyek.';

  @override
  String get settings_gpxExportNotAvailable => 'Az Ön eszköze/OS nem támogatja';

  @override
  String get settings_gpxExportError => 'Hiba történt az exportálás során.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Repeater és szobaszerver helyei';

  @override
  String get settings_gpxExportChat => 'Társ helyek';

  @override
  String get settings_gpxExportAllContacts => 'Minden kapcsolattartó hely';

  @override
  String get settings_gpxExportShareText =>
      'A térképadatok a meshcore-openből exportálva';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open GPX térképadatok exportálása';

  @override
  String get snrIndicator_nearByRepeaters => 'Közeli átjátszók';

  @override
  String get snrIndicator_lastSeen => 'Utoljára látott';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Azok az átjátszók, amelyeket a rádió közvetlenül hallott, a legutóbb hallottak elöl.';

  @override
  String get snrIndicator_unknownRepeater => 'Ismeretlen átjátszó';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Ez az átjátszó még nincs a névjegyeid között. A neve, helye és beállításai akkor jelennek meg, amikor a rádiód megkapja a hirdetését.';

  @override
  String get contactsSettings_title => 'Névjegyek beállításai';

  @override
  String get contactsSettings_autoAddTitle => 'Automatikus felfedezés';

  @override
  String get contactsSettings_otherTitle =>
      'Egyéb kapcsolattartási beállítások';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Felhasználók automatikus hozzáadása';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Engedélyezze a társ számára, hogy automatikusan hozzáadja a felfedezett felhasználókat.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Ismétlők automatikus hozzáadása';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Engedélyezze a társnak, hogy automatikusan hozzáadja a felfedezett átjátszókat.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Szobaszerverek automatikus hozzáadása';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Engedélyezze a társ számára, hogy automatikusan hozzáadja a felfedezett szobaszervereket.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Érzékelők automatikus hozzáadása';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Engedélyezze a társ számára a felfedezett érzékelők automatikus hozzáadását.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'A legrégebbi felülírása';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Amikor a névjegylista megtelik, a legrégebbi, nem kedvenc névjegy lecserélődik.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Felfedezett kapcsolatok eltávolítása';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Ha engedélyezve van, az alkalmazás eltávolítja a legrégebbi felfedezett kapcsolatokat, amint a felfedezési lista eléri a(z) $limit bejegyzéses korlátot.';
  }

  @override
  String get discoveredContacts_Title => 'Felfedezett kapcsolatok';

  @override
  String get discoveredContacts_noMatching => 'Nincsenek megfelelő névjegyek';

  @override
  String get discoveredContacts_searchHint =>
      'Keresés a talált névjegyek között';

  @override
  String dmWalkie_routed(String name) {
    return 'Goes to $name alone, along the route to them. They hear it as you speak; it\'s also sent as a voice message.';
  }

  @override
  String get nav_dms => 'DMs';

  @override
  String get dms_title => 'DMs';

  @override
  String dms_unreadCount(int count) {
    return '$count unread';
  }

  @override
  String get dms_allRead => 'All caught up';

  @override
  String get dms_unreadSection => 'Unread';

  @override
  String get dms_earlierSection => 'Earlier';

  @override
  String get dms_recentSection => 'Recent';

  @override
  String get dms_noneUnread => 'No unread direct messages';

  @override
  String get dms_empty => 'No direct messages yet';

  @override
  String get dms_emptyHint => 'Tap a person in Contacts to start one.';

  @override
  String get dms_markAllRead => 'Mark all read';

  @override
  String get dms_search => 'Search conversations';

  @override
  String get dms_closeSearch => 'Close search';

  @override
  String get dms_noMatches => 'No conversations match';

  @override
  String dms_youPrefix(String text) {
    return 'You: $text';
  }

  @override
  String dmWalkie_noRoute(String name) {
    return 'No route to $name yet: they hear it live only if they\'re in range of your radio. It\'s sent as a voice message either way.';
  }

  @override
  String get discoveredContacts_contactAdded => 'Kapcsolat hozzáadva';

  @override
  String get discoveredContacts_addContact => 'Névjegy hozzáadása elemre';

  @override
  String get discoveredContacts_copyContact => 'Névjegy másolása a vágólapra';

  @override
  String get discoveredContacts_deleteContact =>
      'A felfedezett névjegy törlése';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Törölje az összes felfedezett névjegyet';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Biztosan törli az összes felfedezett névjegyet?';

  @override
  String get discoveredContacts_scan => 'Közeli csomópontok keresése';

  @override
  String get discoveredContacts_scanTitle => 'Közeli csomópontok';

  @override
  String get discoveredContacts_scanExplanation =>
      'Felkéri a közvetlen rádiótávolságon belüli csomópontokat, hogy azonosítsák magukat. Az átjátszók és az érzékelők válaszolnak. A szobaszerverek és a kísérők általában nem.';

  @override
  String get discoveredContacts_scanning => 'Keresés…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csomópont található',
      one: '1 csomópont található',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Egy csomópont sem válaszolt. Az átjátszók korlátozzák a válaszok gyakoriságát, ezért próbálja újra egy perc múlva.';

  @override
  String get discoveredContacts_scanAgain => 'Keresés újra';

  @override
  String get discoveredContacts_scanFailed =>
      'Nem sikerült elküldeni a keresési kérést.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Jel: $snr dB · ők $remoteSnr dB-lel hallottak minket';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Már a kapcsolatok között';

  @override
  String get discoveredContacts_scanNameLater =>
      'A neve a következő hirdetése után jelenik meg';

  @override
  String get chat_sendCooldown =>
      'Kérjük, várjon egy pillanatot, mielőtt újra elküldi.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Ugrás a legrégebbi olvasatlanra';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Ha olvasatlan üzeneteket tartalmazó csevegést nyit meg, görgessen az első olvasatlanra a legutóbbi helyett.';

  @override
  String get appSettings_keepScreenOn => 'Keep screen on';

  @override
  String get appSettings_keepScreenOnSubtitle =>
      'Don\'t let the screen sleep or lock while the app is open. Uses more battery.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Átjátszó beállításainak automatikus lekérése';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Az átjátszó beállításainak megnyitásakor minden beállítást lekér. Mindegyik külön kérés LoRa-n keresztül, ezért lassú és adásidőt használ. Kikapcsolt állapotban koppintson az Összes frissítése gombra, vagy frissítse külön az egyes szakaszokat.';

  @override
  String get appSettings_languageHu => 'magyar';

  @override
  String get appSettings_languageJa => 'japán';

  @override
  String get appSettings_languageKo => 'koreai';

  @override
  String get radioStats_tooltip => 'Rádió és mesh statisztika';

  @override
  String get radioStats_screenTitle => 'Rádió statisztika';

  @override
  String get radioStats_sectionSignal => 'Jel';

  @override
  String get radioStats_sectionAirtime => 'Műsoridő';

  @override
  String get radioStats_notConnected =>
      'Csatlakozzon egy eszközhöz a rádióstatisztikák megtekintéséhez.';

  @override
  String get radioStats_firmwareTooOld =>
      'A rádióstatisztikákhoz v8-as vagy újabb firmware szükséges.';

  @override
  String get radioStats_waiting => 'Várakozás az adatokra…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Zajszint: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Utolsó RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Utolsó SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'TX műsoridő (összesen): $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'RX műsoridő (összesen): $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Zajszint (dBm) a legutóbbi mintákhoz képest.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Zajszint: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Rádióstatisztikák lekérése…';

  @override
  String get radioStats_settingsTile => 'Rádió statisztika';

  @override
  String get radioStats_settingsSubtitle => 'Zajszint, RSSI, SNR és műsoridő';

  @override
  String get translation_title => 'Fordítás';

  @override
  String get imageMessages_enableTitle => 'Fenti hírüket biztosítani';

  @override
  String get imageMessages_enableSubtitle =>
      'Fényokat a hálózatban küldd el. Egyértelmű fénymodell hozzáadásra kell.';

  @override
  String get imageMessages_modelSectionTitle => 'Képmodell';

  @override
  String get imageMessages_downloadModel => 'Hozzáladás';

  @override
  String get imageMessages_cancelDownload => 'Színviselés';

  @override
  String get imageMessages_removeModel => 'Kisnövezdés';

  @override
  String get imageMessages_modelReady => 'Hozzá';

  @override
  String get imageMessages_modelNotPublished =>
      'Érkeztetve nem — ez a építési módszert nem lehet lejobbítani.';

  @override
  String get imageMessages_downloadFailed => 'Életmódelmát nem tudtam hozni.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Automatikusan kínaltatja fénybetek';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Minden fenti image-t kiválasztsa meg, amikor érkezik. Minden más esetben 2 GB fényre kell szükséges; megoldja a rekonstruálisi a támogatásra egy klikkel.';

  @override
  String get translation_enableTitle => 'Fordítás engedélyezése';

  @override
  String get translation_enableSubtitle =>
      'Fordítsa le a bejövő üzeneteket, és engedélyezze a küldés előtti fordítást.';

  @override
  String get translation_composerTitle => 'Küldés előtt fordítsa le';

  @override
  String get translation_composerSubtitle =>
      'Szabályozza a zeneszerző fordítási ikonjának alapértelmezett állapotát.';

  @override
  String get translation_autoIncomingTitle =>
      'A bejövő üzenetek automatikus fordítása';

  @override
  String get translation_autoIncomingSubtitle =>
      'Automatikusan lefordítja az üzeneteket értesítésekhez, csevegéshez vagy csatornához.';

  @override
  String get translation_translateMessage => 'Üzenet fordítása';

  @override
  String get translation_targetLanguage => 'Célnyelv';

  @override
  String get translation_useAppLanguage => 'Használja az alkalmazás nyelvét';

  @override
  String get translation_downloadedModelLabel => 'Letöltött modell';

  @override
  String get translation_presetModelLabel =>
      'Előre beállított átölelő arc modell';

  @override
  String get translation_manualUrlLabel => 'Kézi modell URL';

  @override
  String get translation_downloadModel => 'Modell letöltése';

  @override
  String get translation_downloading => 'Letöltés...';

  @override
  String get translation_working => 'Dolgozó...';

  @override
  String get translation_stop => 'Leállítás';

  @override
  String get translation_mergingChunks =>
      'Letöltött darabok egyesítése a végső fájlba...';

  @override
  String get translation_downloadedModels => 'Letöltött modellek';

  @override
  String get translation_deleteModel => 'Modell törlése';

  @override
  String get translation_modelDownloaded => 'Fordítási modell letöltve.';

  @override
  String get translation_downloadStopped => 'A letöltés leállt.';

  @override
  String translation_downloadFailed(String error) {
    return 'Letöltés sikertelen: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Először adja meg a modell URL-jét.';

  @override
  String get scanner_linuxPairingShowPin => 'PIN-kód megjelenítése';

  @override
  String get scanner_linuxPairingHidePin => 'PIN elrejtése';

  @override
  String get scanner_linuxPairingPinTitle => 'Bluetooth párosítási PIN';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Írja be a $deviceName PIN-kódját (ha nincs, hagyja üresen).';
  }

  @override
  String get translation_messageTranslation => 'Üzenet fordítás';

  @override
  String get translation_translateBeforeSending => 'Küldés előtt fordítsa le';

  @override
  String get translation_composerEnabledHint =>
      'Az üzeneteket elküldés előtt lefordítják.';

  @override
  String get translation_composerDisabledHint =>
      'Üzeneteket küldhet az eredeti gépelt nyelven.';

  @override
  String translation_translateTo(String language) {
    return 'Fordítás $language';
  }

  @override
  String get translation_translationOptions => 'Fordítási lehetőségek';

  @override
  String get translation_systemLanguage => 'Rendszer nyelve';

  @override
  String get background_serviceTitle => 'MeshCore fut';

  @override
  String get background_serviceText => 'A BLE-kapcsolat fenntartása';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Törölve $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Nem sikerült törölni: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Nem sikerült frissíteni a csatornát: $error';
  }

  @override
  String get contact_typeChat => 'Csevegés';

  @override
  String get contact_typeRepeater => 'Ismétlő';

  @override
  String get contact_typeRoom => 'Szoba';

  @override
  String get contact_typeSensor => 'Érzékelő';

  @override
  String get contact_typeUnknown => 'Ismeretlen';

  @override
  String get map_zoomIn => 'Nagyítás';

  @override
  String get map_zoomOut => 'Kicsinyítés';

  @override
  String get map_centerMap => 'Középső térkép';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'A Web Bluetooth használatához Chromium böngésző szükséges';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS megerősítve';

  @override
  String get pathTrace_legendInferred => 'Kikövetkeztetett pozíció';

  @override
  String get pathMap_viewSingle => 'Egyetlen';

  @override
  String get pathMap_viewCombined => 'Kombinált';

  @override
  String get pathMap_play => 'Játék';

  @override
  String get pathMap_pause => 'Szünet';

  @override
  String get pathMap_replay => 'Visszajátszás';

  @override
  String get pathMap_stepBack => 'Előző ugrás';

  @override
  String get pathMap_stepForward => 'Következő ugrás';

  @override
  String get pathMap_animationOn => 'Csomaganimáció megjelenítése';

  @override
  String get pathMap_animationOff => 'Csomaganimáció elrejtése';

  @override
  String pathMap_hopOf(int current, int total) {
    return '$current ugrás / $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Megfigyelt útvonalak: $count';
  }

  @override
  String get pathMap_primary => 'Elsődleges';

  @override
  String pathMap_alternate(int index) {
    return 'Alt $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ugrás',
      one: '1 ugrás',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Megosztott szegmens';

  @override
  String get pathMap_legendEstimated => 'Becsült szegmens';

  @override
  String pathMap_sharedNodeCount(int count) {
    return '$count elérési út használja';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count ugrásnak nincs helyadata — a megjelenített útvonal részleges',
      one: '1 ugrásnak nincs helyadata — a megjelenített útvonal részleges',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Összes megjelenítése';

  @override
  String get pathMap_hidePath => 'Útvonal elrejtése';

  @override
  String get pathMap_showPath => 'Útvonal megjelenítése';

  @override
  String get pathMap_collapsePanel => 'Panel összecsukása';

  @override
  String get pathMap_expandPanel => 'Panel kibontása';

  @override
  String get pathMap_expandHopList => 'Ugráslista kibontása';

  @override
  String get pathMap_showMap => 'Térkép megjelenítése';

  @override
  String get pathMap_noLocation => 'Nincs hely';

  @override
  String get pathMap_followPacket => 'Nézet zárolása a csomaghoz';

  @override
  String get pathMap_unfollowPacket => 'A nézet feloldása a csomagból';

  @override
  String get imageSend_title => 'Felhasználj az image';

  @override
  String get imageSend_cropNote =>
      '512 × 512 órák számára megosztva · képszöget nem biztosítva';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Tömörítve körülbelül $bytes bájtra. A címzett modellje rekonstruálja, így a részletek eltérnek.';
  }

  @override
  String get imageSend_viewOriginal => 'Eredeti';

  @override
  String get imageSend_viewReconstruction => 'Amit a címzettek látnak';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Ezen az eszközön nem jeleníthető meg a rekonstrukció előnézete.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-szor ismételték',
      one: 'egyszer ismételték',
      zero: 'egy átjátszó sem hallotta',
    );
    return '$number. csomag: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count-szor ismételték',
      one: 'egyszer ismételték',
      zero: 'egy átjátszó sem hallotta',
    );
    return 'Helyreállító csomag: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Előnézet előkészítése…';

  @override
  String get imageSend_tryAnother => 'Másik változat kipróbálása';

  @override
  String get imageSend_versionsHint =>
      'Minden változat kissé másként van rekonstruálva. Válassza azt, amelyik leginkább hasonlít a fényképére.';

  @override
  String imageSend_versionLabel(int number) {
    return '$number. változat';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count csomag',
      one: '1 csomag',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'A képmodell még nincs letöltve. Töltse le a Beállításokban a képek küldéséhez.';

  @override
  String get imageSend_originalSize => 'Eredeti';

  @override
  String get imageSend_onAirSize => 'Erőben';

  @override
  String get imageSend_quality => 'Hosszú Képesség';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'High: Magas';

  @override
  String get imageSend_packetsLabel => 'Paketek';

  @override
  String get imageSend_airtimeLabel => 'Kiválasztás a fent';

  @override
  String get imageSend_sizeLabel => 'Kártya';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'csomag',
      one: 'csomag',
    );
    return '$count $_temp0';
  }

  @override
  String imageSend_range(String min, String max) {
    return '$min–$max';
  }

  @override
  String get imageSend_unknownValue => '—';

  @override
  String get imageSend_radioUnknownTitle => 'Radiooldalok nem tudom';

  @override
  String get imageSend_radioUnknownBody =>
      'Kizárdhoz kapcsolódd a rendszert, hogy a súly az az álló időt lehet elismerni.';

  @override
  String get imageSend_longSendTitle => 'Uzun hírás';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Ez megbízható a kanal $duration-n.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood útválasztás: a hatótávolságon belüli minden átjátszó minden csomagot újra sugároz, ezért a csatorna ennél tovább foglalt marad.';

  @override
  String get imageSend_parityTitle => 'Korzolás paksa';

  @override
  String get imageSend_paritySubtitle =>
      'Egy kibőbbes kapszula. Gruppos hírselek nem érkezik, ezért az empfangó nem kell elismerni a jel, ha egy egyes kapszula kaland, hogy nem teljesen érkezz.';

  @override
  String get imageSend_send => 'Keresés';

  @override
  String get imageSend_cancel => 'Színviselés';

  @override
  String get imageSend_encodeFailed => 'Ez a fényet nem tudtam kódolni.';

  @override
  String get imageSend_codecDownloading =>
      'Érdekesz az image model megstálása még van.';

  @override
  String get imageSend_codecUnavailable =>
      'Felhasználó észintje nem kapható ezen a rendszert.';

  @override
  String get imageSend_codecDisabled =>
      'Image hírletek belsőoldal elkalmáznak a konfigurációban.';

  @override
  String get imageSend_deviceUnsupported =>
      'Ez a radio nem tudja verseni színekfájltakat. Habilítd a kompatibilis firmware 13 vagy újabb versionot kapcsált eszközet.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Fényiak gyakorolják grupos adatban, ezért nem lehetek versenek egy hozzáfűzésre, csak egy kanalra.';

  @override
  String get imageSend_tooLarge =>
      'A figyelmetes fentet nem kínálhat a körközlettel ismétálás elterjesztésére.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'csomagként',
      one: 'csomagként',
    );
    return 'Kép elküldve $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Fentami nem tűnik: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Felhasználó: Lehet a következőkét kifejezetet – $sent paket $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Csomópont $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return 'Kulcsfontosságú: Kiválasztja meg a $received $total paketot';
  }

  @override
  String get receivedImage_queued => 'Kódoláshoz küldőzve';

  @override
  String get receivedImage_tapToDecode => 'Kódoláshoz klikd el';

  @override
  String get receivedImage_decoding => 'Korlátozás… egy 1 perc után';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Kérem, az $received $total paketet kapottak.';
  }

  @override
  String get receivedImage_corrupt => 'Fény nem tudtam megrealítani';

  @override
  String get receivedImage_decoderMissing =>
      'Kezd az image — image decodálás nem kapható';

  @override
  String get receivedImage_evicted => 'Fény nem tartalmazva';

  @override
  String get receivedImage_oldSketch =>
      'Old-style AI sketch: this app only draws AI sketch HD';

  @override
  String get receivedImage_hdNotOnThisDevice =>
      'AI sketch HD can\'t be drawn on this device';

  @override
  String get receivedImage_hdNeedsModel =>
      'AI sketch HD received: download the model to see it';

  @override
  String get receivedImage_retry => 'Kérem kell próbálni';

  @override
  String get receivedImage_decodeAgain => 'Kodoldó';

  @override
  String get receivedImage_openSettings => 'Jelzése';

  @override
  String get receivedImage_tapToProcess => 'Klikd a feljelenítést';

  @override
  String get receivedImage_save => 'Kép mentése';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'AI-jel rekonstruálva $bytes bájtból; a finom részletek generáltak, nem továbbítottak.';
  }

  @override
  String get receivedImage_syntheticBadge => 'MI által rekonstruálva';

  @override
  String get receivedImage_packetInfo => 'Csomag adatai';

  @override
  String get receivedImage_parityRecovered =>
      'Egy csomag újra lett építve a helyreállító csomagból.';

  @override
  String receivedImage_decodeTime(int ms) {
    return '$ms ms alatt rekonstruálva';
  }

  @override
  String get receivedImage_saveFailed => 'A képet nem sikerült elmenteni';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'csomag',
      one: 'csomag',
    );
    return '$bytes bájt · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds mp';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes p $seconds mp';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return '158 bájt felett: legfeljebb $count alkalommal küldve';
  }

  @override
  String get reviewMode_dialogTitle => 'Belép az áttekintő módba?';

  @override
  String get reviewMode_dialogBody =>
      'Az áttekintő mód egy szimulált rádióhoz csatlakozik, mintakapcsolatokkal, csatornákkal és üzenetekkel. Nincs szükség valódi rádióra.';

  @override
  String get reviewMode_confirm => 'Belépés';

  @override
  String get reviewMode_cancel => 'Mégsem';

  @override
  String get reviewMode_banner => 'Áttekintő mód — szimulált adatok';

  @override
  String get reviewMode_sendTest => 'Tesztüzenet küldése';

  @override
  String get reviewMode_testSent => 'Hamarosan megérkezik egy tesztüzenet.';

  @override
  String get reviewMode_exit => 'Kilépés';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Az áttekintő mód nem indítható el: $error';
  }

  @override
  String get channels_waitForSync =>
      'A csatornák még töltődnek a rádióról. Próbálja újra, ha a szinkronizálás befejeződött.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'A név túl hosszú (legfeljebb $maxBytes bájt).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: adjon meg értéket';
  }

  @override
  String get repeater_floodMaxAdvert => 'Advert flood max ugrás';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'A flood advert által megtehető legtöbb ugrás (0-64, alapértelmezett 8)';

  @override
  String get repeater_floodMaxUnscoped => 'Régió nélküli flood max ugrás';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'A régióhatókör nélküli flood üzenetek legtöbb ugrása (0-64, alapértelmezett 64). Egy alacsony érték, például 3, helyben tartja a régió nélküli forgalmat.';

  @override
  String get repeater_floodMaxUnscopedUnset =>
      'Megegyezik a flood max értékével';

  @override
  String get repeater_rxDelay => 'Vételi késleltetés';

  @override
  String get repeater_rxDelayHelper =>
      'Visszatartja a gyenge jellel hallott flood csomagokat a továbbítás előtt, így az erős jelű útvonalak mennek előre, és kevesebb duplikátum kerül elküldésre (0-20, a 0 kikapcsolja).';

  @override
  String get repeater_cad => 'Csatornaaktivitás-érzékelés';

  @override
  String get repeater_cadHelper =>
      'Adás előtt figyeli a tevékenységet, és vár, amíg a csatorna foglalt. Az interferencia küszöbbel együtt működik.';

  @override
  String get repeater_adcMultiplier => 'Akkumulátorfeszültség kalibrálása';

  @override
  String get repeater_adcMultiplierHelper =>
      'Az akkumulátorfeszültség-olvasás szorzója (0-10). A 0 a panel alapértelmezett értékét használja.';

  @override
  String get repeater_boardSupportNote =>
      'Nem minden panel támogatja ezt. A nem támogató panelek elutasítják a módosítást.';

  @override
  String get repeater_extraSf => 'További Spreading Factorok (SF)';

  @override
  String get repeater_extraSfHelper =>
      'Legfeljebb 3 további Spreading Factor (SF), amelyeken egyszerre figyel, vesszővel elválasztva (például 9,10). Hagyja üresen a kikapcsoláshoz.';

  @override
  String get repeater_lr2021Only =>
      'Csak LR2021 rádiós átjátszókhoz. A többi átjátszó nem rendelkezik ezzel a beállítással, és elutasítja azt.';

  @override
  String get losMapDetailTooltip => 'Térkép részletessége';

  @override
  String get losUnitsTooltip => 'Mértékegységek';

  @override
  String get losDistance => 'Távolság';

  @override
  String get losClearance => 'Szabad tér';

  @override
  String get losBlockedBy => 'Akadályozó';

  @override
  String get losObstruction => 'Akadály';

  @override
  String losDistanceFromA(String distance) {
    return '$distance A-tól';
  }

  @override
  String get losWorstBadge => 'LEGROSSZABB';

  @override
  String losBlockedAmount(String amount) {
    return 'Takarás: $amount';
  }

  @override
  String get losFromA => 'A-tól';

  @override
  String get losFromB => 'B-től';

  @override
  String get losElevation => 'Magasság';

  @override
  String get losCenterOnMap => 'Középre a térképen';

  @override
  String get losStatusClear => 'Szabad';

  @override
  String get losStatusMarginal => 'Határeset';

  @override
  String get losStatusBlocked => 'Takart';

  @override
  String get losStatusCheckingShort => 'Ellenőrzés';

  @override
  String get losStatusNoResult => 'Nincs eredmény';

  @override
  String get losSelectedPill => 'Kiválasztva';

  @override
  String get gif_tapToLoad => 'Koppintson a GIF betöltéséhez';

  @override
  String get gif_loadFailedRetry =>
      'A GIF nem tölthető be\nKoppintson az újrapróbáláshoz';

  @override
  String get qr_cameraPermissionDenied =>
      'Kamera-engedély megtagadva.\nEngedélyezze a kamera hozzáférést a beállításokban.';

  @override
  String get qr_cameraUnsupported =>
      'A kamera nem támogatott ezen az eszközön.';

  @override
  String get qr_noWebcam =>
      'No webcam found. Connect one, or scan a picture of the code.';

  @override
  String get qr_switchWebcam => 'Switch camera';

  @override
  String get qr_scanPicture => 'Scan a picture';

  @override
  String get qr_noCodeInPicture => 'No QR code found in that picture';

  @override
  String get qr_pictureOnly =>
      'Camera scanning isn\'t available on this computer. Open a picture or screenshot of the code instead.';

  @override
  String qr_cameraStartFailed(String details) {
    return 'A kamera indítása sikertelen.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'A képmodell letöltése sikertelen: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Elrejtés: a térkép elhagyásáig rejtve marad.';

  @override
  String get map_markerRemoveHint =>
      'Eltávolítás: a szűrőmenüből való visszaállításig rejtve marad.';

  @override
  String get map_markerRemoved => 'Jelölő eltávolítva';

  @override
  String get map_restoreRemovedMarkers => 'Eltávolított jelölők visszaállítása';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return '$count eltávolítva';
  }

  @override
  String map_markersRestored(int count) {
    return '$count jelölő visszaállítva';
  }

  @override
  String get map_setLocationConfirmTitle => 'Beállítja saját helyzetként?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'A csomópont ezt a pozíciót fogja hirdetni:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Helyzet beállítása';

  @override
  String get map_locationSetSuccess => 'A csomópont helyzete frissítve';

  @override
  String get map_locationSetFailed =>
      'Az eszköz nem erősítette meg az új helyzetet. Próbálja újra.';

  @override
  String map_poiClusterTitle(int count) {
    return '$count jelölő itt';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return '$count megosztott jelölő. Koppintson a listázáshoz.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Ön és $count jelölő';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Megosztott jelölő: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Hely frissítése';

  @override
  String get map_locationUpdated => 'Hely frissítve';

  @override
  String map_locationNotShared(String name) {
    return '$name helyadat nélkül válaszolt';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Nincs válasz tőle: $name';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return 'Nagyítás: $zoom';
  }

  @override
  String mapCache_sizeBytes(String size) {
    return '$size B';
  }

  @override
  String mapCache_sizeKilobytes(String size) {
    return '$size KB';
  }

  @override
  String mapCache_sizeMegabytes(String size) {
    return '$size MB';
  }

  @override
  String mapCache_sizeGigabytes(String size) {
    return '$size GB';
  }

  @override
  String mapCache_downloadCancelled(int count) {
    return 'A letöltés megszakítva. $count csempe gyorsítótárazva.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Túl nagy terület';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Ehhez a területhez $count csempe kell, ami meghaladja a $max korlátot. Válasszon kisebb területet, vagy csökkentse a maximális nagyítást.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Ez törli a beszélgetés összes üzenetét erről az eszközről. A művelet nem vonható vissza.';

  @override
  String get channels_clearChatConfirm =>
      'Ez törli a csatorna összes üzenetét erről az eszközről, a fogadott képekkel együtt. A művelet nem vonható vissza.';

  @override
  String get channels_timeNow => 'most';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutes p';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hours ó';
  }

  @override
  String channels_timeDays(int days) {
    return '$days n';
  }

  @override
  String channels_indexChip(int index) {
    return 'CH $index';
  }

  @override
  String get reaction_unknownSender => 'Ismeretlen';

  @override
  String get pathMap_noSelfGpsFix => 'A helyi csomópontnak nincs GPS-jelzése';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Nem sikerült elküldeni az útvonalkövetést: $error';
  }

  @override
  String get losErrorNoInternet =>
      'A magassági adatokhoz internetkapcsolat szükséges';

  @override
  String get losResultStale => 'Elavult: az antennamagasság megváltozott';

  @override
  String losSnrValue(String snr) {
    return '$snr dB';
  }

  @override
  String losFrequencyValue(String frequency) {
    return '$frequency MHz';
  }

  @override
  String losKFactorValue(String kFactor) {
    return 'k=$kFactor';
  }

  @override
  String get losEndpointA => 'A';

  @override
  String get losEndpointB => 'B';

  @override
  String get units_km => 'km';

  @override
  String get units_mi => 'mi';

  @override
  String get units_m => 'm';

  @override
  String get units_ft => 'ft';

  @override
  String get telemetry_loading => 'Telemetria betöltése…';

  @override
  String telemetry_axisValue(String x, String y, String z) {
    return 'X: $x, Y: $y, Z: $z';
  }

  @override
  String telemetry_colourValue(String red, String green, String blue) {
    return 'R: $red, G: $green, B: $blue';
  }

  @override
  String telemetry_altitudeValueFeet(String feet) {
    return '$feet ft';
  }

  @override
  String telemetry_distanceValueFeet(String feet) {
    return '$feet ft';
  }

  @override
  String get settings_notConnectedError =>
      'Nincs kapcsolat rádióval. Csatlakozzon, és próbálja újra.';

  @override
  String get settings_requiresConnection =>
      'A használathoz csatlakozzon egy rádióhoz';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Érvénytelen TX teljesítmény ($min – $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Kapcsolatbeállítások mentve';

  @override
  String get settings_batteryToggleHint =>
      'Koppintson a százalék és a feszültség közötti váltáshoz';

  @override
  String get settings_publicKeyCopyHint => 'Nyilvános kulcs másolása';

  @override
  String get settings_locationClearHelper =>
      'A helyzet törléséhez hagyja üresen mindkét mezőt.';

  @override
  String get settings_locationCleared => 'Helyzet eltávolítva';

  @override
  String get settings_regionFetchDiscovering => 'Közeli átjátszók keresése…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return '$current. átjátszó lekérdezése ($total közül)…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Még nem ismert egyetlen átjátszó sem. Adjon hozzá egy átjátszót kapcsolatként, vagy várja meg, amíg egy hirdet, majd próbálja újra.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Egyik közeli átjátszó sem válaszolt. Menjen közelebb egy átjátszóhoz, és próbálja újra.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Útválasztás';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Útválasztási beállítások visszaállítása alapértelmezettre';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'A szakasz útvonalbeállításainak visszaállítása az alapértelmezett értékekre';

  @override
  String get appSettings_routingResetToDefault =>
      'Útválasztási beállítások visszaállítva alapértelmezettre';

  @override
  String get appSettings_imageMessagesSection => 'Képüzenetek';

  @override
  String get appSettings_showApiKey => 'API-kulcs megjelenítése';

  @override
  String get appSettings_hideApiKey => 'API-kulcs elrejtése';

  @override
  String get translation_defaultModelName => 'Modell';

  @override
  String translation_downloadProgressBytes(String fileName, String current) {
    return '$fileName: $current MB';
  }

  @override
  String translation_downloadProgressTotal(
    String fileName,
    String current,
    String total,
    String percent,
  ) {
    return '$fileName: $current / $total MB ($percent%)';
  }

  @override
  String translation_downloadedModelDetails(String size, String source) {
    return '$size MB • $source';
  }

  @override
  String get repeater_radioDisconnected => 'A rádió lecsatlakozott';

  @override
  String get repeater_radioDisconnectedHint =>
      'Csatlakozzon újra a rádióhoz parancsok küldéséhez, frissítéshez vagy a módosítások mentéséhez.';

  @override
  String get repeater_cliSend => 'Parancs küldése';

  @override
  String get repeater_cliCopyTranscript => 'Átirat másolása';

  @override
  String get repeater_cliShareTranscript => 'Átirat megosztása';

  @override
  String get repeater_cliTranscriptCopied => 'Átirat másolva';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Törli a parancselőzményeket? A művelet nem vonható vissza.';

  @override
  String get repeater_cliCommandCopied => 'Command copied';

  @override
  String get repeater_cliSearchCommands => 'Parancsok keresése';

  @override
  String get repeater_cliNoMatchingCommands => 'Nincs egyező parancs';

  @override
  String get repeater_cliPaste => 'Paste';

  @override
  String get debugLog_clearConfirm =>
      'Törli az összes naplóbejegyzést? A művelet nem vonható vissza.';

  @override
  String get repeater_unsavedChangesTitle => 'Nem mentett módosítások';

  @override
  String get repeater_unsavedChangesMessage =>
      'Vannak módosítások, amelyek nincsenek elmentve az átjátszóra.';

  @override
  String get repeater_discardChanges => 'Elvetés';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: parancs elküldve. Az átjátszó nem válaszol erre a parancsra.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value érvénytelen';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'A privát kulcsnak pontosan $length hexadecimális karakterből kell állnia';
  }

  @override
  String get contacts_advertFailed => 'Nem sikerült elküldeni a hirdetést';

  @override
  String get contacts_manageGroups => 'Csoportok kezelése';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Kulcs előtagja: $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Csatlakozva:';

  @override
  String get usbChooseSerialPort => 'Soros port kiválasztása';

  @override
  String neighbors_durationSeconds(String seconds) {
    return '$seconds mp';
  }

  @override
  String neighbors_durationMinutes(int minutes, String seconds) {
    return '$minutes p $seconds mp';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours ó $minutes p';
  }

  @override
  String get networkMap_settingsSection => 'Hálózati térkép';

  @override
  String get networkMap_uploadTitle => 'Megosztom, amit a rádióm hall';

  @override
  String get networkMap_uploadExplanation =>
      'Ha ez be van kapcsolva és a rádió csatlakozik, az alkalmazás rövid összefoglalót küld a rádió által hallott csomagokról a MeshCore Open hálózati térképére, hogy mindenki lássa, milyen repeaterek léteznek és hogyan kapcsolódnak egymáshoz. Elküldi az egyes csomagok típusát, útvonalát, ugrásszámát, jelerősségét és méretét, valamint a repeaterek nevét és hozzávetőleges helyét a saját advertjeikből. Soha nem küld üzenetszöveget, azt, hogy ki kivel beszélget, csatornaneveket, a kapcsolataidat vagy a pontos helyzetedet: a helyek kb. 2 km-re kerekítettek, az alkalmazásod pedig naponta új véletlenszerű azonosítót kap.';

  @override
  String get networkMap_whatWeCollect => 'Mit gyűjtünk';

  @override
  String get networkMap_promptTitle => 'Segítesz a hálózati térkép építésében?';

  @override
  String get networkMap_promptBody =>
      'A NEXIS Mesh megoszthatja, amit a rádiód hall, a nyilvános hálózati térképpel a map.meshcoreopen.org oldalon, hogy mindenki lássa, milyen repeaterek léteznek és hogyan kapcsolódnak egymáshoz.\n\nSoha nem küld üzenetszöveget, azt, hogy ki kivel beszélget, csatornaneveket, a kapcsolataidat vagy a pontos helyzetedet. A helyek kb. 2 km-re kerekítettek.';

  @override
  String get networkMap_promptSettingsHint =>
      'Ezt bármikor módosíthatod: Beállítások → Alkalmazásbeállítások → Hálózati térkép.';

  @override
  String get networkMap_promptAccept => 'Megosztás';

  @override
  String get networkMap_promptDecline => 'Köszönöm, nem';

  @override
  String get networkMap_statusOff => 'Kikapcsolva. Semmi sem kerül elküldésre.';

  @override
  String get networkMap_statusWaiting =>
      'Bekapcsolva. Várakozás a rádiókapcsolatra.';

  @override
  String get networkMap_statusNothingSent =>
      'Bekapcsolva. Még nem ment el semmi.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Utoljára elküldve: $time. Ma $count csomag.';
  }

  @override
  String get networkMap_sourceLocal => 'Helyi';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Mindkettő';

  @override
  String get networkMap_sourceLocalHint => 'A rádiód által hallott csomópontok';

  @override
  String get networkMap_sourceOnlineHint =>
      'Ismétlők az online hálózati térképről';

  @override
  String get networkMap_sourceBothHint =>
      'A rádiód csomópontjai és az online hálózati térkép';

  @override
  String get networkMap_zoomInHint =>
      'Nagyíts rá az online hálózati térkép megtekintéséhez';

  @override
  String get networkMap_loadFailed =>
      'Nem sikerült betölteni az online hálózati térképet';

  @override
  String get networkMap_inYourContacts => 'A kapcsolataid között';

  @override
  String get networkMap_status => 'Állapot';

  @override
  String get networkMap_statusActive => 'Aktív az elmúlt órában';

  @override
  String get networkMap_statusRecent => 'Hallva az elmúlt napban';

  @override
  String get networkMap_statusStale => 'Mostanában nem hallható';

  @override
  String get networkMap_confirmed => 'Megerősítve';

  @override
  String get networkMap_singleSource => 'Egyetlen forrás, még nem megerősített';

  @override
  String get networkMap_reports => 'Jelentések';

  @override
  String get networkMap_locationEstimated =>
      'Hozzávetőleges hely, a hallók alapján becsülve';

  @override
  String get networkMap_locationAdvertised =>
      'Hozzávetőleges hely, a saját advertjéből';

  @override
  String get networkMap_heardByRadio => 'A rádiód hallja';

  @override
  String get networkMap_inYourArea => 'A közeledben';

  @override
  String get networkMap_farAway => 'Messze van. A kezelés nem éri el.';

  @override
  String get networkMap_addToContacts => 'Hozzáadás a kapcsolatokhoz';

  @override
  String get networkMap_manage => 'Kezelés';

  @override
  String get networkMap_addedToContacts => 'Hozzáadva a kapcsolatokhoz';

  @override
  String get networkMap_addFailed => 'Nem sikerült hozzáadni a kapcsolatokhoz';

  @override
  String get networkMap_unnamed => 'Névtelen repeater';

  @override
  String get mediaMesh_title => 'MediaMesh Settings';

  @override
  String get mediaMesh_settingsSubtitle =>
      'Photos and voice on a second frequency';

  @override
  String get mediaMesh_noFirmware =>
      'This radio\'s firmware has no MediaMesh (radio2). Use Wadamesh, or MeshCore firmware with radio2 and media routing.';

  @override
  String get mediaMesh_cantRun => 'This radio can\'t run MediaMesh.';

  @override
  String get mediaMesh_noMediaRouting =>
      'This firmware has radio2 but cannot route media to it yet. Saving with radio2 on will fail until the radio is updated.';

  @override
  String get mediaMesh_mode => 'radio2';

  @override
  String get mediaMesh_modeOff => 'Off';

  @override
  String get mediaMesh_modeListen => 'Listen';

  @override
  String get mediaMesh_modeListenSend => 'Listen + send';

  @override
  String get mediaMesh_modeHelp =>
      'Listen hears photos and voice sent on radio2 but never sends there. Listen + send also sends. The main mesh is always heard.';

  @override
  String get mediaMesh_sentOn => 'Sent on radio2';

  @override
  String get mediaMesh_photosVoice => 'Photos & voice';

  @override
  String get mediaMesh_everything => 'Everything';

  @override
  String get mediaMesh_custom => 'Custom';

  @override
  String get mediaMesh_photosVoiceHelp =>
      'Photos and voice clips go on radio2. Text, adverts and ACKs stay on the main mesh.';

  @override
  String get mediaMesh_everythingHelp =>
      'Messages go on both radios and media follows each contact or channel, so radio2-only nodes hear everything.';

  @override
  String get mediaMesh_customHelp =>
      'Set from the radio console. Saving keeps it, and keeps radio2 separate from the main mesh.';

  @override
  String get mediaMesh_frequency => 'radio2 frequency (MHz)';

  @override
  String get mediaMesh_frequencyRange =>
      'Enter a frequency between 150 and 960 MHz';

  @override
  String get mediaMesh_frequencyMain => 'Must differ from the main radio';

  @override
  String get mediaMesh_footer =>
      'Everyone sharing photos must use the same radio2 settings. The radio switches between both frequencies, so heavy media traffic costs some main-mesh reception.';

  @override
  String get mediaMesh_forceRoute =>
      'Send photos and voice through repeaters (for testing only)';

  @override
  String get mediaMesh_forceRouteHelp =>
      'Photos and voice you send in DMs, and those you download, go through the repeaters you pick, even when the other device is in direct range. The other device needs nothing set.';

  @override
  String mediaMesh_forceRouteOnVia(String route) {
    return 'On · via $route';
  }

  @override
  String mediaMesh_forceRouteOffVia(String route) {
    return 'Off · via $route';
  }

  @override
  String get mediaMesh_forceRouteChoose => 'Choose repeaters';

  @override
  String get mediaMesh_saved => 'radio2 settings saved';

  @override
  String get mediaMesh_turnedOff => 'MediaMesh off';

  @override
  String get mediaMesh_status => 'Right now';

  @override
  String mediaMesh_packets(int rxMain, int rxRadio2, int txMain, int txRadio2) {
    return 'Received $rxMain main, $rxRadio2 radio2 · Sent $txMain main, $txRadio2 radio2';
  }

  @override
  String mediaMesh_switchTime(int micros) {
    return 'Switch time $micros µs';
  }

  @override
  String get mediaMesh_switchMeasuring => 'Switch time: measuring';

  @override
  String mediaMesh_warning(String text) {
    return 'Warning: $text';
  }

  @override
  String get mediaMesh_temporary => 'Temporary radio2';

  @override
  String get mediaMesh_temporaryHelp =>
      'Try the profile above for a while without saving it. The saved radio2 comes back afterwards, or on a reboot.';

  @override
  String get mediaMesh_temp15 => '15 min';

  @override
  String get mediaMesh_temp60 => '1 hour';

  @override
  String get mediaMesh_temp120 => '2 hours';

  @override
  String get mediaMesh_tempStop => 'Stop';

  @override
  String mediaMesh_tempRunning(String frequency, int minutes) {
    return 'Running: $frequency MHz, $minutes min left';
  }

  @override
  String get mediaMesh_tempStarted => 'Temporary radio2 started';

  @override
  String get mediaMesh_tempStopped => 'Saved radio2 restored';

  @override
  String get mediaMesh_openConsole => 'Radio console';

  @override
  String get mediaMesh_openConsoleSubtitle =>
      'Schedules, tempradio, diagnostics';

  @override
  String get txRoute_menu => 'Send on…';

  @override
  String txRoute_title(String name) {
    return 'Send $name on';
  }

  @override
  String get txRoute_auto => 'Auto';

  @override
  String get txRoute_radio => 'Main only';

  @override
  String get txRoute_radio2 => 'radio2 only';

  @override
  String get txRoute_both => 'Both';

  @override
  String get txRoute_off => 'Don\'t send';

  @override
  String get txRoute_help =>
      'Auto follows the MediaMesh settings. Only sending changes; this radio still hears both.';

  @override
  String get txRoute_boundByName =>
      'This #r2- channel always uses radio2. Rename it to change that.';

  @override
  String get txRoute_unsupported =>
      'This radio\'s firmware can\'t choose a radio per contact or channel.';

  @override
  String get txRoute_radio2Unavailable =>
      'radio2 can\'t send right now (off or listen only).';

  @override
  String txRoute_active(String where) {
    return 'Next message goes on: $where';
  }

  @override
  String get txRoute_none => 'nothing';

  @override
  String get radioConsole_title => 'Radio console';

  @override
  String get radioImport_title => 'Import';

  @override
  String get radioImport_tile => 'Import from another app or firmware';

  @override
  String get radioImport_tileSubtitle =>
      'Identity, channels and contacts from a MeshCore app or Wadamesh (TAK) backup, MeshCore Open\'s contacts export, or Squatch Mesh\'s or MeshPunk\'s files from the SD card';

  @override
  String get radioImport_sourceBackup =>
      'MeshCore backup (MeshCore app, Wadamesh TAK, Squatch Mesh)';

  @override
  String get radioImport_sourceMeshCoreOne => 'MeshCore One backup';

  @override
  String get radioImport_sourceOpenContacts => 'MeshCore Open contacts';

  @override
  String get radioImport_sourceSquatch => 'Squatch Mesh files';

  @override
  String get radioImport_sourceMeshPunk => 'MeshPunk files';

  @override
  String radioImport_found(String source) {
    return 'Import: $source';
  }

  @override
  String get radioImport_identity => 'Identity (its key)';

  @override
  String radioImport_identityNamed(String name) {
    return 'Identity: $name';
  }

  @override
  String get radioImport_identityHelp =>
      'This radio becomes that node: the mesh and your contacts know it by that key. Needs firmware that allows key import.';

  @override
  String radioImport_channels(int count) {
    return '$count channels';
  }

  @override
  String get radioImport_channelsHelp =>
      'Set in the same slots; other slots stay as they are.';

  @override
  String radioImport_contacts(int count) {
    return '$count contacts';
  }

  @override
  String get radioImport_contactsHelp =>
      'Added, or updated if already here. Routes are found again as they talk.';

  @override
  String get radioImport_import => 'Import';

  @override
  String get radioImport_importing => 'Importing…';

  @override
  String get radioImport_notKnown =>
      'Not a file this can import. Pick a meshcore-backup.json, MeshCore Open\'s contacts export, or the files from Squatch Mesh\'s /inw or MeshPunk\'s /meshpunk folder.';

  @override
  String radioImport_tooLarge(String name) {
    return '$name is too large to import';
  }

  @override
  String get radioImport_notConnected => 'Connect to a radio first';

  @override
  String radioImport_failed(String error) {
    return 'Import failed: $error';
  }

  @override
  String get radioImport_doneIdentity => 'Identity imported.';

  @override
  String get radioImport_identityRefused =>
      'The radio refused the identity (its firmware may not allow key import).';

  @override
  String radioImport_doneCounts(int channels, int contacts) {
    return '$channels channels and $contacts contacts imported.';
  }

  @override
  String radioImport_contactsRefused(int count) {
    return '$count contacts the radio refused (is its contact list full?).';
  }

  @override
  String get radioConsole_hint => 'e.g. get radio2.status';

  @override
  String get radioConsole_send => 'Send';

  @override
  String get radioConsole_intro =>
      'Commands run on the connected radio. Try: get mediamesh, get radio2.status, get radio2.timing, set tempradio2 off, tempradio, normalradio, get radioat2, get tx.media.';

  @override
  String get radioConsole_noReply => '(no reply)';

  @override
  String get radioConsole_failed => 'No answer from the radio';

  @override
  String get channels_scannedPrivateChannel =>
      'That code is for a private channel, so it is filled in under Join a Private Channel.';

  @override
  String get appUpdate_title => 'App update';

  @override
  String get appUpdate_settingsTile => 'App updates';

  @override
  String appUpdate_installed(String version, int build) {
    return 'Installed: $version (build $build)';
  }

  @override
  String appUpdate_available(String version, int build) {
    return 'Update available: $version (build $build)';
  }

  @override
  String get appUpdate_upToDate => 'You have the latest build';

  @override
  String get appUpdate_checking => 'Checking for updates…';

  @override
  String get appUpdate_notChecked => 'Not checked yet';

  @override
  String get appUpdate_localBuild =>
      'This is a local build, so updates are only checked when you ask. Installing a published build may need the app uninstalled first.';

  @override
  String get appUpdate_checkNow => 'Check now';

  @override
  String get appUpdate_install => 'Download and install';

  @override
  String get appUpdate_downloading => 'Downloading…';

  @override
  String appUpdate_downloadingPercent(int percent) {
    return 'Downloading… $percent%';
  }

  @override
  String get appUpdate_earlier => 'Install an earlier version';

  @override
  String get appUpdate_earlierTitle => 'Install an earlier version';

  @override
  String get appUpdate_earlierLoading => 'Looking for earlier builds…';

  @override
  String get appUpdate_earlierNone =>
      'No earlier builds are kept yet. The last few builds are kept from now on.';

  @override
  String appUpdate_earlierFailed(String reason) {
    return 'Couldn\'t list earlier builds: $reason';
  }

  @override
  String appUpdate_earlierBuild(String version, int build) {
    return '$version (build $build)';
  }

  @override
  String appUpdate_earlierConfirm(int build, int current) {
    return 'Install build $build? It replaces build $current, the one you have now. Your messages and settings stay.';
  }

  @override
  String appUpdate_earlierAndroid(int build) {
    return 'Android can\'t install an older build over a newer one, so this takes a few steps:\n\n1. Back up first (Backup & Restore): uninstalling deletes the app\'s messages and settings.\n2. Build $build is saved to your Downloads.\n3. Uninstall NEXIS Mesh.\n4. Open the file from Downloads to install build $build, then restore your backup.';
  }

  @override
  String get appUpdate_earlierBackUp => 'Back up first';

  @override
  String get appUpdate_earlierSave => 'Save to Downloads';

  @override
  String appUpdate_earlierSaved(String file) {
    return 'Saved to Downloads as $file. Uninstall this app now, then open that file (in your Files app, under Downloads) to install it, and restore your backup.';
  }

  @override
  String get appUpdate_earlierUninstall => 'Uninstall now';

  @override
  String get appUpdate_earlierInstall => 'Install';

  @override
  String get appUpdate_installing => 'Opening the installer…';

  @override
  String get appUpdate_installerHint =>
      'Android asks you to confirm the install. Your messages and settings stay.';

  @override
  String get appUpdate_permissionNeeded =>
      'Android needs your permission for NEXIS Mesh to install updates. Turn on \"Allow from this source\", then come back and tap Download and install again.';

  @override
  String get appUpdate_openPermission => 'Open settings';

  @override
  String get appUpdate_debugSigned =>
      'This build is signed with a debug key, so Android will refuse to install it over the app you have. Uninstall first, or wait for a release-signed build.';

  @override
  String get appUpdate_changes => 'Recent changes';

  @override
  String get appUpdate_autoCheck => 'Check automatically';

  @override
  String get appUpdate_autoCheckHint =>
      'Every few hours, from the Latest build on GitHub';

  @override
  String appUpdate_checkFailed(String reason) {
    return 'Couldn\'t check for updates: $reason';
  }

  @override
  String appUpdate_installFailed(String reason) {
    return 'Update didn\'t install: $reason';
  }

  @override
  String get appUpdate_later => 'Later';

  @override
  String get appUpdate_view => 'Update';

  @override
  String get ar_chime => 'Chime as a teammate or report comes into view';

  @override
  String ar_downloading(String name) {
    return 'Downloading from $name...';
  }

  @override
  String get ar_title => 'AR view';

  @override
  String get ar_noPosition =>
      'Waiting for your position: labels appear once the phone has a GPS fix.';

  @override
  String ar_noCompass(String reason) {
    return 'The compass isn\'t available ($reason), so labels can\'t be placed.';
  }

  @override
  String ar_hounding(String name) {
    return 'Bloodhound: $name';
  }

  @override
  String get appUpdate_bannerTitle =>
      'A new version of NEXIS Mesh is ready';

  @override
  String appUpdate_bannerSubtitle(String version, int build) {
    return '$version (build $build)';
  }

  @override
  String get vox_receivedViaMediaMesh => 'Received via MediaMesh';

  @override
  String get vox_receivedViaMainMesh => 'Received via main mesh';

  @override
  String get vox_receivedViaBoth => 'Received via MediaMesh and main mesh';

  @override
  String get appUpdate_installerHintWindows =>
      'The installer runs by itself: NEXIS Mesh closes, updates and opens again. Your messages and settings stay.';

  @override
  String get appUpdate_installerHintMacos =>
      'The disk image opens. Drag NEXIS Mesh to Applications, replace the old one, then open it again. Your messages and settings stay.';

  @override
  String get appUpdate_installerHintLinux =>
      'The AppImage replaces itself and NEXIS Mesh restarts. Your messages and settings stay.';

  @override
  String get appUpdate_manualDownload =>
      'Updates install themselves only when you run the AppImage. Download the new build from GitHub.';

  @override
  String get appUpdate_noFileForPlatform =>
      'This build has no download for this computer yet. Check again later, or open the download page.';

  @override
  String get appUpdate_openDownloadPage => 'Open download page';

  @override
  String get rr2_hubTitle => 'MediaMesh (radio2)';

  @override
  String get rr2_hubSubtitle => 'Second frequency, bridging and live figures';

  @override
  String get rr2_title => 'MediaMesh';

  @override
  String get rr2_reload => 'Reload';

  @override
  String get rr2_asking => 'Asking the repeater…';

  @override
  String get rr2_loadFailed =>
      'The repeater didn\'t answer. Check that you\'re still logged in and in range.';

  @override
  String get rr2_noAnswer => 'No answer from the repeater';

  @override
  String rr2_refused(String reason) {
    return 'The repeater refused: $reason';
  }

  @override
  String rr2_applied(String reply) {
    return 'Applied: $reply';
  }

  @override
  String get rr2_turnedOff => 'radio2 turned off on the repeater';

  @override
  String get rr2_saved => 'Saved on the repeater';

  @override
  String get rr2_tempStarted => 'Temporary radio2 started';

  @override
  String get rr2_tempStopped =>
      'Temporary radio2 stopped; the saved radio2 is back';

  @override
  String get rr2_usbOnlyTitle => 'Needs USB';

  @override
  String get rr2_usbOnly =>
      'This repeater\'s firmware only takes radio2 changes over a USB cable. Bridging and replies can still be changed from here.';

  @override
  String get rr2_now => 'NOW';

  @override
  String get rr2_new => 'NEW';

  @override
  String get rr2_confirmTitle => 'Change radio2 on the repeater?';

  @override
  String get rr2_confirmOffTitle => 'Turn radio2 off?';

  @override
  String get rr2_confirmBody =>
      'The repeater answers first, then switches. If you reach it over radio2, you may lose contact until your radio uses the same settings.';

  @override
  String get rr2_confirmShared =>
      'Every node on this MediaMesh must use the same radio2 settings.';

  @override
  String get rr2_apply => 'Apply';

  @override
  String get rr2_turnOff => 'Turn off';

  @override
  String get rr2_unsupportedTitle => 'No radio2 on this repeater';

  @override
  String get rr2_unsupported =>
      'Its firmware doesn\'t know the radio2 commands. MediaMesh on a repeater needs MeshCore firmware with radio profiles (mikecarper/MeshCore).';

  @override
  String get rr2_unsupportedStock =>
      'It still forwards photos and voice heard on the main mesh, just never on radio2.';

  @override
  String get rr2_main => 'MAIN';

  @override
  String get rr2_linkBridged => 'BRIDGED';

  @override
  String get rr2_linkSeparate => 'SEPARATE';

  @override
  String get rr2_linkAuto => 'AUTO';

  @override
  String get rr2_chipOff => 'Off';

  @override
  String get rr2_chipListening => 'Listening on radio2';

  @override
  String get rr2_chipActive => 'Listening and sending';

  @override
  String rr2_chipTemp(int minutes) {
    return 'Temporary · $minutes min left';
  }

  @override
  String get rr2_chipPending => 'Change pending';

  @override
  String get rr2_liveSection => 'Live';

  @override
  String get rr2_refreshLive => 'Refresh live figures';

  @override
  String rr2_updatedSeconds(int seconds) {
    return '$seconds s ago';
  }

  @override
  String rr2_updatedMinutes(int minutes) {
    return '$minutes min ago';
  }

  @override
  String get rr2_noLive => 'No live figures from this repeater.';

  @override
  String get rr2_liveOff => 'radio2 is off, so there\'s nothing to count.';

  @override
  String get rr2_pending =>
      'A radio2 change is waiting for the repeater\'s reply to go out. It still uses the previous channel.';

  @override
  String get rr2_heardMain => 'Heard main';

  @override
  String get rr2_heardRadio2 => 'Heard radio2';

  @override
  String get rr2_sentMain => 'Sent main';

  @override
  String get rr2_sentRadio2 => 'Sent radio2';

  @override
  String rr2_heardShare(int percent) {
    return '$percent% of packets heard came in on radio2';
  }

  @override
  String get rr2_switchTime => 'Switch time';

  @override
  String get rr2_measuring => 'measuring';

  @override
  String get rr2_preambles => 'Preamble main / radio2 (symbols)';

  @override
  String get rr2_switches => 'Profile switches';

  @override
  String rr2_switchesErrors(int switches, int errors) {
    return '$switches ($errors failed)';
  }

  @override
  String get rr2_profileSection => 'radio2 profile';

  @override
  String get rr2_modeOffHelp => 'The repeater uses its main radio only.';

  @override
  String get rr2_modeRxHelp =>
      'The repeater also listens on radio2 but never sends there, unless replies are forced below.';

  @override
  String get rr2_modeRxtxHelp =>
      'The repeater listens and sends on radio2. Bridging below decides what crosses between the two.';

  @override
  String get rr2_frequency => 'Frequency';

  @override
  String get rr2_bw => 'Bandwidth';

  @override
  String get rr2_sf => 'SF';

  @override
  String get rr2_cr => 'CR';

  @override
  String rr2_faster(String times) {
    return 'About $times× faster on air than the main mesh';
  }

  @override
  String rr2_slower(String times) {
    return 'About $times× slower on air than the main mesh';
  }

  @override
  String get rr2_sameSpeed => 'About as fast on air as the main mesh';

  @override
  String get rr2_preambleAuto => 'Automatic preamble';

  @override
  String get rr2_preambleAutoHelp =>
      'Recommended. The repeater measures its switch time and picks the preamble.';

  @override
  String get rr2_preamble => 'Preamble';

  @override
  String get rr2_symbols => 'symbols';

  @override
  String get rr2_preambleRange => '8 to 512 symbols';

  @override
  String get rr2_sharedNote =>
      'The radio switches between both frequencies, so heavy radio2 traffic costs some main-mesh reception.';

  @override
  String get rr2_reset => 'Reset';

  @override
  String get rr2_applyToRepeater => 'Apply';

  @override
  String get rr2_crossSection => 'Bridging';

  @override
  String get rr2_crossOn => 'Bridge both ways';

  @override
  String get rr2_crossOnHelp =>
      'Forward what it hears on either radio onto the other.';

  @override
  String get rr2_crossAuto => 'Automatic';

  @override
  String get rr2_crossAutoHelp =>
      'Bridge the saved radio2; keep a temporary radio2 separate. The default.';

  @override
  String get rr2_crossOff => 'Keep separate';

  @override
  String get rr2_crossOffHelp => 'Each radio only forwards its own traffic.';

  @override
  String get rr2_notReported => 'This repeater doesn\'t report bridging.';

  @override
  String get rr2_replySection => 'Replies to admins';

  @override
  String get rr2_replyBoth => 'Both radios';

  @override
  String get rr2_replyBothHelp =>
      'Logins, CLI answers and ACKs go out on the main radio and radio2. The default.';

  @override
  String get rr2_replyMain => 'Main radio only';

  @override
  String get rr2_replyMainHelp => 'Keeps radio2 for media.';

  @override
  String get rr2_replyRadio2 => 'radio2 only';

  @override
  String get rr2_replyRadio2Help =>
      'No copy on the main radio. Only if you always admin it over radio2.';

  @override
  String get rr2_replyAuto => 'Follow bridging';

  @override
  String get rr2_replyAutoHelp => 'Replies follow the bridging setting above.';

  @override
  String get rr2_replyMissing => 'This firmware has no reply setting.';

  @override
  String get rr2_force => 'Also on a listen-only radio2';

  @override
  String get rr2_forceHelp =>
      'Lets replies go out on radio2 while it is set to Listen.';

  @override
  String get rr2_replyUnavailable =>
      'radio2 can\'t send right now, so these replies only go out on the main radio.';

  @override
  String get rr2_tempSection => 'Temporary radio2';

  @override
  String get rr2_tempHelp =>
      'Run the profile above for a while without saving it, for example to meet another group. The saved radio2 comes back afterwards, or on a reboot.';

  @override
  String get rr2_tempUses => 'USES';

  @override
  String rr2_tempRunning(String frequency) {
    return 'Temporary radio2 on $frequency MHz';
  }

  @override
  String get rr2_tempStop => 'Stop';

  @override
  String rr2_minutes(int minutes) {
    return '$minutes min';
  }

  @override
  String rr2_hours(int hours) {
    return '$hours h';
  }

  @override
  String rr2_hoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String rr2_left(String time) {
    return '$time left';
  }

  @override
  String get rr2_cli => 'Command line';

  @override
  String get rr2_cliSubtitle => 'Schedules, timing and every radio2 command';

  @override
  String get rr2_cliSection => 'MediaMesh (radio2)';

  @override
  String get rr2_cliNote =>
      'Needs repeater firmware with radio profiles. A remote radio2 change takes effect after the reply goes out.';

  @override
  String get rr2_cliGetRadio2 => 'Show the second radio profile';

  @override
  String get rr2_cliSetRadio2 =>
      'Set radio2: MHz, kHz, SF, CR, listen or listen+send';

  @override
  String get rr2_cliRadio2Off => 'Turn radio2 off';

  @override
  String get rr2_cliStatus => 'Packet counts, switch time and warnings';

  @override
  String get rr2_cliGetCross => 'Show bridging between the two radios';

  @override
  String get rr2_cliSetCross =>
      'Bridging: auto, on (both ways) or off (separate)';

  @override
  String get rr2_cliGetReply => 'Show where the repeater\'s replies go';

  @override
  String get rr2_cliSetReply =>
      'Where replies go; force allows a listen-only radio2';

  @override
  String get rr2_cliGetTemp => 'Show a running temporary radio2';

  @override
  String get rr2_cliSetTemp => 'Use other radio2 settings for some minutes';

  @override
  String get rr2_cliTempOff => 'End the temporary radio2';

  @override
  String get rr2_cliTiming => 'Preamble and switch timing details';

  @override
  String get settings_aboutRadioFirmware => 'Radio firmware';

  @override
  String get settings_aboutRadioNotConnected => 'No radio connected';

  @override
  String settings_aboutRadioFirmwareOn(String firmware, String board) {
    return '$firmware on $board';
  }

  @override
  String settings_aboutRadioBuild(String date) {
    return 'Built $date';
  }

  @override
  String settings_aboutRadioBoard(String board) {
    return 'Board: $board';
  }

  @override
  String settings_aboutRadioProtocol(int code) {
    return 'Companion protocol v$code';
  }

  @override
  String startup_stalled(String steps) {
    return 'Startup skipped a step that didn\'t finish: $steps. The app may be missing something until it restarts.';
  }

  @override
  String get mediaMesh_shareMain => 'Share with main-mesh nodes';

  @override
  String get mediaMesh_shareMainOff =>
      'Off: photo and voice requests and answers stay on radio2, so nodes without it can\'t swap them with you.';

  @override
  String get mediaMesh_shareMainOn =>
      'On: requests go out on both radios, and a photo or clip asked for on the main mesh is answered there.';

  @override
  String get mediaMesh_preset => 'Preset';

  @override
  String get mediaMesh_presetFast => '250 kHz · fast';

  @override
  String get mediaMesh_presetRange => '125 kHz · range';

  @override
  String mediaMesh_radio2Answer(String answer) {
    return 'Asked \"get radio2\", the radio gave $answer. Close this and try again; if it keeps happening, share the App Debug Log.';
  }

  @override
  String get mediaMesh_presetHelp =>
      'MediaMesh sends photos and voice at 250 kHz, SF7, CR 4/5. Every radio on MediaMesh must use the same settings.';

  @override
  String mediaMesh_conflictsWith(String name) {
    return 'Conflicts with $name';
  }

  @override
  String get mediaMesh_phoneSection => 'Photos and voice on this phone';

  @override
  String get mediaMesh_phoneSectionHelp =>
      'These change as soon as you tap them, with or without a radio connected. Save is only for the radio2 settings above.';

  @override
  String get mediaMesh_radioSection => 'radio2 on your radio';

  @override
  String get mediaMesh_connectForRadio2 => 'Connect a radio to set radio2.';

  @override
  String get mediaMesh_diagnostics => 'Diagnostics and tests';

  @override
  String get mediaMesh_diagnosticsSubtitle =>
      'The transfer log, link test and transfer test.';

  @override
  String get mediaMeshNearby_heardNow => 'MediaMesh nearby: heard just now';

  @override
  String mediaMeshNearby_heardAgo(int minutes) {
    return 'MediaMesh nearby: heard $minutes min ago';
  }

  @override
  String get mediaMeshNearby_listening =>
      'Listening for a MediaMesh: none heard in the last 2 hours';

  @override
  String get mediaMeshNearby_off =>
      'MediaMesh is off on this radio. Tap to set it up.';

  @override
  String get mediaMesh_mapping => 'Mapping';

  @override
  String get mediaMesh_autoplay => 'Autoplay';

  @override
  String get mediaMesh_speedRouting => 'Speed & Routing';

  @override
  String get mediaMesh_voiceQuality => 'Voice Quality';

  @override
  String get mediaMesh_tools => 'Tools';

  @override
  String get mediaMesh_saveRadio2 => 'Save radio2';

  @override
  String get mediaMesh_unsavedMessage =>
      'Your radio2 changes haven\'t been saved to the radio.';

  @override
  String get mapHighlight_title => 'Highlight new map points';

  @override
  String get mapHighlight_help =>
      'A teammate, pin, report or watched-channel point that appears on the map flashes with a ring for this long.';

  @override
  String get mapHighlight_off => 'Off';

  @override
  String mapHighlight_minutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get mediaMesh_modeOn => 'On';

  @override
  String get mediaMesh_modeOnHelp =>
      'On listens and sends on radio2 (MediaMesh). The main mesh is always heard.';

  @override
  String get mediaMesh_listenOnlyNote =>
      'Set to listen only (from the console): it hears radio2 but never sends there. Tap On to send too.';

  @override
  String get sound_title => 'Sound link';

  @override
  String get sound_settingsSubtitle =>
      'Messages and share links over sound, Wavest-compatible';

  @override
  String get sound_unavailable => 'This build has no sound link.';

  @override
  String get sound_intro =>
      'Sends short messages as tones from the speaker and hears them on the microphone (ggwave), in the same format as Wavest (bennjordan.github.io/Wavest), so a T-Deck, another phone or a Wavest page in a browser can join in. A message is a few seconds of sound, up to about 120 characters.';

  @override
  String get sound_settings => 'Callsign, passkey and sound';

  @override
  String get sound_callsign => 'Callsign';

  @override
  String get sound_passkey => 'Passkey (optional)';

  @override
  String get sound_passkeyHelp =>
      'Encrypts what you send and opens what others send with the same passkey, as Wavest does (AES-GCM). It keeps a chat from bystanders; it is not the mesh\'s own encryption.';

  @override
  String get sound_mode => 'Sound';

  @override
  String get sound_volume => 'Volume';

  @override
  String get sound_modeAudibleNormal => 'Audible: normal (most robust)';

  @override
  String get sound_modeAudibleFast => 'Audible: fast (Wavest\'s default)';

  @override
  String get sound_modeAudibleFastest => 'Audible: fastest';

  @override
  String get sound_modeUltraNormal => 'Ultrasound: normal (phones only)';

  @override
  String get sound_modeUltraFast => 'Ultrasound: fast (phones only)';

  @override
  String get sound_modeUltraFastest => 'Ultrasound: fastest (phones only)';

  @override
  String get sound_bridge => 'Bridge to a channel';

  @override
  String get sound_bridgeOff => 'Off';

  @override
  String get sound_bridgeChannel => 'Channel';

  @override
  String get sound_bridgePlay => 'Play this channel\'s new messages as sound';

  @override
  String get sound_bridgeHelp =>
      'What is heard is posted to the channel as \"[Wavest] callsign: text\". With this on, the channel\'s new messages are played too, so people nearby without a radio can follow and reply.';

  @override
  String get sound_shareContact => 'Play my contact';

  @override
  String get sound_shareChannel => 'Play a channel';

  @override
  String get sound_messageHint => 'Message to play';

  @override
  String get sound_send => 'Play';

  @override
  String get sound_tooLong =>
      'Too long for one sound message. Shorten it (a passkey makes it longer).';

  @override
  String get sound_listen => 'Listen for it by sound';

  @override
  String get sound_listening => 'Listening…';

  @override
  String get sound_listeningHelp =>
      'Hold this phone near the other device and play the contact or channel there (Play by sound).';

  @override
  String get sound_notListening =>
      'Turn on listening (top right) to hear messages.';

  @override
  String sound_heardOther(String text) {
    return 'Heard something else: $text';
  }

  @override
  String get sound_heardRaw => 'Heard';

  @override
  String get sound_locked => 'Encrypted: set the same passkey to read it';

  @override
  String get sound_linkHint =>
      'A share link. Add it from Contacts or Channels: Scan, then Listen.';

  @override
  String get sound_playByShare => 'Play by sound';

  @override
  String get sound_playing => 'Playing…';

  @override
  String get sound_playByShareHelp =>
      'For a T-Deck or another phone: they listen (Scan, then Listen) while this plays.';

  @override
  String sound_playFailed(String error) {
    return 'Couldn\'t play it: $error';
  }

  @override
  String get otpCheck_title => 'Check code';

  @override
  String get otpCheck_subtitle =>
      'The same code on both devices means the same pad. Read it out, or play it by sound; it reveals nothing about the pad.';

  @override
  String get otpCheck_play => 'Play the check code';

  @override
  String get otpCheck_listen => 'Listen for a check code';

  @override
  String get otpCheck_same => 'Same pad on both devices.';

  @override
  String get otpCheck_different =>
      'Different pad bytes. Share the pad again before using it.';

  @override
  String otpCheck_differentLength(int theirs, int mine) {
    return 'Different pad: theirs is $theirs bytes, this one $mine. Share it again before using it.';
  }

  @override
  String get otpCheck_heard => 'Pad check';

  @override
  String otpCheck_matches(String name) {
    return 'Same pad as $name.';
  }

  @override
  String get otpCheck_noMatch => 'No pad here matches this check code.';

  @override
  String get otpCheck_locked => 'Unlock OTP to compare this check code.';

  @override
  String get road_directions => 'Directions';

  @override
  String road_directionsTo(String target) {
    return 'Directions to $target';
  }

  @override
  String get road_drive => 'Drive';

  @override
  String get road_walk => 'Walk';

  @override
  String get road_bike => 'Bike';

  @override
  String get road_help =>
      'Turn-by-turn along roads and paths, from OpenStreetMap. Needs the internet; Bloodhound keeps range and bearing without it. It finds a new route if you leave this one or your teammate moves.';

  @override
  String get road_server => 'Routing server (Valhalla)';

  @override
  String get road_serverHelp =>
      'Empty: the public FOSSGIS server, for light use. Put your own Valhalla server here for a team.';

  @override
  String get road_finding => 'Finding a route...';

  @override
  String road_then(String distance) {
    return 'In $distance';
  }

  @override
  String road_left(String distance, String time) {
    return '$distance · $time to go';
  }

  @override
  String get road_arrived => 'You have arrived';

  @override
  String get road_share => 'Share with team';

  @override
  String get road_shared =>
      'Route shared with the team: phones and standalone radios can follow it';

  @override
  String get road_stop => 'Stop directions';

  @override
  String get road_retry => 'Try again';

  @override
  String get road_turnSlightLeft => 'Slight left';

  @override
  String get road_turnLeft => 'Turn left';

  @override
  String get road_turnSharpLeft => 'Sharp left';

  @override
  String get road_turnSlightRight => 'Slight right';

  @override
  String get road_turnRight => 'Turn right';

  @override
  String get road_turnSharpRight => 'Sharp right';

  @override
  String get road_uTurn => 'U-turn';

  @override
  String road_turnIn(String turn, String distance, String left) {
    return '$turn in $distance · $left left';
  }

  @override
  String road_arriveIn(String distance) {
    return 'Arrive in $distance';
  }

  @override
  String get hound_title => 'Bloodhound';

  @override
  String get hound_help =>
      'Live range and bearing to a target, and directions to it.';

  @override
  String get hound_teammates => 'Teammates';

  @override
  String get hound_nodes => 'Nodes with a position (nearest first)';

  @override
  String get hound_watched => 'Watched reports on the map';

  @override
  String get hound_mapCentre => 'Centre of the map';

  @override
  String get hound_noTeammates => 'No teammates heard yet';

  @override
  String get hound_noNodes => 'No nodes with a position yet';

  @override
  String hound_away(String distance) {
    return '$distance away';
  }

  @override
  String road_sayIn(String distance, String what) {
    return 'In $distance, $what';
  }

  @override
  String road_sayMeters(String n) {
    return '$n meters';
  }

  @override
  String road_sayKilometers(String n) {
    return '$n kilometers';
  }

  @override
  String get road_sayTurnLeft => 'Turn left';

  @override
  String get road_sayTurnRight => 'Turn right';

  @override
  String get road_sayBearLeft => 'Bear left';

  @override
  String get road_sayBearRight => 'Bear right';

  @override
  String get road_saySharpLeft => 'Turn sharp left';

  @override
  String get road_saySharpRight => 'Turn sharp right';

  @override
  String get road_sayUTurn => 'Make a U-turn';

  @override
  String get road_sayArrived => 'You have arrived.';

  @override
  String get road_sayRerouting => 'Rerouting.';

  @override
  String get road_voiceOn => 'Spoken directions on';

  @override
  String get road_voiceOff => 'Spoken directions off';

  @override
  String get mediaMesh_find => 'Find MediaMesh';

  @override
  String get mediaMesh_findHelp =>
      'Asks the repeaters in range which radio2 profile they run, like Discover Repeaters. If none can say, radio2 listens on the 250 kHz preset for about 10 seconds instead.';

  @override
  String mediaMesh_findListening(String preset, int step) {
    return 'Listening on $preset ($step/2)…';
  }

  @override
  String mediaMesh_findListeningOn(String preset) {
    return 'Listening on $preset…';
  }

  @override
  String mediaMesh_findFound(String preset, int count) {
    return 'MediaMesh found on $preset: $count packets heard on radio2. Use this preset?';
  }

  @override
  String mediaMesh_findNone(String frequency) {
    return 'No MediaMesh answered on 250 kHz at $frequency MHz.';
  }

  @override
  String get mediaMesh_findNoneOnRadio2 =>
      'Repeaters nearby answered on the main mesh, but none on radio2.';

  @override
  String get mediaMesh_findNoRepeaters =>
      'No repeaters answered at all: out of range, or asked too often. Repeaters answer at most four times in two minutes, so try again shortly.';

  @override
  String get mediaMesh_findUse => 'Use it';

  @override
  String get walkie_title => 'Walkie-talkie';

  @override
  String get walkie_tooltip => 'Walkie-talkie (push to talk)';

  @override
  String get walkie_holdToTalk => 'Hold to talk';

  @override
  String get walkie_onAir => 'On air';

  @override
  String get walkie_releaseToSend => 'Let go to finish';

  @override
  String get walkie_starting => 'Starting…';

  @override
  String get walkie_finishing => 'Finishing…';

  @override
  String get walkie_clear => 'Channel clear';

  @override
  String get walkie_someoneTalking => 'Someone is talking';

  @override
  String walkie_nameTalking(String name) {
    return '$name is talking';
  }

  @override
  String walkie_lastTalk(String name) {
    return 'Last talk: $name';
  }

  @override
  String get walkie_reach => 'Reach';

  @override
  String get walkie_viaRepeaters => 'Repeaters';

  @override
  String get walkie_direct => 'Direct';

  @override
  String get walkie_repeatersHelp =>
      'Through repeaters: reaches the whole MediaMesh, with about 2–3 seconds of delay.';

  @override
  String get walkie_directHelp =>
      'Radio to radio: only radios in range hear it. A little faster, and no repeater traffic.';

  @override
  String get walkie_listenLive => 'Play this channel\'s talks live';

  @override
  String get walkie_listenLiveHelp =>
      'Off mutes this channel: its talks wait in the chat as voice messages.';

  @override
  String walkie_footer(int seconds) {
    return 'Up to $seconds seconds a talk. Talks go out on MediaMesh only, and each one is saved in the chat as a voice message. On a computer, hold Space to talk.';
  }

  @override
  String get drones_title => 'Drone detector';

  @override
  String get drones_chip => 'Drones';

  @override
  String get drones_listen => 'Listen for drones';

  @override
  String get drones_listenHelp =>
      'Hears drones that broadcast Remote ID over Bluetooth: their ID, position, height, speed and where the operator is. Drones without Remote ID aren\'t detected.';

  @override
  String get drones_scanning => 'Listening';

  @override
  String get drones_paused => 'Paused while the app searches for radios';

  @override
  String get drones_none => 'No drones heard yet.';

  @override
  String get drones_noPosition => 'no position yet';

  @override
  String get drones_stale => 'not heard for a minute';

  @override
  String get drones_type => 'Type';

  @override
  String get drones_height => 'Height';

  @override
  String get drones_altitude => 'Altitude';

  @override
  String get drones_speed => 'Speed';

  @override
  String get drones_heading => 'Heading';

  @override
  String get drones_operator => 'Operator';

  @override
  String get drones_operatorId => 'Operator ID';

  @override
  String get drones_description => 'Description';

  @override
  String get drones_signal => 'Signal';

  @override
  String get drones_lastHeard => 'Last heard';

  @override
  String get drones_showOnMap => 'Show on map';

  @override
  String get drones_post => 'Post to the alert channel';

  @override
  String get drones_posted => 'Posted';

  @override
  String get drones_alertChannel => 'Alert channel';

  @override
  String get drones_noChannel => 'None';

  @override
  String get drones_share => 'Post drones there';

  @override
  String get drones_shareHelp =>
      'Each drone at most once a minute, and again after it moves 200 m. Never on Public. Others watching the channel see them on their map, with the operator.';

  @override
  String get drones_sound => 'Sound when a new drone appears';

  @override
  String get drones_clear => 'Clear the list';

  @override
  String drones_counts(int heard, int posted) {
    return '$heard broadcasts heard · $posted posted';
  }

  @override
  String drones_secondsAgo(int n) {
    return '$n s ago';
  }

  @override
  String drones_minutesAgo(int n) {
    return '$n min ago';
  }

  @override
  String get mediaMesh_findAsking => 'Asking repeaters nearby…';

  @override
  String mediaMesh_findReported(int count, int total, String profile) {
    return '$count of $total repeaters nearby run radio2 on $profile.';
  }

  @override
  String get mediaMesh_findReportedNone =>
      'Repeaters nearby answered, but none has radio2 on.';

  @override
  String get mediaMesh_findRadio2Off => 'radio2 off';

  @override
  String get mediaMesh_findNotSaid => 'didn\'t say';

  @override
  String get mediaMesh_findListenOnly => 'listen only';

  @override
  String get mediaMesh_findTemporary => 'temporary';

  @override
  String drones_joinDefault(String channel) {
    return 'Join $channel';
  }

  @override
  String drones_notJoined(String channel) {
    return '$channel (not joined)';
  }

  @override
  String get walkie_liveAll => 'Play talks live';

  @override
  String get walkie_liveAllHelp =>
      'Talks on any channel play as they arrive, while the app is running, walkie-talkie open or not.';

  @override
  String get coverage_title => 'Coverage map';

  @override
  String get coverage_record => 'Map MediaMesh coverage';

  @override
  String get coverage_recordHelp =>
      'As you move, asks the MediaMesh repeaters in range every 150 m and marks the map with how well MediaMesh reaches there.';

  @override
  String get coverage_asking => 'Asking the MediaMesh repeaters…';

  @override
  String get coverage_show => 'Show on the map';

  @override
  String coverage_points(int count) {
    return '$count points';
  }

  @override
  String get coverage_shareReceipts => 'Share delivery receipts';

  @override
  String get coverage_shareReceiptsHelp =>
      'For each photo, video or voice clip this phone receives, tells the analyzer above its ID, how many pieces came and whether it was whole, signed by your radio, so it can show whether MediaMesh delivers. Never what was in it, who sent it, or where you were. On unless you switch it off; off, nothing leaves your phone.';

  @override
  String coverage_receiptsSent(int count) {
    return 'Receipts sent: $count';
  }

  @override
  String coverage_receiptsWaiting(int count) {
    return 'Receipts waiting to send: $count';
  }

  @override
  String get coverage_receiptsRemove => 'Remove my receipts from the analyzer';

  @override
  String coverage_receiptsRemoveConfirm(String analyzer) {
    return 'Remove every delivery receipt this radio sent to $analyzer? Sharing receipts switches off.';
  }

  @override
  String coverage_receiptsRemoved(int count) {
    return 'Receipts removed: $count';
  }

  @override
  String get coverage_good => 'Good';

  @override
  String get coverage_marginal => 'Marginal';

  @override
  String get coverage_out => 'Out';

  @override
  String get coverage_pointTitle => 'MediaMesh coverage here';

  @override
  String coverage_pointWhen(String when) {
    return 'Measured $when';
  }

  @override
  String get coverage_pointNone => 'No MediaMesh repeater answered here.';

  @override
  String coverage_pointRepeaters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count MediaMesh repeaters heard',
      one: '1 MediaMesh repeater heard',
    );
    return '$_temp0';
  }

  @override
  String coverage_pointMargin(String margin) {
    return '$margin dB to spare on radio2';
  }

  @override
  String coverage_pointSnr(String heard, String theirs) {
    return 'SNR $heard dB heard here, $theirs dB at the repeater';
  }

  @override
  String get coverage_pointHelp =>
      'SNR is measured on the main mesh, both ways. To spare: radio2\'s estimated margin over what it can decode, after its wider bandwidth.';

  @override
  String get coverage_none => 'None';

  @override
  String get coverage_help =>
      'Only repeaters with MediaMesh (radio2 on) count. Good: 5 dB or more to spare on radio2; Marginal: 0–5 dB; Out: heard, but radio2 wouldn\'t reach; None: no MediaMesh repeater answered.';

  @override
  String get coverage_export => 'Export (GeoJSON)';

  @override
  String get coverage_clear => 'Clear';

  @override
  String get teamSetup_noTeam => 'Pick a team channel first';

  @override
  String get teamSetup_share => 'Share team setup';

  @override
  String get teamSetup_shareTitle => 'Share this team';

  @override
  String teamSetup_playingPart(int part, int parts) {
    return 'Playing part $part of $parts…';
  }

  @override
  String teamSetup_soundHelp(int parts) {
    return 'For a standalone without a camera: Sound link hears it, in $parts part(s) of a few seconds each.';
  }

  @override
  String get teamSetup_shareWarning =>
      'Anyone who scans or hears this can join your team channel and see your positions.';

  @override
  String teamSetup_teamChannel(String name) {
    return 'Team channel: $name';
  }

  @override
  String get teamSetup_teamChannelHelp =>
      'Added if this radio hasn\'t it, and team mode turned on with it.';

  @override
  String teamSetup_watch(String names) {
    return 'Watch: $names';
  }

  @override
  String get teamSetup_watchHelp =>
      'Added if needed, and their reports shown on the map.';

  @override
  String teamSetup_mediaMesh(String profile) {
    return 'MediaMesh: $profile';
  }

  @override
  String get teamSetup_mediaMeshHelp =>
      'This radio\'s radio2 set to the team\'s MediaMesh, for photos, voice and push-to-talk.';

  @override
  String get teamSetup_joinTitle => 'Join a team';

  @override
  String get teamSetup_join => 'Join';

  @override
  String get teamSetup_notATeam => 'That isn\'t a team setup code';

  @override
  String get teamSetup_scanHelp =>
      'Scan the team code on a teammate\'s phone or standalone';

  @override
  String get teamSetup_listenHelp => 'Waiting for the team setup to be played…';

  @override
  String teamSetup_heardParts(int got, int total) {
    return 'Heard $got of $total parts…';
  }

  @override
  String get teamSetup_notConnected => 'Connect to your radio first';

  @override
  String teamSetup_noSlot(String name) {
    return 'No free channel slot for $name';
  }

  @override
  String get teamSetup_noMediaMesh => 'This radio has no MediaMesh (radio2)';

  @override
  String teamSetup_joined(String name) {
    return 'Joined $name';
  }

  @override
  String get appSettings_redLight => 'Red light (night vision)';

  @override
  String get appSettings_redLightHelp =>
      'Everything in dim red, the map and photos too, to keep your eyes used to the dark.';

  @override
  String get quickReply_copy => 'Copy';

  @override
  String get quickReply_onMyWay => 'On my way';

  @override
  String get quickReply_eta => 'ETA…';

  @override
  String quickReply_etaMin(int minutes) {
    return 'ETA $minutes min';
  }

  @override
  String get quickReply_etaPick => 'How long until you\'re there?';

  @override
  String get quickReply_cantHelp => 'Can\'t help';

  @override
  String get quickReply_seenIt => 'Seen it';

  @override
  String get quickReply_needBackup => 'Need backup';

  @override
  String get quickReply_allClear => 'All clear';

  @override
  String get quickReply_you => 'You';

  @override
  String get quickReply_now => 'now';

  @override
  String get quickReply_answers => 'Answers';

  @override
  String get quickReply_answerAlert => 'Answer (also acknowledges)';

  @override
  String quickReply_summary(int count, String who) {
    return '$count answered: $who';
  }

  @override
  String get reach_title => 'Who got it';

  @override
  String get reach_action => 'Who got it (map)';

  @override
  String get reach_noPosition =>
      'This radio has no position, so there\'s nothing to draw from. The lists below still show who got it.';

  @override
  String reach_summary(int repeaters, int teammates) {
    return '$repeaters repeaters re-sent it · $teammates teammates heard it';
  }

  @override
  String get reach_noRepeats =>
      'No repeater has been heard re-sending it yet. Echoes show up here as they come in.';

  @override
  String get reach_direct => 'Heard you directly';

  @override
  String reach_hops(int hops) {
    return '$hops hops out';
  }

  @override
  String get reach_noLocation => 'location unknown';

  @override
  String get reach_teammates => 'Teammates';

  @override
  String reach_heardAgo(String ago) {
    return 'Heard it · $ago';
  }

  @override
  String get reach_notYet => 'Not heard yet';

  @override
  String get reach_teamHelp =>
      'Teammates say what they heard in their next position beacon, usually within a minute. Older app and firmware versions don\'t, so they stay \"Not heard yet\".';

  @override
  String get reach_now => 'just now';

  @override
  String get holidayGreeting_halloween =>
      'Boldog Halloweent|Boldog Halloween|Boldog Halloweent kívánok|Vidám Halloweent|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Boldog hálaadást|Boldog hálaadás napot|Boldog Thanksgivinget|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Boldog karácsonyt|Kellemes karácsonyi ünnepeket|Kellemes ünnepeket|Áldott karácsonyt|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Boldog új évet|Boldog újévet|Boldog új esztendőt|BÚÉK|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Régebbi üzenetek betöltése';

  @override
  String get messageFilter_title => 'Üzenetszűrő';

  @override
  String get messageFilter_settingsSubtitle =>
      'Spam és ismétlődő üzenetek elrejtése';

  @override
  String get messageFilter_enabled => 'Üzenetek szűrése';

  @override
  String get messageFilter_enabledSubtitle => 'A csatornaüzenetekre vonatkozik';

  @override
  String get messageFilter_displayTitle => 'Szűrt üzenetek';

  @override
  String get messageFilter_displayPlaceholder => 'Kis helyőrző megjelenítése';

  @override
  String get messageFilter_displayHide => 'Teljes elrejtés';

  @override
  String get messageFilter_displayHideHelp =>
      'Az elrejtett üzenetek a Szűrt üzenetek listában megmaradnak.';

  @override
  String get messageFilter_rulesSection => 'Az Ön szabályai';

  @override
  String get messageFilter_rulesEmpty =>
      'Még nincs szabály. Adjon hozzá egy szót, kifejezést vagy feladónevet, hogy elrejtse a rá illő üzeneteket.';

  @override
  String get messageFilter_addRule => 'Szabály hozzáadása';

  @override
  String get messageFilter_editRule => 'Szabály szerkesztése';

  @override
  String get messageFilter_rulePattern => 'Szó, kifejezés vagy név';

  @override
  String get messageFilter_rulePatternHint => 'pl. meshos';

  @override
  String get messageFilter_ruleWhere => 'Keresés ebben';

  @override
  String get messageFilter_ruleFieldText => 'Üzenet szövege';

  @override
  String get messageFilter_ruleFieldSender => 'Feladó neve';

  @override
  String get messageFilter_ruleFieldBoth => 'Mindkettő';

  @override
  String get messageFilter_ruleMatch => 'Egyezés';

  @override
  String get messageFilter_ruleMatchContains => 'Tartalmazza';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Egész szó';

  @override
  String get messageFilter_ruleMatchExact => 'Pontos';

  @override
  String get messageFilter_ruleDeleted => 'Szabály törölve';

  @override
  String get messageFilter_ruleSaved => 'Szabály mentve';

  @override
  String get messageFilter_automaticSection => 'Automatikus';

  @override
  String get messageFilter_duplicates => 'Ismétlődő üzenetek';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Ugyanaz az üzenet újra elküldve, vagy több feladótól';

  @override
  String get messageFilter_repeatSends => 'Ismétlésnek számító küldések';

  @override
  String messageFilter_repeatSendsSubtitle(int count) {
    return 'Üzenet elrejtése, ha ugyanaz a feladó $count× elküldi 10 percen belül';
  }

  @override
  String get messageFilter_repeatedCharacters => 'Ismétlődő karakterek';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Ugyanazon karakter hosszú sorozata, például „aaaaaaaaaaaaaaaaaaaa”';

  @override
  String get messageFilter_learning => 'Tanulás a Spam gombokból';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return '$spam spam és $notSpam nem spam példa';
  }

  @override
  String get messageFilter_resetLearning => 'Tanulás visszaállítása';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Elfelejtse mindazt, amit a Spam és Nem spam gombokból tanult? A szabályai megmaradnak.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Szűrt üzenetek ($count)';
  }

  @override
  String get messageFilter_filteredMessagesEmpty => 'Semmi sincs kiszűrve.';

  @override
  String get messageFilter_ghostSingle =>
      'Elrejtett üzenet · Koppintson a megtekintéshez';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elrejtett üzenet · Koppintson a megtekintéshez',
      one: '$count elrejtett üzenet · Koppintson a megtekintéshez',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Elrejtett üzenet megjelenítve · Koppintson az elrejtéshez';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elrejtett üzenet megjelenítve · Koppintson az elrejtéshez',
      one: '1 elrejtett üzenet megjelenítve · Koppintson az elrejtéshez',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Kiszűrve: egyezik ezzel: „$pattern”';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Kiszűrve: feladó „$pattern”';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Kiszűrve: ismétlődő karakterek';

  @override
  String get messageFilter_reasonDuplicate => 'Kiszűrve: ismétlődő üzenet';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Kiszűrve: ugyanaz az üzenet több feladótól';

  @override
  String get messageFilter_reasonLearned =>
      'Kiszűrve: hasonlít az Ön által spamnek jelölt üzenetekhez';

  @override
  String get messageFilter_reasonManual => 'Kiszűrve: Ön spamnek jelölte';

  @override
  String get messageFilter_notSpam => 'Nem spam';

  @override
  String get messageFilter_hideAgain => 'Elrejtés';

  @override
  String get messageFilter_markSpam => 'Jelölés spamként';

  @override
  String get messageFilter_markedSpam => 'Spamként megjelölve';

  @override
  String get messageFilter_markedNotSpam => 'Nem spamként megjelölve';

  @override
  String get messageFilter_filterSender => 'E feladó szűrése';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Elrejti a(z) „$name” összes üzenetét?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Ehhez hasonló üzenetek szűrése…';

  @override
  String get messageFilter_channelToggle => 'Üzenetek szűrése ezen a csatornán';

  @override
  String get messageFilter_ghostIconTooltip => 'Az üzenetszűrő elrejtette';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Újracsatlakozás…';

  @override
  String get connectSheet_title => 'Rádió csatlakoztatása';

  @override
  String connectSheet_reconnect(String name) {
    return 'Újracsatlakozás: $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Rádió kiválasztása';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB vagy TCP';

  @override
  String get connectSheet_stopReconnecting => 'Újracsatlakozás leállítása';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Nem érhető el: $name. Ellenőrizze, hogy be van-e kapcsolva és a közelben van-e.';
  }

  @override
  String get chat_composerOffline => 'Üzenetküldéshez csatlakozzon rádióhoz';

  @override
  String get modelDownload_notDownloaded => 'Nincs letöltve';

  @override
  String get modelDownload_downloading => 'Letöltés';

  @override
  String get modelDownload_active => 'Aktív';

  @override
  String get modelDownload_failed => 'A letöltés sikertelen';

  @override
  String get modelDownload_incomplete => 'Hiányos';

  @override
  String get modelDownload_verifying => 'A letöltés ellenőrzése';

  @override
  String get modelDownload_useModel => 'Ezt a modellt használja';

  @override
  String modelDownload_removeFailed(String error) {
    return 'A modellt nem sikerült eltávolítani: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Tömörítés';

  @override
  String chatCompression_label(String mode) {
    return 'Tömörítés: $mode';
  }

  @override
  String get chatCompression_off => 'Ki';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_changeHint =>
      'Tömörítés módosítása ebben a csevegésben';

  @override
  String get chatCompression_sheetSubtitle =>
      'Az ebben a csevegésben küldött üzenetekre vonatkozik. Ezen a telefonon van mentve.';

  @override
  String get chatCompression_offDescription =>
      'Nincs tömörítés. A szöveg pontosan úgy megy el, ahogy beírta. Minden alkalmazás el tudja olvasni. Nem takarít meg bájtokat.';

  @override
  String get chatCompression_smazDescription =>
      'Veszteségmentes tömörítés rövid szövegekhez. A címzett alkalmazásának támogatnia kell a SMAZ-ot, más alkalmazások olvashatatlan „s:…” szöveget mutatnak. Csak akkor használja, ha kisebb lesz tőle az üzenet, így nem minden üzenet tömörített.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Nem veszteségmentes. Néhány cirill betűt hasonlóan kinéző latinra cserél (А→A, З→3) a bájtok megtakarítására. Dekódolás nélkül olvasható bármely alkalmazásban, de a pontos karakterek megváltoznak, az itt elküldött saját üzeneteit is beleértve. Hatással lehet a másolásra, a keresésre és a műszaki szövegekre. Az eredmény a választott profiltól függ.';

  @override
  String get chatCompression_profile => 'Cyr2Lat profil';

  @override
  String get chatCompression_noStorageId =>
      'A tömörítés nem módosítható, amíg ez a csatorna nem szinkronizált a rádióról.';

  @override
  String get chatCompression_saveFailed =>
      'A tömörítési beállítást nem sikerült menteni. A mentett beállítás látható.';

  @override
  String get messageMeta_smazCompressed => 'SMAZ-szal tömörítve';

  @override
  String get addContact_title => 'Kapcsolat hozzáadása';

  @override
  String get addContact_infoBanner =>
      'Ha ismeri annak a nyilvános kulcsát, akivel kapcsolatba szeretne lépni, kézzel is hozzáadhatja, anélkül hogy meg kellene várnia a hirdetését.';

  @override
  String get addContact_contactType => 'Kapcsolat típusa';

  @override
  String get addContact_name => 'Név';

  @override
  String get addContact_nameRequired => 'Adjon meg egy nevet';

  @override
  String get addContact_publicKeyHex => 'Nyilvános kulcs (hex)';

  @override
  String get addContact_publicKeyRequired => 'Adjon meg egy nyilvános kulcsot';

  @override
  String get addContact_publicKeyInvalid =>
      'A nyilvános kulcsnak 64 hexadecimális karakterből (32 bájt) kell állnia';

  @override
  String get addContact_clipboardKeyLoaded =>
      'A nyilvános kulcs kitöltve. Válasszon kapcsolattípust, adjon meg egy nevet, és koppintson a Mentés gombra.';

  @override
  String get addContact_fromDiscovered =>
      'Hozzáadás a felfedezett kapcsolatok közül';

  @override
  String get addContact_saveFailed => 'A kapcsolat hozzáadása nem sikerült.';

  @override
  String get coordinateMap_title => 'Hely';

  @override
  String get coordinate_copyLocation => 'Hely másolása';

  @override
  String get coordinate_openInMaps => 'Megnyitás a térképeken';

  @override
  String get coordinate_copied => 'Hely másolva';

  @override
  String get chess_menuGames => 'Sakkjátszmák';

  @override
  String chess_menuGamesCount(int count) {
    return 'Sakkjátszmák ($count)';
  }

  @override
  String get chess_sheetTitle => 'Sakk';

  @override
  String get chess_sectionNewGame => 'Új játszma';

  @override
  String get chess_sectionYourGames => 'Játszmáid';

  @override
  String get chess_sectionInvites => 'Nyitott felkérések';

  @override
  String get chess_sectionLive => 'Élő játszmák';

  @override
  String get chess_sectionFinished => 'Befejezett';

  @override
  String get chess_newChallenge => 'Kihívás valakinek';

  @override
  String get chess_newChallengeSubtitle =>
      'Válassz valakit, akit nemrég hallottál ezen a csatornán';

  @override
  String get chess_newOpenInvite => 'Nyitott felkérés közzététele';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Bárki elfogadhatja ezen a csatornán';

  @override
  String get chess_emptyTitle => 'Még nincs játszma';

  @override
  String get chess_emptySubtitle =>
      'Hívj ki valakit, vagy tegyél közzé nyitott felkérést. A csatornán bárki nézheti.';

  @override
  String chess_vs(String white, String black) {
    return '$white – $black';
  }

  @override
  String get chess_unknownPlayer => 'Ismeretlen';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter kihívta: $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Nyitott felkérésed';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Kihívtad: $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Játszma vele: $name';
  }

  @override
  String get chess_rowStarting => 'Várakozás a játszma kezdetére';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return '$number. lépés · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name ellenfelet keres';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name kihívott téged';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Idő lépésenként: $deadline';
  }

  @override
  String get chess_accept => 'Elfogadás';

  @override
  String get chess_decline => 'Elutasítás';

  @override
  String get chess_remove => 'Eltávolítás';

  @override
  String get chess_cancelInvite => 'Felkérés visszavonása';

  @override
  String get chess_cancelInviteTitle => 'Visszavonod ezt a felkérést?';

  @override
  String get chess_sendFailed =>
      'A küldés nem sikerült. Ellenőrizd a rádiókapcsolatot.';

  @override
  String chess_challengeSent(String name) {
    return 'Kihívás elküldve: $name';
  }

  @override
  String get chess_inviteSent => 'Nyitott felkérés közzétéve';

  @override
  String get chess_pickOpponent => 'Kit hívsz ki?';

  @override
  String get chess_noRecentSenders => 'Ezen a csatornán nemrég senki sem írt.';

  @override
  String get chess_deadlineLabel => 'Idő lépésenként';

  @override
  String get chess_deadlineNone => 'Nincs korlát';

  @override
  String get chess_deadline15m => '15 perc';

  @override
  String get chess_deadline1h => '1 óra';

  @override
  String get chess_deadline6h => '6 óra';

  @override
  String get chess_deadline1d => '1 nap';

  @override
  String get chess_deadline3d => '3 nap';

  @override
  String get chess_colourLabel => 'Színed';

  @override
  String get chess_colourRandom => 'Véletlen';

  @override
  String get chess_colourWhite => 'Világos';

  @override
  String get chess_colourBlack => 'Sötét';

  @override
  String get chess_sendChallenge => 'Kihívás küldése';

  @override
  String get chess_postInvite => 'Felkérés közzététele';

  @override
  String get chess_gameGone => 'Ez a játszma már nem elérhető.';

  @override
  String chess_playerYou(String name) {
    return '$name (te)';
  }

  @override
  String get chess_toMoveChip => 'Lépésen van';

  @override
  String get chess_statusYourMove => 'Te lépsz';

  @override
  String chess_statusWaiting(String name) {
    return 'Várakozás rá: $name';
  }

  @override
  String chess_statusToMove(String name) {
    return '$name lép';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Erre a lépésre még $time van hátra';
  }

  @override
  String get chess_statusOverdue => 'Az erre a lépésre szánt idő lejárt';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name döntetlent ajánl';
  }

  @override
  String get chess_statusUnknownPosition =>
      'A tábla a következő lépéssel jelenik meg.';

  @override
  String get chess_statusUnverified =>
      'A játékosok még nincsenek megerősítve. Kérj frissítést az ellenőrzésükhöz.';

  @override
  String get chess_statusPlayersUnchecked =>
      'A játékosok nincsenek megerősítve: ez a telefon nem hallotta a felkérést.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Előfordulhat, hogy a lépésed nem ment el. Koppints a „Frissítés kérése” gombra az újraküldéshez.';

  @override
  String get chess_actionResign => 'Feladás';

  @override
  String get chess_actionOfferDraw => 'Döntetlen ajánlása';

  @override
  String get chess_actionAcceptDraw => 'Döntetlen elfogadása';

  @override
  String get chess_actionClaimTimeout => 'Nyerés követelése időtúllépés miatt';

  @override
  String get chess_actionNudge => 'Frissítés kérése';

  @override
  String get chess_actionNudgeTooltip =>
      'Kérd meg a játékosokat, hogy küldjék el újra a legutóbbi lépést';

  @override
  String get chess_resignConfirmTitle => 'Feladod ezt a játszmát?';

  @override
  String get chess_resignConfirmBody => 'Az ellenfeled nyer.';

  @override
  String get chess_movesTitle => 'Lépések';

  @override
  String get chess_noMovesYet => 'Még nincs lépés';

  @override
  String get chess_movesMissed => '(kimaradt)';

  @override
  String get chess_promoteTitle => 'Átváltozás';

  @override
  String get chess_pieceQueen => 'Vezér';

  @override
  String get chess_pieceRook => 'Bástya';

  @override
  String get chess_pieceBishop => 'Futó';

  @override
  String get chess_pieceKnight => 'Huszár';

  @override
  String get chess_pieceKing => 'Király';

  @override
  String get chess_piecePawn => 'Gyalog';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, világos';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, sötét';
  }

  @override
  String get chess_resultDraw => 'Döntetlen';

  @override
  String chess_resultWon(String name) {
    return '$name nyert';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Matt';

  @override
  String get chess_endResignation => 'Feladás';

  @override
  String get chess_endTimeout => 'Időtúllépés';

  @override
  String get chess_endDrawAgreed => 'Megegyezéses döntetlen';

  @override
  String get chess_endStalemate => 'Patt';

  @override
  String get chess_endInsufficient => 'Nincs elég figura a mattadáshoz';

  @override
  String get chess_endFiftyMoves => 'Ötvenlépéses szabály';

  @override
  String get chess_endRepetition => 'Állásismétlés';

  @override
  String get chess_endCancelled => 'Felkérés visszavonva';

  @override
  String get chess_endDeclined => 'Kihívás elutasítva';

  @override
  String get chess_endExpired => 'A felkérés lejárt';

  @override
  String get chess_endTaken => 'Valaki más előbb elfogadta';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes perc';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours ó $minutes perc';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days n $hours ó';
  }

  @override
  String get chess_notificationSender => 'Sakk';

  @override
  String chess_notifyChallenge(String name) {
    return '$name kihívott egy játszmára';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name elfogadta a játszmádat';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name elfogadta a játszmádat. Világossal játszol, te lépsz.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name elutasította a kihívásodat';
  }

  @override
  String get chess_notifyTaken => 'Valaki más előbb elfogadta ezt a játszmát';

  @override
  String get chess_notifyGameStartedYourMove =>
      'A játszmád elindult. Világossal játszol, te lépsz.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name lépett: $move. Te jössz.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'A $name elleni játszmád véget ért';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name feladta. Te nyertél.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name döntetlent ajánl';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name elfogadta a döntetlent';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name időtúllépés miatt nyerést követelt';
  }
}
