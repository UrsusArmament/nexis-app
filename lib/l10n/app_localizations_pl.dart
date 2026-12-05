// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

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
  String get nav_contacts => 'Kontakty';

  @override
  String get nav_channels => 'Kanały';

  @override
  String get nav_map => 'Mapa';

  @override
  String get common_cancel => 'Anuluj';

  @override
  String get common_ok => 'Dobrze';

  @override
  String get common_connect => 'Połącz';

  @override
  String get common_unknownDevice => 'Nieznane urządzenie';

  @override
  String get common_save => 'Zapisz';

  @override
  String get common_delete => 'Usuń';

  @override
  String get common_deleteAll => 'Usuń wszystko';

  @override
  String get common_close => 'Zamknij';

  @override
  String get common_done => 'Gotowe';

  @override
  String get common_edit => 'Edytuj';

  @override
  String get common_add => 'Dodaj';

  @override
  String get common_settings => 'Ustawienia';

  @override
  String get common_disconnect => 'Odłącz';

  @override
  String get common_connected => 'Połączono';

  @override
  String get common_disconnected => 'Odłączony';

  @override
  String get common_create => 'Utwórz';

  @override
  String get common_continue => 'Kontynuuj';

  @override
  String get common_share => 'Udostępnij';

  @override
  String get common_copy => 'Kopiuj';

  @override
  String get common_retry => 'Ponów';

  @override
  String get common_hide => 'Ukryj';

  @override
  String get common_remove => 'Usuń';

  @override
  String get common_enable => 'Włącz';

  @override
  String get common_disable => 'Wyłącz';

  @override
  String get common_undo => 'Wycofaj';

  @override
  String get messageStatus_sent => 'Wysłane';

  @override
  String get messageStatus_delivered => 'Dostarczone';

  @override
  String get messageStatus_pending => 'Wysyłanie';

  @override
  String get messageStatus_failed => 'Nie udało się wysłać';

  @override
  String get messageStatus_repeated => 'Usłyszałem to wielokrotnie';

  @override
  String get messageStatus_failedChannel =>
      'Twoje radio nie mogło wysłać tej wiadomości.';

  @override
  String messageStatus_resending(int resends, int maxResends) {
    return 'Za mało przekaźników jeszcze nie usłyszało. Wysłano ponownie $resends z $maxResends razy.';
  }

  @override
  String messageStatus_hopsNotReached(int hops, int required) {
    return 'Wysłane, ale odpowiedź usłyszano tylko przez $hops z $required przekaźników. Mogła jednak dotrzeć dalej, niż Twoje radio jest w stanie usłyszeć.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Wysłane. Kanały nie potwierdzają dostarczenia, więc to oznacza tylko, że Twoje radio je wysłało.';

  @override
  String get messageStatus_sentDirect =>
      'Wysłane. Oczekiwanie na potwierdzenie od kontaktu.';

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
      other: '$count razy',
      many: '$count razy',
      few: '$count razy',
      one: '1 raz',
    );
    return 'Usłyszano powtórnie $_temp0. Pobliskie przekaźniki przekazały je dalej.';
  }

  @override
  String get urlImage_enable => 'Włącz obrazy z URL';

  @override
  String get urlImage_possible =>
      'Możliwy obraz z URL; włącz go w Ustawieniach.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Wyłączone w ustawieniach aplikacji';

  @override
  String get common_reboot => 'Uruchom ponownie';

  @override
  String get common_loading => 'Ładowanie...';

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
  String get common_autoRefresh => 'Automatyczne odświeżanie';

  @override
  String get common_interval => 'Interwał';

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
  String get tcpScreenTitle => 'Połącz się za pomocą protokołu TCP';

  @override
  String get tcpHostLabel => 'Adres IP';

  @override
  String get tcpHostHint => '192.168.40.10';

  @override
  String get tcpPortLabel => 'Port';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Wprowadź adres URL i połącz';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Połączenie z $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Wymagana jest adresa IP.';

  @override
  String get tcpErrorPortInvalid =>
      'Numer portu musi mieścić się w zakresie od 1 do 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Transport TCP nie jest obsługiwany na tej platformie.';

  @override
  String get tcpErrorTimedOut =>
      'Połączenie TCP zakończyło się bez powodzenia.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Błąd połączenia TCP: $error';
  }

  @override
  String get usbScreenTitle => 'Połącz przez USB';

  @override
  String get usbScreenSubtitle =>
      'Wybierz wykryte urządzenie szeregowe i połącz się bezpośrednio ze swoim węzłem MeshCore.';

  @override
  String get usbScreenStatus => 'Wybierz urządzenie USB';

  @override
  String get usbScreenNote =>
      'Port szeregowy USB jest aktywny na urządzeniach z systemem Android i platformach stacjonarnych, które go obsługują.';

  @override
  String get usbScreenEmptyState =>
      'Nie znaleziono żadnych urządzeń USB. Podłącz jedno i zaktualizuj.';

  @override
  String get usbErrorPermissionDenied =>
      'Zostało odrzucone żądanie dostępu przez USB.';

  @override
  String get usbErrorDeviceMissing =>
      'Wybór urządzenia USB już nie jest dostępny.';

  @override
  String get usbErrorInvalidPort => 'Wybierz prawidłowe urządzenie USB.';

  @override
  String get usbErrorBusy =>
      'Kolejne żądanie połączenia przez USB jest już w trakcie realizacji.';

  @override
  String get usbErrorNotConnected => 'Brak podłączonego urządzenia USB.';

  @override
  String get usbErrorOpenFailed =>
      'Nie udało się otworzyć wybranego urządzenia USB.';

  @override
  String get usbErrorConnectFailed =>
      'Nie udało się połączyć z wybranym urządzeniem USB.';

  @override
  String get usbErrorUnsupported =>
      'Port szeregowy USB nie jest obsługiwany na tym urządzeniu.';

  @override
  String get usbErrorAlreadyActive => 'Połączenie USB jest już aktywne.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Nie został wybrany żaden urządzenie USB.';

  @override
  String get usbErrorPortClosed => 'Połączenie USB nie jest aktywne.';

  @override
  String get usbErrorConnectTimedOut =>
      'Połączenie nie zostało nawiązane. Upewnij się, że urządzenie posiada oprogramowanie \"USB Companion\".';

  @override
  String get usbFallbackDeviceName =>
      'Urządzenie do komunikacji przez sieć (seria)';

  @override
  String get usbStatus_notConnected => 'Wybierz urządzenie USB';

  @override
  String get usbStatus_connecting => 'Połączenie z urządzeniem USB...';

  @override
  String get usbStatus_searching => 'Wyszukiwanie urządzeń USB...';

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
    return 'Błąd połączenia USB: $error';
  }

  @override
  String get scanner_scanning => 'Skanowanie urządzeń...';

  @override
  String get scanner_connecting => 'Łączenie...';

  @override
  String get scanner_disconnecting => 'Odłączanie...';

  @override
  String get scanner_notConnected => 'Nie połączono';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Połączono z $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Wyszukiwanie urządzeń MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Naciśnij Skan, aby znaleźć urządzenia MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Połączenie nieudane: $error';
  }

  @override
  String get scanner_stop => 'Zatrzymaj';

  @override
  String get scanner_scan => 'Przeskanuj';

  @override
  String get scanner_bluetoothOff => 'Bluetooth jest wyłączony';

  @override
  String get scanner_bluetoothOffMessage =>
      'Prosimy włączyć Bluetooth, aby przeskanować urządzenia.';

  @override
  String get scanner_chromeRequired => 'Wymagana przeglądarka Chrome';

  @override
  String get scanner_chromeRequiredMessage =>
      'Ta aplikacja internetowa wymaga przeglądarki Google Chrome lub opartej na Chromium do obsługi Bluetooth.';

  @override
  String get scanner_enableBluetooth => 'Włącz Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth nie jest dostępny w przeglądarce. Połącz się przez USB.';

  @override
  String get device_quickSwitch => 'Szybka zmiana';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Ustawienia';

  @override
  String get settings_deviceInfo => 'Informacje o urządzeniu';

  @override
  String get settings_appSettings => 'Ustawienia aplikacji';

  @override
  String get settings_appSettingsSubtitle =>
      'Powiadomienia, wiadomości i preferencje mapy';

  @override
  String get settings_export => 'Eksportuj';

  @override
  String get settings_exportSubtitle =>
      'Eksportuj kontakty i przekaźniki jako GPX';

  @override
  String get backupRestore_title => 'Kopia zapasowa i przywracanie';

  @override
  String get backupRestore_subtitle =>
      'Zapisz lub przywróć dane aplikacji i ustawienia radia';

  @override
  String get backupRestore_import => 'Importuj';

  @override
  String get backupRestore_selectImportFile => 'Importuj plik';

  @override
  String get backupRestore_password => 'Hasło (opcjonalnie)';

  @override
  String get backupRestore_passwordHelp =>
      'Hasło szyfruje plik. Puste zapisuje zwykły tekst, który może zawierać klucze prywatne/kanałów, historię i dane uwierzytelniające.';

  @override
  String get backupRestore_importUnavailable =>
      'Sprawdź hasło lub wybierz obsługiwany plik kopii zapasowej.';

  @override
  String get backupRestore_items => 'Elementy kopii zapasowej i przywracania';

  @override
  String get backupRestore_nodeSettings => 'Ustawienia węzła';

  @override
  String get backupRestore_nodeSettingsDescription =>
      'Nazwa urządzenia, klucze prywatny i publiczny, ustawienia radia i regiony';

  @override
  String get backupRestore_deviceName => 'Nazwa urządzenia';

  @override
  String get backupRestore_privateKey => 'Klucz prywatny (wrażliwy)';

  @override
  String get backupRestore_publicKey => 'Klucz publiczny';

  @override
  String get backupRestore_radioSettings => 'Ustawienia radia';

  @override
  String get backupRestore_regions => 'Regiony';

  @override
  String get backupRestore_location => 'Lokalizacja';

  @override
  String get backupRestore_contactSettings => 'Ustawienia kontaktów';

  @override
  String get backupRestore_privacySettings => 'Ustawienia prywatności';

  @override
  String get backupRestore_contactsData => 'Kontakty';

  @override
  String get backupRestore_perContactSettings =>
      'Ustawienia i filtry kontaktów';

  @override
  String get backupRestore_contactGroups => 'Grupy kontaktów';

  @override
  String get backupRestore_contactHistory => 'Historia kontaktów';

  @override
  String get backupRestore_channelsData => 'Kanały';

  @override
  String get backupRestore_channelFilters => 'Ustawienia filtra wiadomości';

  @override
  String get backupRestore_channelSettings => 'Ustawienia kanałów';

  @override
  String get backupRestore_communities => 'Społeczności';

  @override
  String get backupRestore_channelHistory => 'Historia kanałów';

  @override
  String get backupRestore_locationSettings => 'Ustawienia lokalizacji';

  @override
  String get backupRestore_locationSettingsDescription =>
      'Lokalizacja, ustawienia kontaktów i prywatności';

  @override
  String get backupRestore_appSettings => 'Ustawienia aplikacji';

  @override
  String get backupRestore_appSettingsDescription =>
      'Preferencje aplikacji i ustawienia wyglądu';

  @override
  String get backupRestore_ipfsKey => 'Klucz API IPFS (wrażliwy)';

  @override
  String get backupRestore_stadiaMapKey => 'Klucz API Stadia Maps (wrażliwy)';

  @override
  String get backupRestore_contacts => 'Kontakty';

  @override
  String get backupRestore_contactsDescription =>
      'Kontakty, filtry i ustawienia poszczególnych kontaktów, grupy i historia wiadomości';

  @override
  String get backupRestore_discoveredContacts => 'Wykryte kontakty';

  @override
  String get backupRestore_discoveredContactsDescription =>
      'Wykryte kontakty i ich zapisane dane';

  @override
  String get backupRestore_bookmarks => 'Zakładki';

  @override
  String get backupRestore_channels => 'Kanały';

  @override
  String get backupRestore_channelsDescription =>
      'Kanały, filtry kanałów, społeczności i historia wiadomości';

  @override
  String get backupRestore_backup => 'Utwórz kopię zapasową';

  @override
  String get backupRestore_restore => 'Przywróć wybrane';

  @override
  String get backupRestore_backupComplete =>
      'Plik kopii zapasowej został utworzony.';

  @override
  String get backupRestore_restoreComplete =>
      'Przywracanie zakończone. Połącz się ponownie, jeśli przywrócono tożsamość radia.';

  @override
  String get backupRestore_missingModelsTitle => 'Modele nie zostały pobrane';

  @override
  String get backupRestore_missingModelsMessage =>
      'Przywrócone ustawienia wybierają modele, które nie są dostępne na tym urządzeniu. Pobrać je teraz?';

  @override
  String get backupRestore_downloadModels => 'Pobierz modele';

  @override
  String get backupRestore_downloading => 'Pobieranie…';

  @override
  String get backupRestore_cancelDownload => 'Anuluj pobieranie';

  @override
  String backupRestore_failed(String error) {
    return 'Operacja kopii zapasowej nie powiodła się: $error';
  }

  @override
  String get backupRestore_fileTooLarge =>
      'Plik kopii zapasowej przekracza limit 100 MB.';

  @override
  String get backupRestore_selectAtLeastOne =>
      'Wybierz co najmniej jeden element.';

  @override
  String get backupRestore_replaceIdentityTitle => 'Zastąpić tożsamość radia?';

  @override
  String get backupRestore_replaceIdentityMessage =>
      'Przywrócenie ustawień węzła zastępuje klucz prywatny podłączonego radia i zmienia jego tożsamość. Kontynuuj tylko, jeśli to zamierzone.';

  @override
  String get settings_nodeSettings => 'Ustawienia węzła';

  @override
  String get settings_nodeName => 'Nazwa węzła';

  @override
  String get settings_nodeNameNotSet => 'Nie ustawione';

  @override
  String get settings_nodeNameHint => 'Wprowadź nazwę węzła';

  @override
  String get settings_nodeNameUpdated => 'Nazwa zaktualizowana';

  @override
  String get settings_radioSettings => 'Ustawienia radia';

  @override
  String get settings_radioSettingsSubtitle =>
      'Częstotliwość, moc, współczynnik rozpraszania';

  @override
  String get settings_radioSettingsUpdated =>
      'Ustawienia radia zostały zaktualizowane';

  @override
  String get settings_radioSettingsNotApplied =>
      'Radio nie zastosowało tych ustawień';

  @override
  String get settings_pathHashModeNotApplied =>
      'Ustawienia radia zastosowano, ale radio nie potwierdziło nowego rozmiaru skrótu ścieżki';

  @override
  String get settings_regionSettings => 'Regiony';

  @override
  String get settings_regionSettingsSubtitle =>
      'Zarządzanie zapisanymi regionami';

  @override
  String get settings_regionEmptyExplanation =>
      'Regiony ograniczają wiadomości flood do przekaźników z danego obszaru. Pobierz je z pobliskich przekaźników lub dodaj region po nazwie.';

  @override
  String get settings_regionFetchFromRepeaters => 'Pobierz z przekaźników';

  @override
  String get settings_regionDefault => 'Domyślny region';

  @override
  String get settings_regionDefaultSubtitle =>
      'Używany przez kanały bez własnego regionu';

  @override
  String get settings_regionDefaultNone => 'Brak';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'Domyślny region radia ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Brak regionu (bez ograniczenia)';

  @override
  String get settings_regionRadioDefault => 'Domyślny region radia';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Zapisany w radiu. Używają go floody wysłane bez regionu, z tej aplikacji i z każdej innej aplikacji połączonej z radiem.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Zaktualizowano domyślny region radia';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Nie udało się zaktualizować domyślnego regionu radia';

  @override
  String get settings_regionManagement_screenTitle => 'Zarządzanie Regionami';

  @override
  String get settings_regionNameHint => 'Wprowadź nazwę regionu';

  @override
  String get settings_regionAddRegion => 'Dodaj region';

  @override
  String get settings_regionFetchRegions => 'Pobierz regiony z repeaterów';

  @override
  String get settings_regionFetchRegionsFail =>
      'Nie znaleziono żadnych regionów';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Ten region został już dodany';

  @override
  String get settings_regionName => 'Nazwa Regionu';

  @override
  String get settings_regionDeleted => 'Region usunięto';

  @override
  String get settings_deleteRegion => 'Usuń Region';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Czy usunąć \"$region\" z listy regionów?';
  }

  @override
  String get settings_location => 'Lokalizacja';

  @override
  String get settings_locationSubtitle => 'Koordynaty GPS';

  @override
  String get settings_locationUpdated => 'Lokalizacja zaktualizowana';

  @override
  String get settings_locationBothRequired =>
      'Wprowadź zarówno szerokość, jak i długość geograficzną.';

  @override
  String get settings_locationInvalid =>
      'Nieprawidłowa szerokość geograficzna lub długość geograficzna.';

  @override
  String get settings_locationGPSEnable => 'Włącz GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Włącza automatyczne aktualizowanie pozycji za pomocą GPS.';

  @override
  String get settings_locationIntervalSec => 'Interwał dla GPS (Sekundy)';

  @override
  String get settings_locationIntervalInvalid =>
      'Interwał musi wynosić co najmniej 60 sekund i mniej niż 86400 sekund.';

  @override
  String get settings_latitude => 'Szerokość';

  @override
  String get settings_longitude => 'Długość';

  @override
  String get settings_contactSettings => 'Ustawienia kontaktów';

  @override
  String get settings_contactSettingsSubtitle =>
      'Ustawienia dotyczące sposobu dodawania kontaktów';

  @override
  String get settings_privacyMode => 'Tryb prywatności';

  @override
  String get settings_privacyModeSubtitle =>
      'Ukryj imię/lokalizację w rozgłoszeniach';

  @override
  String get settings_privacyModeToggle =>
      'Włącz tryb prywatności, aby ukryć swoje imię i lokalizację w rozgłoszeniach.';

  @override
  String get settings_privacyModeEnabled => 'Tryb prywatności włączony';

  @override
  String get settings_privacyModeDisabled => 'Tryb prywatności wyłączony';

  @override
  String get settings_privacy => 'Ustawienia prywatności';

  @override
  String get settings_privacySubtitle =>
      'Kontroluj jakie informacje są udostępniane.';

  @override
  String get settings_privacySettingsDescription =>
      'Wybierz jakie informacje urządzenie udostępni innym.';

  @override
  String get settings_denyAll => 'Odmów wszystkim';

  @override
  String get settings_allowByContact => 'Zezwalaj według flag kontaktowych';

  @override
  String get settings_allowAll => 'Zezwalaj na wszystko';

  @override
  String get settings_telemetryBaseMode => 'Tryb podstawowy telemetrii';

  @override
  String get settings_telemetryLocationMode => 'Tryb położenia telemetrycznego';

  @override
  String get settings_telemetryEnvironmentMode =>
      'Tryb środowiska telemetrycznego';

  @override
  String get settings_telemetryPerContactHint =>
      'Aby zezwolić kontaktowi, otwórz jego czat i wybierz Ustawienia kontaktów z menu.';

  @override
  String get settings_advertLocation => 'Lokalizacja rozgłoszenia';

  @override
  String get settings_advertLocationSubtitle =>
      'Uwzględnij lokalizację w ogłoszeniu';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Automatyczne ogłoszenie zero-hop przy aktualizacji GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'Gdy lokalizacja GPS się zmieni, wyślij ogłoszenie zero-hop (wymaga lokalizacji w ogłoszeniu).';

  @override
  String get settings_multiAck => 'Wielokrotne potwierdzenia odbioru';

  @override
  String get settings_multiAckSubtitle =>
      'Wysyłaj dodatkowe potwierdzenia ACK dla lepszego dostarczenia; zużywa więcej czasu w eterze';

  @override
  String get settings_telemetryModeUpdated =>
      'Tryb telemetryczny zaktualizowany';

  @override
  String get settings_actions => 'Działania';

  @override
  String get settings_deleteAllPaths => 'Usuń wszystkie ścieżki';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Wyczyść wszystkie dane ścieżek z kontaktów.';

  @override
  String get settings_sendAdvertisement => 'Wyślij rozgłoszenie';

  @override
  String get settings_sendAdvertisementSubtitle => 'Nadaj obecność teraz';

  @override
  String get settings_advertisementSent => 'Rozgłoszenie wysłane';

  @override
  String get settings_syncTime => 'Synchronizacja czasu';

  @override
  String get settings_syncTimeSubtitle =>
      'Ustaw zegar urządzenia na czas telefonu.';

  @override
  String get settings_timeSynchronized => 'Czas zsynchronizowany';

  @override
  String get settings_refreshContacts => 'Odśwież Kontakty';

  @override
  String get settings_refreshContactsSubtitle =>
      'Odśwież listę kontaktów z urządzenia';

  @override
  String get settings_rebootDevice => 'Zrestartuj Urządzenie';

  @override
  String get settings_rebootDeviceSubtitle => 'Zrestartuj urządzenie MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Czy na pewno chcesz zrestartować urządzenie? Będziesz odłączony.';

  @override
  String get settings_debug => 'Naprawianie błędów';

  @override
  String get settings_companionDebugLog =>
      'Log debugowania (dla pomocy w rozwiązywaniu problemów)';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Polecenia, odpowiedzi i surowe dane związane z protokołami BLE/TCP/USB';

  @override
  String get settings_appDebugLog => 'Dziennik debugowania aplikacji';

  @override
  String get settings_appDebugLogSubtitle => 'Komunikaty debugowania aplikacji';

  @override
  String get settings_about => 'O aplikacji';

  @override
  String settings_aboutVersion(String version) {
    return 'NEXIS Mesh w wersji $version';
  }

  @override
  String get settings_aboutLegalese => '© 2026 Ursus Works. Based on MeshCore Open, © 2025 zjs81 (MIT).';

  @override
  String get settings_aboutDescription =>
      'Otwartoźródłowy klient Flutter dla urządzeń MeshCore LoRa do sieci mesh.';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Dane wysokościowe LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Nazwa';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoStatus => 'Stan';

  @override
  String get settings_infoBattery => 'Bateria';

  @override
  String get settings_infoPublicKey => 'Klucz Publiczny';

  @override
  String get settings_publicKeyCopied => 'Skopiowano klucz publiczny';

  @override
  String get settings_infoContactsCount => 'Liczba kontaktów';

  @override
  String get settings_infoChannelCount => 'Liczba kanałów';

  @override
  String get settings_infoHardware => 'Sprzęt';

  @override
  String get settings_infoFirmware => 'Oprogramowanie wbudowane';

  @override
  String get settings_presets => 'Presety';

  @override
  String get settings_presetCustom => 'Niestandardowy';

  @override
  String get settings_radioMatchWarning =>
      'Wszystkie węzły, z którymi rozmawiasz, muszą używać tej samej częstotliwości, przepustowości i SF. Współczynnik kodowania (CR) może się różnić.';

  @override
  String get settings_frequency => 'Częstotliwość (MHz)';

  @override
  String get settings_frequencyHelper => '300,0 - 2500,0';

  @override
  String get settings_frequencyInvalid =>
      'Nieprawidłowa częstotliwość (300-2500 MHz)';

  @override
  String get settings_bandwidth => 'Przepustowość';

  @override
  String get settings_spreadingFactor => 'Współczynnik rozpraszania';

  @override
  String get settings_codingRate => 'Współczynnik kodowania';

  @override
  String get settings_txPower => 'Moc TX (dBm)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return '$min do $max dBm';
  }

  @override
  String get settings_txPowerInvalid => 'Nieprawidłowa moc TX (0-22 dBm)';

  @override
  String get settings_clientRepeat => 'Powtórzenie: Niezależne od sieci';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Częstotliwość ustawiona na $freq MHz dla powtórzeń poza siecią';
  }

  @override
  String get settings_clientRepeatOffGridSubtitle =>
      'Repeat others\' packets on the off-grid channel (918 MHz, 62.5 kHz in the US), with MediaMesh beside it on 918.800 MHz. Your settings come back when you turn it off.';

  @override
  String get settings_clientRepeatRadio2Failed =>
      'Radio settings saved, but the radio didn\'t change MediaMesh. Check radio2 in MediaMesh Settings.';

  @override
  String get settings_clientRepeatSubtitle =>
      'Pozwól temu urządzeniu powtarzać pakiety danych dla innych urządzeń.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Powtórka poza siecią wymaga częstotliwości 433, 869 lub 918 MHz.';

  @override
  String settings_error(String message) {
    return 'Błąd: $message';
  }

  @override
  String get appSettings_title => 'Ustawienia aplikacji';

  @override
  String get appSettings_appearance => 'Wygląd';

  @override
  String get appSettings_theme => 'Motyw';

  @override
  String get appSettings_themeSystem => 'Domyślne ustawienia systemu';

  @override
  String get appSettings_themeLight => 'Jasne';

  @override
  String get appSettings_themeDark => 'Ciemne';

  @override
  String get appSettings_colorTheme => 'Motyw kolorystyczny';

  @override
  String get appSettings_holidayAnimations =>
      'Animacje świątecznych wiadomości';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Nietoperze, indyk, Mikołaj lub fajerwerki, gdy ktoś wyśle świąteczne życzenia';

  @override
  String get themes_title => 'Motywy';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Standardowe kolory, zależą od ustawienia Jasny / Ciemny';

  @override
  String get themes_builtIn => 'Wbudowane';

  @override
  String get themes_holidays => 'Święta';

  @override
  String get themes_holidayAutoSwitch => 'Przełączaj automatycznie';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Używa motywu każdego święta od 17 dni przed nim aż do samego dnia';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Motyw $holiday jest włączony automatycznie. Twój własny motyw wróci po świętach.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Włączony automatycznie';

  @override
  String get themes_myThemes => 'Moje motywy';

  @override
  String get themes_myThemesEmpty =>
      'Stwórz własny motyw, wybierając tło i kolor akcentu.';

  @override
  String get themes_create => 'Utwórz motyw';

  @override
  String get themes_import => 'Importuj motyw';

  @override
  String get themes_importHint => 'Wklej kod motywu';

  @override
  String get themes_importInvalid => 'To nie jest prawidłowy kod motywu';

  @override
  String themes_imported(String name) {
    return 'Dodano motyw „$name”';
  }

  @override
  String get themes_customize => 'Dostosuj kopię';

  @override
  String get themes_copyCode => 'Kopiuj kod motywu';

  @override
  String get themes_codeCopied => 'Skopiowano kod motywu';

  @override
  String themes_deleteConfirm(String name) {
    return 'Usunąć motyw „$name”?';
  }

  @override
  String themes_copyName(String name) {
    return '$name – kopia';
  }

  @override
  String get themes_newTitle => 'Nowy motyw';

  @override
  String get themes_editTitle => 'Edytuj motyw';

  @override
  String get themes_name => 'Nazwa';

  @override
  String get themes_nameRequired => 'Nadaj motywowi nazwę';

  @override
  String get themes_background => 'Tło';

  @override
  String get themes_backgroundHelp => 'Ciemne tło tworzy ciemny motyw';

  @override
  String get themes_accent => 'Akcent';

  @override
  String get themes_accentHelp => 'Przyciski, wyróżnienia i Twoje dymki czatu';

  @override
  String get themes_hexColor => 'Kolor szesnastkowy';

  @override
  String get themes_preview => 'Podgląd';

  @override
  String get themes_previewIncoming => 'Ktoś jest dziś wieczorem w sieci?';

  @override
  String get themes_previewOutgoing => 'Odbiór głośny i wyraźny!';

  @override
  String get themes_previewSwitch => 'Powiadomienia';

  @override
  String get themes_lowContrast =>
      'Kolor akcentu jest słabo widoczny na tym tle';

  @override
  String get themes_saveAndUse => 'Zapisz i użyj';

  @override
  String get themes_icons => 'Ikony';

  @override
  String get themes_iconsHelp =>
      'Dotknij ikony, aby zamienić ją na inną ikonę lub własne zdjęcie';

  @override
  String get themes_iconChanged => 'Zmieniono';

  @override
  String get themes_iconSend => 'Przycisk wysyłania';

  @override
  String get themes_iconRepeater => 'Przekaźniki';

  @override
  String get themes_iconRoom => 'Pokoje';

  @override
  String get themes_iconSensor => 'Czujniki';

  @override
  String get themes_mapMarkers => 'Znaczniki na mapie';

  @override
  String get themes_mapMarkersHelp =>
      'Zamień znaczniki węzłów i swojej pozycji na mapie';

  @override
  String get themes_iconUsePicture => 'Użyj zdjęcia';

  @override
  String get themes_iconReset => 'Użyj domyślnej ikony';

  @override
  String get themes_iconPictureFailed => 'Nie udało się użyć tego zdjęcia';

  @override
  String get themes_exportFile => 'Eksportuj do pliku';

  @override
  String get themes_exportAll => 'Eksportuj moje motywy';

  @override
  String get themes_importFile => 'Importuj z pliku';

  @override
  String get themes_pasteCode => 'Wklej kod motywu';

  @override
  String get themes_exportFailed => 'Nie udało się wyeksportować motywów';

  @override
  String themes_importFileResult(int count) {
    return 'Zaimportowano motywy: $count';
  }

  @override
  String get themes_importFileNone => 'Nie znaleziono motywów w tym pliku';

  @override
  String get chatBackground_title => 'Tło czatu';

  @override
  String get chatBackground_thisChatOnly => 'Tylko w tym czacie';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Twój motyw „$name” ustawia tło w każdym czacie. Wyłącz to w motywie, aby użyć tego tła.';
  }

  @override
  String get chatBackground_none => 'Brak';

  @override
  String get chatBackground_picture => 'Zdjęcie';

  @override
  String get chatBackground_choosePicture => 'Wybierz zdjęcie';

  @override
  String get chatBackground_pictureFailed => 'Nie udało się użyć tego zdjęcia';

  @override
  String get chatBackground_fade => 'Zanikanie';

  @override
  String get themes_chatBackground => 'Tło czatu';

  @override
  String get themes_chatBackgroundHelp =>
      'Pokazywane w czatach, które nie mają własnego tła';

  @override
  String get themes_chatBackgroundEverywhere => 'Użyj w każdym czacie';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Zastępuje też tła ustawione w pojedynczych czatach';

  @override
  String get appSettings_language => 'Język';

  @override
  String get appSettings_languageSystem => 'Domyślny systemowy';

  @override
  String get appSettings_languageEn => 'Angielski';

  @override
  String get appSettings_languageFr => 'Francuski';

  @override
  String get appSettings_languageEs => 'Hiszpański';

  @override
  String get appSettings_languageDe => 'Niemiecki';

  @override
  String get appSettings_languagePl => 'Polski';

  @override
  String get appSettings_languageSl => 'Słoweński';

  @override
  String get appSettings_languagePt => 'Portugalski (Brazylia)';

  @override
  String get appSettings_languagePtPt => 'Portugalski (Portugalia)';

  @override
  String get appSettings_languageIt => 'Włoski';

  @override
  String get appSettings_languageZh => 'Chiński';

  @override
  String get appSettings_languageSv => 'Szwedzki';

  @override
  String get appSettings_languageNl => 'Niderlandzki';

  @override
  String get appSettings_languageSk => 'Słowacki';

  @override
  String get appSettings_languageBg => 'Bułgarski';

  @override
  String get appSettings_languageRu => 'Rosyjski';

  @override
  String get appSettings_languageUk => 'Ukraiński';

  @override
  String get appSettings_languageCs => 'Czeski';

  @override
  String get repeater_pathHashModeOption0 => '0 - 1 bajt';

  @override
  String get repeater_pathHashModeOption1 => '1 - 2 bity';

  @override
  String get repeater_pathHashModeOption2 => '2 - 3 bajty';

  @override
  String get repeater_pathHashModeOption3 => '3 - 4 bajty';

  @override
  String get settings_pathHashModeHelper =>
      'Rozmiar identyfikatora węzła zapisywanego w ścieżce wysyłanych pakietów flood: 1 bajt (256 identyfikatorów, do 64 skoków), 2 bajty (65 tys., do 32 skoków), 3 bajty (16 mln, do 21 skoków). Większe identyfikatory zmniejszają kolizje, ale przekaźniki z oprogramowaniem starszym niż v1.14 odrzucają pakiety z identyfikatorami 2- lub 3-bajtowymi.';

  @override
  String settings_requiresFirmware(String version) {
    return 'Wymaga oprogramowania w wersji $version lub nowszej';
  }

  @override
  String get appSettings_channelMinHops =>
      'Wysyłaj ponownie wiadomości kanału, aż przejdą wystarczająco daleko';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Jeśli Twoja wiadomość nie wraca przez wystarczającą liczbę przekaźników, wyślij ją ponownie. Zużywa więcej czasu w eterze.';

  @override
  String appSettings_channelMinHopsCount(int count) {
    return 'Wymagane skoki: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count razy',
      many: '$count razy',
      few: '$count razy',
      one: '1 raz',
    );
    return 'Wyślij ponownie maksymalnie $_temp0';
  }

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Licz także różne pobliskie przekaźniki';

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count różnego pobliskiego przekaźnika',
      many: '$count różnych pobliskich przekaźników',
      few: '$count różne pobliskie przekaźniki',
      one: '1 pobliski przekaźnik',
    );
    return 'Uznaj wiadomość za wysłaną, gdy powtórzy ją $_temp0, nawet jeśli nie słyszysz, jak idzie dalej.';
  }

  @override
  String get appSettings_enableMessageTracing => 'Włącz śledzenie wiadomości';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Pokaż szczegółowe metadane trasowania i czasu dla wiadomości';

  @override
  String get appSettings_regionOnHopsLine => 'Region obok liczby hopów';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Pokaż region wiadomości kanału w tym samym wierszu co liczba hopów, zamiast pod nią.';

  @override
  String get appSettings_showCompressionIndicator => 'Wskaźnik kompresji';

  @override
  String get appSettings_showCompressionIndicatorSubtitle =>
      'Pokazuje ikonę przy wiadomościach skompresowanych za pomocą SMAZ.';

  @override
  String get appSettings_notifications => 'Powiadomienia';

  @override
  String get appSettings_enableNotifications => 'Włącz Powiadomienia';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Otrzymuj powiadomienia o wiadomościach i rozgłoszeniach.';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Odmowa zezwolenia na powiadomienia';

  @override
  String get appSettings_notificationsEnabled => 'Powiadomienia włączone';

  @override
  String get appSettings_notificationsDisabled => 'Powiadomienia wyłączone';

  @override
  String get appSettings_messageNotifications =>
      'Powiadomienia o wiadomościach';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Pokaż powiadomienie przy otrzymywaniu nowych wiadomości';

  @override
  String get appSettings_batteryOptimization => 'Działanie w tle';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Ustaw w ustawieniach baterii aplikacji NEXIS Mesh opcję „Nie optymalizuj”, aby wiadomości przychodziły w tle';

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
      'Powiadomienia o Wiadomościach na Kanałach';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Pokaż powiadomienie przy odbieraniu wiadomości z kanału';

  @override
  String get appSettings_advertisementNotifications =>
      'Powiadomienia o rozgłoszeniach';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Wyświetl powiadomienie, gdy zostaną wykryte nowe węzły.';

  @override
  String get appSettings_messaging => 'Wiadomości';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Wyczyść ścieżkę po maks. liczbie prób';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Resetuj zapisaną ścieżkę kontaktu, gdy wszystkie próby wysłania się nie powiodą';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Ścieżki zostaną wyczyszczone, gdy wszystkie próby wysłania się nie powiodą';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Ścieżka nie zostanie automatycznie wyczyszczona.';

  @override
  String get appSettings_autoRouteRotation => 'Automatyczna rotacja trasy';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Przy każdej próbie bezpośredniej wypróbuj inną znaną trasę. Późniejsze próby to Flood. Wyłączone zostawia bieżącą ścieżkę kontaktu.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Automatyczne obracanie tras włączone';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Automatyczne obracanie tras wyłączone';

  @override
  String get appSettings_maxMessageRetries =>
      'Maksymalna liczba prób wysłania wiadomości';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Liczba prób ponownego wysłania wiadomości przed oznaczaniem jej jako nieudanej';

  @override
  String appSettings_directRetries(int count) {
    return 'Próby bezpośrednie: $count';
  }

  @override
  String get appSettings_directRetriesSubtitle =>
      'Ile razy próbować znanej trasy. Dostępne także przy wyłączonej automatycznej rotacji trasy.';

  @override
  String appSettings_floodRetries(int count) {
    return 'Próby Flood: $count';
  }

  @override
  String get appSettings_floodRetriesSubtitle =>
      'Ile razy użyć Flood. Flood zużywa więcej czasu antenowego. Przy włączonej rotacji następują po próbach bezpośrednich.';

  @override
  String appSettings_loginAttempts(int count) {
    return 'Próby logowania: $count';
  }

  @override
  String get appSettings_loginAttemptsSubtitle =>
      'Ile razy próbować logowania do przemiennika lub serwera room, zanim aplikacja zrezygnuje.';

  @override
  String get appSettings_repeatersAndRooms => 'Przemienniki i pokoje';

  @override
  String get appSettings_clockSyncAfterLogin =>
      'Synchronizuj zegar przemiennika przy logowaniu';

  @override
  String get appSettings_clockSyncAfterLoginSubtitle =>
      'Po udanym logowaniu do przemiennika wysyłane jest clock sync. Każdy przemiennik może nadal wybrać Domyślnie, Wł. lub Wył.';

  @override
  String get appSettings_loginPasswordAutofocus => 'Uaktywnij pole hasła';

  @override
  String get appSettings_loginPasswordAutofocusSubtitle =>
      'Przy otwieraniu logowania do przemiennika lub pokoju kursor trafia w puste pole hasła. Wyłączenie zostawia okno widoczne, aż dotkniesz pola.';

  @override
  String get appSettings_resetRepeaterRoomSettings =>
      'Resetuj ustawienia przemienników i pokoi';

  @override
  String get appSettings_resetRepeaterRoomSettingsSubtitle =>
      'Przywraca ustawienia w tej sekcji. Wybory zapisane przy poszczególnych przemiennikach zostają.';

  @override
  String get appSettings_repeaterRoomSettingsReset =>
      'Ustawienia przemienników i pokoi zresetowane';

  @override
  String get appSettings_ipfsImageLinks => 'Konfiguracja dostawcy IPFS';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Wysyłanie obrazów z URL (lub plików) przez dostawcę IPFS; odbiór przez domyślną bramkę';

  @override
  String get appSettings_loadLinkImages => 'Wczytuj obrazy z linków';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Pokazuj obrazy z linków w wiadomościach. Wczytanie obrazu ujawnia Twój adres IP witrynie, która go hostuje.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Domyślnie pokazuj obrazy z linków we wszystkich czatach';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Wczytuj obrazy z linków w każdym czacie, chyba że je tam wyłączono. Ujawnia to Twój adres IP hostom obrazów w każdym czacie.';

  @override
  String get appSettings_publicIpfsGateway => 'Publiczna bramka';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Wyłączona';

  @override
  String get appSettings_ipfsGatewayCustom => 'Własna (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Dostawca wysyłania';

  @override
  String get appSettings_uploadIpfsGateway => 'Bramka wysyłania';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Bramka do udostępniania obrazu lub pliku jako linku URL. Zostaw puste, aby użyć formatu ipfs:, którego inni klienci mogą nie otworzyć.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Punkt końcowy wysyłania';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'Punkt końcowy API używany do wysyłania plików';

  @override
  String get appSettings_uploadIpfsApiKey => 'Klucz API wysyłania';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Publiczna bramka pobiera obrazy w formacie ipfs:. Bramka wysyłania służy do tworzenia linków udostępniania wysłanych obrazów lub plików z URL.';

  @override
  String get appSettings_battery => 'Bateria';

  @override
  String get appSettings_batteryChemistry => 'Chemia Baterii';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Ustaw dla urządzenia ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Połącz się z urządzeniem, aby wybrać';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3,0-4,2V)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2,6-3,65 V)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3,0-4,2V)';

  @override
  String get appSettings_batteryLipoHv => 'Bateria LiPo HV (3,0-4,35 V)';

  @override
  String get appSettings_mapDisplay => 'Wyświetlanie mapy';

  @override
  String get appSettings_showRepeaters => 'Pokaż przekaźniki';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Wyświetl węzły przekaźników na mapie';

  @override
  String get appSettings_showChatNodes => 'Pokaż Węzły Rozmowy';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Wyświetl węzły czatu na mapie';

  @override
  String get appSettings_showOtherNodes => 'Pokaż inne węzły';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Wyświetl inne typy węzłów na mapie';

  @override
  String get appSettings_showOnlineLinks => 'Pokaż połączenia z mapy online';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Wyświetlaj linie połączeń między węzłami z mapy online';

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
  String get appSettings_timeFilter => 'Filtrowanie Czasu';

  @override
  String get appSettings_timeFilterShowAll => 'Pokaż wszystkie węzły';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Pokaż węzły z ostatnich $hours godzin';
  }

  @override
  String get appSettings_mapTimeFilter => 'Filtr czasu mapy';

  @override
  String get appSettings_showNodesDiscoveredWithin => 'Pokaż węzły odkryte w:';

  @override
  String get appSettings_allTime => 'Cały czas';

  @override
  String get appSettings_lastHour => 'Ostatnia godzina';

  @override
  String get appSettings_last6Hours => 'Ostatnie 6 godzin';

  @override
  String get appSettings_last24Hours => 'Ostatnie 24 godziny';

  @override
  String get appSettings_lastWeek => 'Ostatni tydzień';

  @override
  String get appSettings_linkedImages => 'Download linked images on Wi-Fi';

  @override
  String get appSettings_linkedImagesSubtitle =>
      'A link to a picture (.jpg, .png, .gif, .webp, .bmp) in any chat shows the picture while the phone is on Wi-Fi. The picture\'s server sees your address. Chats with URL images turned on show them on mobile data too.';

  @override
  String get appSettings_rasterTileSource => 'Źródło kafelków rastrowych';

  @override
  String get appSettings_stadiaEndpoint => 'Punkt końcowy Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Klucz API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Wymagane do korzystania ze Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Skonfigurowano: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Wprowadź swój klucz API Stadia Maps. Aplikacja używa go do żądań kafelków rastrowych.';

  @override
  String get appSettings_offlineMapCache => 'Pamięć podręczna map offline';

  @override
  String get appSettings_openLinksDirectly => 'Open web links without asking';

  @override
  String get appSettings_openLinksDirectlySubtitle =>
      'Tapping a link written out in full (http:// or https://) opens it straight away. Anything that could be disguised, like an address without http://, an unusual or look-alike name, or a hidden username, still asks first.';

  @override
  String get appSettings_unitsTitle => 'Jednostki';

  @override
  String get appSettings_unitsMetric => 'Metryczne (m / km)';

  @override
  String get appSettings_unitsImperial => 'Imperialne (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Nie wybrano żadnego obszaru.';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Wybrany obszar (skala $minZoom-$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Naprawianie błędów';

  @override
  String get appSettings_appDebugLogging => 'Logowanie Debugowania Aplikacji';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Rejestruj komunikaty debugowania aplikacji w celu diagnozowania problemów.';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Logowanie debugowania aplikacji włączone';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Logowanie debugowania aplikacji wyłączone.';

  @override
  String get contacts_title => 'Kontakty';

  @override
  String get contacts_noContacts => 'Brak jeszcze kontaktów.';

  @override
  String get contacts_contactsWillAppear =>
      'Kontakty będą wyświetlane, gdy urządzenia nadają rozgłoszenia.';

  @override
  String get contacts_unread => 'Nieprzeczytane';

  @override
  String get contacts_searchContactsNoNumber => 'Wyszukaj kontakty...';

  @override
  String contacts_searchContacts(int number, String str) {
    String _temp0 = intl.Intl.pluralLogic(
      number,
      locale: localeName,
      other: 'kontaktu',
      many: 'kontaktów',
      few: 'kontakty',
      one: 'kontakt',
    );
    return 'Wyszukaj $number$str $_temp0...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Wyszukaj $number$str ulubione...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Wyszukaj $number$str Użytkowników...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Wyszukaj $number$str przekaźników...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Wyszukaj $number$str serwerów Room...';
  }

  @override
  String get contacts_noUnreadContacts => 'Brak nieprzeczytanych kontaktów';

  @override
  String get contacts_noContactsFound =>
      'Brak znalezionych kontaktów ani grup.';

  @override
  String get contacts_storageFull =>
      'Pamięć kontaktów w węźle jest pełna. Nowe węzły nie mogą być dodane, dopóki nie usuniesz kontaktów.';

  @override
  String get contacts_deleteContact => 'Usuń Kontakt';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Usunąć $contactName z kontaktów?';
  }

  @override
  String get contacts_removeFromContacts => 'Usuń z kontaktów';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName trafi do Odkrytych kontaktów. Historia czatu zostanie usunięta.';
  }

  @override
  String get contacts_keepChatHistory => 'Zachowaj historię czatu';

  @override
  String get contacts_remove => 'Usuń';

  @override
  String get contacts_removeAutoAddNote =>
      'Twoje radio automatycznie dodaje ten typ kontaktu, więc wróci przy następnym rozgłoszeniu. Wyłącz automatyczne dodawanie w ustawieniach Kontaktów, aby go usunąć na stałe.';

  @override
  String get contacts_removeFailed =>
      'Radio nie potwierdziło usunięcia. Kontakt nie został usunięty.';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Odkryte w pobliżu ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Węzły, które słyszy Twoje radio, ale nie zostały jeszcze dodane, znajdziesz w Odkrytych kontaktach';

  @override
  String get contacts_manageRepeater => 'Zarządzaj przekaźnikiem';

  @override
  String get contacts_manageRoom => 'Zarządzaj Serwerem Pokoju';

  @override
  String get contacts_roomLogin => 'Logowanie do pokoju';

  @override
  String get contacts_openChat => 'Otwórz czat';

  @override
  String get contacts_editGroup => 'Edytuj Grupę';

  @override
  String get contacts_deleteGroup => 'Usuń Grupę';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Usuń \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Nowa Grupa';

  @override
  String get contacts_moreOptions => 'Więcej opcji';

  @override
  String get contacts_searchOpen => 'Wyszukaj kontakty';

  @override
  String get contacts_searchClose => 'Zaawansowane wyszukiwanie';

  @override
  String get contacts_groupName => 'Nazwa grupy';

  @override
  String get contacts_groupNameRequired => 'Nazwa grupy jest wymagana';

  @override
  String get contacts_groupNameReserved => 'Ta nazwa grupy jest zastrzeżona';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Grupa \"$name\" już istnieje';
  }

  @override
  String get contacts_filterContacts => 'Filtruj kontakty...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Brak pasujących kontaktów do Twojego filtra';

  @override
  String get contacts_noMembers => 'Brak członków';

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
    return 'Obecni członkowie ($count)';
  }

  @override
  String get contacts_groupAddContacts => 'Dodaj kontakty';

  @override
  String contacts_groupRemoveMember(String name) {
    return 'Usuń $name z grupy';
  }

  @override
  String contacts_groupAddMember(String name) {
    return 'Dodaj $name do grupy';
  }

  @override
  String get contacts_lastSeenNow => 'niedawno';

  @override
  String get contacts_lastSeenNever => 'jeszcze niesłyszany';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '~ $minutes min';
  }

  @override
  String get contacts_lastSeenHourAgo => '~ 1 godz.';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '~ $hours godz.';
  }

  @override
  String get contacts_lastSeenDayAgo => '~ 1 dzień';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '~ $days dni';
  }

  @override
  String get contact_info => 'Informacje kontaktowe';

  @override
  String get contact_settings => 'Ustawienia kontaktowe';

  @override
  String get contact_telemetry => 'Telemetryka';

  @override
  String get contact_lastSeen => 'Ostatnio widziany';

  @override
  String get contact_clearChat => 'Wyczyść czat';

  @override
  String get contact_teleBase => 'Baza telemetryczna';

  @override
  String get contact_teleBaseSubtitle =>
      'Pozwól na udostępnianie poziomu naładowania baterii i podstawowych danych telemetrycznych';

  @override
  String get contact_teleLoc => 'Lokalizacja telemetryczna';

  @override
  String get contact_teleLocSubtitle =>
      'Zezwalaj na udostępnianie danych lokalizacji';

  @override
  String get contact_teleEnv => 'Środowisko telemetryczne';

  @override
  String get contact_teleEnvSubtitle =>
      'Zezwalaj na udostępnianie danych czujników środowiskowych';

  @override
  String get channels_title => 'Kanały';

  @override
  String get channels_noChannelsConfigured => 'Brak skonfigurowanych kanałów';

  @override
  String get channels_addPublicChannel => 'Dodaj kanał publiczny';

  @override
  String get channels_searchChannels => 'Wyszukaj kanały...';

  @override
  String get channels_noChannelsFound => 'Brak znalezionych kanałów';

  @override
  String channels_channelIndex(int index) {
    return 'Kanał $index';
  }

  @override
  String get channels_public => 'Publiczny';

  @override
  String channels_via(String path) {
    return 'via $path';
  }

  @override
  String get channels_private => 'Prywatny';

  @override
  String get channels_hashtag => 'Hashtag';

  @override
  String get channels_addSectionJoin => 'Dołącz do istniejącego';

  @override
  String get channels_addSectionCreate => 'Utwórz nowy';

  @override
  String get channels_dragToReorder => 'Przeciągnij, aby zmienić kolejność';

  @override
  String get channels_editChannel => 'Edytuj kanał';

  @override
  String get channels_notificationSettings => 'Ustawienia powiadomień';

  @override
  String get channels_notifyAll => 'Wszystkie wiadomości';

  @override
  String get channels_notifyMentionsOnly => 'Tylko wzmianki';

  @override
  String get channels_notifyNone => 'Wyciszone';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Powiadomienia: $mode';
  }

  @override
  String get channels_muteChannel => 'Wycisz kanał';

  @override
  String get channels_unmuteChannel => 'Wyłącz wyciszenie kanału';

  @override
  String get channels_deleteChannel => 'Usuń kanał';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Usuń \"$name\"? Nie można tego cofnąć.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Nie udało się usunąć kanału \"$name\"';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Kanał \"$name\" usunięto';
  }

  @override
  String get channels_addChannel => 'Dodaj Kanał';

  @override
  String get channels_channelIndexLabel => 'Indeks kanału';

  @override
  String get channels_channelName => 'Nazwa kanału';

  @override
  String get channels_usePublicChannel => 'Użyj kanału publicznego';

  @override
  String get channels_standardPublicPsk => 'Standardowy publiczny PSK';

  @override
  String get channels_pskHex => 'PSK (heksadecymalne)';

  @override
  String get channels_generateRandomPsk => 'Wygeneruj losowy klucz PSK';

  @override
  String get channels_enterChannelName => 'Proszę podać nazwę kanału.';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK musi składać się z 32 znaków szesnastkowych.';

  @override
  String channels_channelAdded(String name) {
    return 'Kanał \"$name\" dodany';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Edytuj Kanał $index';
  }

  @override
  String get channels_cyr2latSettingsHeading => 'Ustawienia Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Lista zamian';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Edytuj konfigurację JSON zamiany znaków';

  @override
  String get channels_cyr2latSettingsDialogHint => 'Mapa zamian JSON';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Nieprawidłowy JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Kanał \"$name\" został zaktualizowany';
  }

  @override
  String get settings_cyr2latProfileAdd => 'Dodaj profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Nazwa profilu';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Nazwa profilu nie może być pusta';

  @override
  String get settings_cyr2latProfileAdded => 'Profil dodano pomyślnie';

  @override
  String get settings_cyr2latProfileUpdated =>
      'Profil został pomyślnie zaktualizowany';

  @override
  String get settings_cyr2latProfileEdit => 'Edytuj profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Usuń profil Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted =>
      'Profil został pomyślnie usunięty';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Czy na pewno chcesz usunąć profil \"$name\"?';
  }

  @override
  String get channels_publicChannelAdded => 'Kanał publiczny dodany';

  @override
  String get channels_noFreeSlots => 'Wszystkie miejsca na kanały są zajęte';

  @override
  String get channels_sortBy => 'Sortuj po';

  @override
  String get channels_sortManual => 'Ręczna';

  @override
  String get channels_sortAZ => 'Od A do Z';

  @override
  String get channels_sortLatestMessages => 'Najnowsze wiadomości';

  @override
  String get channels_sortUnread => 'Nieprzeczytane';

  @override
  String get channels_createPrivateChannel => 'Utwórz Prywatny Kanał';

  @override
  String get channels_createPrivateChannelDesc =>
      'Zabezpieczone kluczem szyfrowym.';

  @override
  String get channels_joinPrivateChannel => 'Dołącz do Prywatnego Kanału';

  @override
  String get channels_joinPrivateChannelDesc => 'Ręcznie wprowadź klucz tajny.';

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
  String get channels_joinPublicChannel => 'Dołącz do kanału publicznego.';

  @override
  String get channels_joinPublicChannelDesc =>
      'Każdy może dołączyć do tego kanału.';

  @override
  String get channels_joinHashtagChannel =>
      'Dołącz do kanału oznaczanego hashtagiem';

  @override
  String get channels_joinHashtagChannelDesc =>
      'Każdy może dołączyć do kanałów z hashtagami.';

  @override
  String get channels_scanQrCode => 'Skanuj kod QR';

  @override
  String get channels_scanQrCodeComingSoon => 'Wkrótce';

  @override
  String get channels_scanQrCodeDesc =>
      'Dołącz do kanału lub społeczności za pomocą kodu QR.';

  @override
  String get channels_scanQrInstructions =>
      'Skieruj aparat na kod QR kanału lub społeczności';

  @override
  String get channels_invalidQrCode =>
      'To nie jest kod QR kanału ani społeczności MeshCore';

  @override
  String get channels_joinChannelTitle => 'Dołącz do kanału';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Dodać \"$name\" do Twojego radia?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '\"$name\" jest już w Twoim radiu';
  }

  @override
  String get channels_enterHashtag => 'Wprowadź hashtag';

  @override
  String get channels_hashtagHint => 'np. #zespół';

  @override
  String channels_regionSetTo(String region) {
    return 'Region: $region';
  }

  @override
  String get channels_regionNotSet => 'Region: brak';

  @override
  String get channels_regionSelect_Title => 'Wybierz region';

  @override
  String get channels_clearRegion => 'Przejrzyste obszar';

  @override
  String get channels_regionDefaultSuffix => '(domyślny)';

  @override
  String get channels_regionRadioDefaultSuffix => '(domyślny radia)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'To radio wysyła floody bez regionu w swoim regionie domyślnym: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Wiadomości flood na tym kanale będą przekazywane tylko przez przekaźniki z wybranego regionu.';

  @override
  String get channels_regionEmpty => 'Nie ma jeszcze regionów.';

  @override
  String get channels_manageRegions => 'Zarządzaj regionami';

  @override
  String get chat_noMessages => 'Brak jeszcze wiadomości';

  @override
  String get chatSearch_tooltip => 'Szukaj wiadomości';

  @override
  String get chat_addEmoji => 'Add emoji';

  @override
  String get chatSearch_hint => 'Szukaj wiadomości';

  @override
  String get chatSearch_close => 'Zamknij wyszukiwanie';

  @override
  String chatSearch_resultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyniku',
      many: '$count wyników',
      few: '$count wyniki',
      one: '$count wynik',
    );
    return '$_temp0';
  }

  @override
  String get chatSearch_noResults => 'Brak pasujących wiadomości';

  @override
  String get chatSearch_noResultsHint =>
      'Spróbuj innego słowa lub sprawdź pisownię';

  @override
  String get chatSearch_jumpFailed => 'Nie znaleziono tej wiadomości w czacie';

  @override
  String get chat_sendMessage => 'Wyślij wiadomość';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Wyślij wiadomość do $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Wyślij wiadomość, aby rozpocząć.';

  @override
  String get chat_sendPhoto => 'Send a photo';

  @override
  String get chat_sendVideo => 'Send a video';

  @override
  String get chat_originalMessageNotFound =>
      'Błąd: Nie znaleziono oryginalnego komunikatu';

  @override
  String chat_replyingTo(String name) {
    return 'Odpowiadanie na $name';
  }

  @override
  String get chat_resend => 'Wyślij ponownie';

  @override
  String chat_replyTo(String name) {
    return 'Odpowiedz do $name';
  }

  @override
  String get chat_location => 'Lokalizacja';

  @override
  String get chat_typeMessage => 'Wpisz wiadomość...';

  @override
  String get chat_futureTimestampWarning =>
      'Czas tej wiadomości jest w przyszłości, więc zegar nadawcy może być błędny. Wiadomość jest pokazana w kolejności odbioru.';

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
    return 'Wiadomość jest za długa (maksymalnie $maxBytes bajtów).';
  }

  @override
  String get chat_messageCopied => 'Wiadomość skopiowana';

  @override
  String get chat_messageDeleted => 'Wiadomość usunięta';

  @override
  String get chat_bookmark => 'Dodaj zakładkę';

  @override
  String get chat_removeBookmark => 'Usuń zakładkę';

  @override
  String get chat_showBookmarks => 'Pokaż zakładki';

  @override
  String get bookmarks_title => 'Zakładki';

  @override
  String get bookmarks_empty => 'Brak wiadomości w zakładkach';

  @override
  String get bookmarks_channel => 'Kanał';

  @override
  String get bookmarks_contact => 'Kontakt';

  @override
  String get bookmarks_remove => 'Usuń zakładkę';

  @override
  String get chat_selectMessages => 'Wybierz wiadomości';

  @override
  String chat_selectedCount(int count) {
    return 'Wybrano: $count';
  }

  @override
  String get chat_selectAll => 'Zaznacz wszystko';

  @override
  String get chat_clearSelection => 'Wyczyść zaznaczenie';

  @override
  String get chat_deleteSelectedTitle => 'Usunąć wiadomości?';

  @override
  String chat_deleteSelectedConfirm(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunąć $count wiadomości z tego urządzenia?',
      many: 'Usunąć $count wiadomości z tego urządzenia?',
      few: 'Usunąć $count wiadomości z tego urządzenia?',
      one: 'Usunąć 1 wiadomość z tego urządzenia?',
    );
    return '$_temp0';
  }

  @override
  String chat_messagesDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count wiadomości',
      many: 'Usunięto $count wiadomości',
      few: 'Usunięto $count wiadomości',
      one: 'Usunięto 1 wiadomość',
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
      other: 'Oznaczono $count wiadomości jako spam',
      many: 'Oznaczono $count wiadomości jako spam',
      few: 'Oznaczono $count wiadomości jako spam',
      one: 'Oznaczono 1 wiadomość jako spam',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_markedNotSpamCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oznaczono $count wiadomości jako nie spam',
      many: 'Oznaczono $count wiadomości jako nie spam',
      few: 'Oznaczono $count wiadomości jako nie spam',
      one: 'Oznaczono 1 wiadomość jako nie spam',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Ponawianie wiadomości';

  @override
  String chat_retryCount(int current, int max) {
    return 'Próba $current/$max';
  }

  @override
  String get chat_selectSendAction => 'Wybierz czynność wysyłania';

  @override
  String get chat_sendGif => 'Wyślij GIF';

  @override
  String get chat_shareMyLocation => 'Udostępnij moją lokalizację';

  @override
  String get chat_showComposerButtons => 'Show photo and voice buttons';

  @override
  String get chat_noRadioLocation =>
      'Twoje radio nie ma ustawionej lokalizacji';

  @override
  String get chat_removeGif => 'Usuń GIF';

  @override
  String get chat_cancelReply => 'Anuluj odpowiedź';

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
  String get chat_sendImageLora => 'Wyślij obraz przez MeshCore';

  @override
  String get chat_sendImageIpfs => 'Wyślij obraz lub plik przez IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Wysyłanie przez IPFS nie powiodło się: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Najpierw skonfiguruj dostawcę wysyłania IPFS w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Wybrany plik jest pusty.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Punkt końcowy wysyłania IPFS musi być pełnym adresem http:// lub https://. Sprawdź go w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Pinata wymaga klucza API lub JWT. Dodaj go w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Filebase wymaga tokenu API. Dodaj go w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Punkt końcowy wysyłania Kubo musi kończyć się na /api/v0/add. Sprawdź go w Ustawieniach aplikacji.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Za mało miejsca na link do obrazu. Skróć wiadomość i spróbuj ponownie.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Link do obrazu dodano, ale wiadomość jest teraz za długa. Skróć ją przed wysłaniem.';

  @override
  String get chat_imagePickFailed => 'Nie mogłem otworzyć tego obrazu';

  @override
  String get chat_receivedGif => 'Otrzymano GIF';

  @override
  String get chat_reply => 'Odpowiedz';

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
  String get chat_addReaction => 'Dodaj Reakcję';

  @override
  String get chat_me => 'Ja';

  @override
  String get reaction_report => 'Reakcje Emoji';

  @override
  String get emojiCategorySmileys => 'Emoji';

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
  String get emojiCategoryGestures => 'Gesty';

  @override
  String get emojiCategoryHearts => 'Serca';

  @override
  String get emojiCategoryObjects => 'Obiekty';

  @override
  String get gifPicker_title => 'Wybierz GIF';

  @override
  String get gifPicker_searchHint => 'Wyszukaj GIF-y...';

  @override
  String get gifPicker_poweredBy => 'Zasilane przez GIPHY';

  @override
  String get gifPicker_noGifsFound => 'Nie znaleziono GIF-ów';

  @override
  String get gifPicker_failedLoad => 'Nie udało się załadować GIF-ów';

  @override
  String get gifPicker_failedSearch => 'Nie udało się znaleźć GIF-ów';

  @override
  String get gifPicker_noInternet => 'Brak połączenia internetowego';

  @override
  String get debugLog_appTitle => 'Log Wykonywania Aplikacji';

  @override
  String get debugLog_bleTitle => 'Log błędów BLE';

  @override
  String get debugLog_copyLog => 'Kopiuj log';

  @override
  String get debugLog_clearLog => 'Wyczyść dziennik';

  @override
  String get debugLog_copied => 'Skopiowano dziennik debugowania';

  @override
  String get debugLog_bleCopied => 'Skopiowany log BLE';

  @override
  String get debugLog_noEntries => 'Nie ma jeszcze żadnych logów debugowania.';

  @override
  String get debugLog_enableInSettings =>
      'Włącz logowanie debugowania aplikacji w ustawieniach';

  @override
  String get debugLog_frames => 'Ramki';

  @override
  String get debugLog_rawLogRx => 'Surowy log RX';

  @override
  String get debugLog_noBleActivity => 'Brak aktywności BLE.';

  @override
  String debugFrame_length(int count) {
    return 'Długość ramy: $count bajtów';
  }

  @override
  String debugFrame_command(String value) {
    return 'Polecenie: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Wiadomość tekstowa:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Docelowy klucz publiczny: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Znacznik czasu: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Flagi: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Typ tekstu: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'Interfejs wiersza poleceń';

  @override
  String get debugFrame_textTypePlain => 'Zwykły';

  @override
  String debugFrame_text(String text) {
    return '- Tekst: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Zrzut hex:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'skoków',
      many: 'skoków',
      few: 'skoki',
      one: 'skok',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Usuń ścieżkę';

  @override
  String get chat_repeaterPathMainMesh => 'Main mesh';

  @override
  String get chat_repeaterPathMediaMesh => 'MediaMesh';

  @override
  String get chat_repeaterPathRadioUnknown => 'Radio not reported';

  @override
  String get chat_noPathHistoryYet =>
      'Brak historii ścieżek.\nWyślij wiadomość, aby odkryć ścieżki.';

  @override
  String get chat_pathCleared =>
      'Ścieżka wyczyszczona. Następna wiadomość odnajdzie trasę.';

  @override
  String get chat_fullPath => 'Pełna ścieżka';

  @override
  String get routing_title => 'Planowanie tras';

  @override
  String get routing_modeAuto => 'Auto';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeManual => 'Ręcznie';

  @override
  String get routing_modeDirect => 'Bezpośrednio';

  @override
  String get routing_modeAutoHint =>
      'Automatycznie wybiera najlepszą znaną ścieżkę, a gdy żadnej nie zna, używa flood.';

  @override
  String get routing_modeFloodHint =>
      'Transmisje za pośrednictwem każdego repeatera. Najbardziej niezawodna metoda, ale zużywa więcej czasu transmisji.';

  @override
  String get routing_modeManualHint =>
      'Zawsze prowadzi dokładnie po trasie, którą określiłeś.';

  @override
  String get routing_modeDirectHint =>
      'Zawsze wysyła prosto do tego kontaktu, bez przeskoków przez repeatery. Użyj, gdy kontakt jest w zasięgu radia.';

  @override
  String get routing_currentRoute => 'Obecna trasa';

  @override
  String get routing_directNoHops =>
      'Bezpośrednio – bez pośrednictwa repeaterów';

  @override
  String get routing_noPathYet =>
      'Na razie nie ma żadnej ścieżki. Komunikacja trwa do momentu, gdy zostanie odkryta trasa.';

  @override
  String get routing_floodBroadcast =>
      'Transmisja za pośrednictwem każdego urządzenia powielającego';

  @override
  String get routing_editPath => 'Edytuj ścieżkę';

  @override
  String get routing_forgetPath => 'Zapomnij o ścieżce';

  @override
  String get routing_knownPaths => 'Znane trasy';

  @override
  String get routing_knownPathsHint =>
      'Wybierz ścieżkę, aby przełączyć się na nią.';

  @override
  String get routing_inUse => 'W użyciu';

  @override
  String get routing_qualityStrong => 'Silny pierwszy skok';

  @override
  String get routing_qualityGood => 'Świetny początek';

  @override
  String get routing_qualityFair => 'Świetny pierwszy krzak';

  @override
  String get routing_qualityWorked => 'Zostało dostarczone';

  @override
  String get routing_qualityFlood => 'Usłyszano przez flood';

  @override
  String get routing_qualityUntested => 'Nieużywany';

  @override
  String routing_lastWorked(String when) {
    return 'pracował $when';
  }

  @override
  String get routing_neverWorked => 'nigdy nie zostało potwierdzone';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return '$successes dostarczono, $failures nie powiodło się';
  }

  @override
  String get routing_floodDelivery => 'Dostawa flood';

  @override
  String get pathEditor_title => 'Stworzenie ścieżki';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count z 64 skoków';
  }

  @override
  String get pathEditor_noHops =>
      'Nie dodano jeszcze żadnych skoków. Stuknij przekaźniki poniżej, aby dodać je w kolejności, lub zapisz bez skoków, aby wysłać bezpośrednio.';

  @override
  String get pathEditor_addHops => 'Dodawaj skoki w kolejności.';

  @override
  String get pathEditor_searchRepeaters => 'Funkcje powtarzania';

  @override
  String get pathEditor_advancedHex =>
      'Zaawansowane: ścieżka w formacie szesnastkowym';

  @override
  String get pathEditor_hexLabel => 'Prefiksy heksadecymalne';

  @override
  String pathEditor_hexHelper(int count) {
    return '$count znaki szesnastkowe na każdym kroku, oddzielone przecinkami';
  }

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Nieprawidłowe: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Maksymalnie 64 hopów';

  @override
  String get pathEditor_usePath => 'Użyj tej ścieżki.';

  @override
  String get pathEditor_removeHop => 'Usuń skok';

  @override
  String get pathEditor_unknownHop => 'Nieznany repeater';

  @override
  String get chat_pathSavedLocally =>
      'Zapisano lokalnie. Połącz się, aby zsynchronizować.';

  @override
  String get chat_pathDeviceConfirmed => 'Urządzenie potwierdzone.';

  @override
  String get chat_pathDeviceNotConfirmed =>
      'Urządzenie nie zostało jeszcze potwierdzone.';

  @override
  String get chat_type => 'Typ';

  @override
  String get chat_path => 'Ścieżka';

  @override
  String get chat_viewPathOnMap => 'Pokaż ścieżkę na mapie';

  @override
  String get chat_publicKey => 'Klucz Publiczny';

  @override
  String get chat_floodForced => 'Flood (wymuszony)';

  @override
  String get chat_directForced => 'Bezpośrednio (wymuszono)';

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
    return '$count skoków (wymuszonych)';
  }

  @override
  String get chat_floodAuto => 'Flood (automatyczny)';

  @override
  String get chat_direct => 'Bezpośrednio';

  @override
  String get chat_poiShared => 'Wspólny POI';

  @override
  String get contactShare_headerOutgoing => 'Udostępniono kontakt';

  @override
  String get contactShare_headerIncoming => 'Udostępnił(a) kontakt';

  @override
  String get contactShare_add => 'Dodaj kontakt';

  @override
  String get contactShare_adding => 'Dodawanie kontaktu...';

  @override
  String get contactShare_saved => 'Zapisano';

  @override
  String get contactShare_addAgain => 'Dodaj ponownie';

  @override
  String get contactShare_isYou => 'To Ty';

  @override
  String get contactShare_shareAction => 'Udostępnij kontakt';

  @override
  String get contactShare_pickerTitle => 'Udostępnij kontakt';

  @override
  String get contactShare_myContact => 'Mój kontakt';

  @override
  String get contactShare_searchHint => 'Szukaj kontaktów';

  @override
  String get contactShare_noContacts => 'Nie znaleziono kontaktów';

  @override
  String contactShare_preview(String name) {
    return 'Udostępniony kontakt: $name';
  }

  @override
  String contactShare_notification(String name) {
    return 'Udostępnił(a) kontakt: $name';
  }

  @override
  String chat_unread(int count) {
    return 'Nieprzeczytane: $count';
  }

  @override
  String get chat_markAsUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get chat_newMessages => 'Nowe wiadomości';

  @override
  String get chat_today => 'Dzisiaj';

  @override
  String get chat_yesterday => 'Wczoraj';

  @override
  String get chat_openLink => 'Otworzyć link?';

  @override
  String get chat_openLinkConfirmation =>
      'Czy chcesz otworzyć ten link w przeglądarce?';

  @override
  String get chat_open => 'Otwórz';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Nie można otworzyć linku: $url';
  }

  @override
  String chat_dayChanged(String date) {
    return 'Day changed to $date';
  }

  @override
  String get chat_invalidLink => 'Nieprawidłowy format linku';

  @override
  String get map_title => 'Mapa';

  @override
  String get map_searchHint => 'Wyszukaj nazwę lub identyfikator węzła';

  @override
  String get map_activity => 'Aktywność';

  @override
  String get map_online => 'Online';

  @override
  String get map_recent => 'Ostatnie';

  @override
  String get map_stale => 'Nieaktualne';

  @override
  String get map_visible => 'Widoczny';

  @override
  String get map_hidden => 'Ukryty';

  @override
  String get map_centerOnNode => 'Wyśrodkuj na węźle';

  @override
  String get map_centerOnMe => 'Wyśrodkuj na mojej lokalizacji';

  @override
  String get map_details => 'Szczegóły';

  @override
  String get map_noGps => 'Brak GPS';

  @override
  String get map_noResults => 'Brak pasujących węzłów';

  @override
  String get map_lineOfSight => 'Linia wzroku';

  @override
  String get map_losScreenTitle => 'Linia wzroku';

  @override
  String get map_noNodesWithLocation => 'Brak węzłów z danymi lokalizacyjnymi';

  @override
  String get map_noNodesLocationHint =>
      'Brak węzłów z ostatnią lokalizacją. Poszerz filtr czasu lub ustaw własną lokalizację w Ustawieniach.';

  @override
  String get map_nodesNeedGps =>
      'Węzły muszą udostępniać swoje współrzędne GPS,\naby pojawić się na mapie.';

  @override
  String map_nodesCount(int count) {
    return 'Węzły: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Pinezki: $count';
  }

  @override
  String get map_chat => 'Rozmowa';

  @override
  String get map_repeater => 'Przekaźnik';

  @override
  String get map_room => 'Pokój';

  @override
  String get map_sensor => 'Czujnik';

  @override
  String get map_pinDm => 'Pinezka (DM)';

  @override
  String get map_pinPrivate => 'Pinezka (prywatna)';

  @override
  String get map_pinPublic => 'Pinezka (publiczna)';

  @override
  String get map_lastSeen => 'Ostatni raz widziany';

  @override
  String get map_from => 'Od';

  @override
  String get map_source => 'Źródło';

  @override
  String get map_flags => 'Flagi';

  @override
  String get map_type => 'Type';

  @override
  String get map_path => 'Ścieżka';

  @override
  String get map_location => 'Lokalizacja';

  @override
  String get map_estLocation => 'Szac. lokalizacja';

  @override
  String get map_publicKey => 'Klucz publiczny';

  @override
  String get map_publicKeyPrefixHint => 'e.g. ab12';

  @override
  String get map_shareMarkerHere => 'Udostępnij znacznik tutaj';

  @override
  String get map_setAsMyLocation => 'Ustaw jako moją lokalizację';

  @override
  String get map_pinLabel => 'Etykieta pinezki';

  @override
  String get map_label => 'Etykieta';

  @override
  String get map_labelUpdateHint =>
      'Użycie tej samej etykiety co wcześniej zaktualizuje znacznik u odbiorców korzystających z MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Punkt zainteresowań';

  @override
  String get map_sendToContact => 'Wyślij do kontaktu';

  @override
  String get map_sendToChannel => 'Wyślij do kanału';

  @override
  String get map_noChannelsAvailable => 'Brak dostępnych kanałów';

  @override
  String get map_publicLocationShare => 'Udostępnij lokalizację publicznie';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Zamierzasz udostępnić lokalizację w $channelLabel. Ten kanał jest publiczny i każdy z PSK może go zobaczyć.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Połącz się z urządzeniem, aby udostępniać znaczniki.';

  @override
  String get map_filterNodes => 'Filtruj Węzły';

  @override
  String get map_nodeTypes => 'Typy węzłów';

  @override
  String get map_chatNodes => 'Węzły czatu';

  @override
  String get map_repeaters => 'Przekaźniki';

  @override
  String get map_otherNodes => 'Inne węzły';

  @override
  String get map_showOnlineLinks => 'Pokaż połączenia z mapy online';

  @override
  String get map_rooms => 'Rooms';

  @override
  String get map_sensors => 'Sensors';

  @override
  String get map_showOverlaps => 'Nakładające się klucze przekaźników';

  @override
  String get map_keyPrefix => 'Prefiks klucza';

  @override
  String get map_filterByKeyPrefix => 'Filtruj po prefiksie klucza';

  @override
  String get map_publicKeyPrefix => 'Prefiks klucza publicznego';

  @override
  String get map_markers => 'Znaczniki';

  @override
  String get map_showSharedMarkers => 'Pokaż udostępnione znaczniki.';

  @override
  String get map_showGuessedLocations =>
      'Pokaż przypuszczalne lokalizacje węzłów';

  @override
  String get map_clusterNodes => 'Grupuj pobliskie węzły';

  @override
  String get map_groupChip => 'Grupy';

  @override
  String get map_clusterNodesSubtitle =>
      'Przy małym powiększeniu pobliskie węzły są pokazywane jako jedno numerowane kółko';

  @override
  String get map_showDiscoveryContacts => 'Pokaż odkryte kontakty';

  @override
  String get map_guessedLocation => 'Przypuszczalna lokalizacja';

  @override
  String get map_lastSeenTime => 'Ostatni raz widziany';

  @override
  String get map_sharedPin => 'Udostępniona pinezka';

  @override
  String get map_sharedAt => 'Udostępnione';

  @override
  String get map_joinRoom => 'Dołącz do pokoju';

  @override
  String get map_manageRepeater => 'Zarządzaj przekaźnikiem';

  @override
  String get map_manageServer => 'Zarządzaj serwerem';

  @override
  String get map_tapToAdd => 'Kliknij na węzły, aby dodać je do ścieżki.';

  @override
  String get map_runTrace => 'Uruchom ślad ścieżki';

  @override
  String get map_runTraceWithReturnPath => 'Wróć tą samą ścieżką';

  @override
  String get map_removeLast => 'Usuń ostatni';

  @override
  String get map_pathTraceCancelled => 'Śledzenie ścieżki anulowano.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Dotknij kolejnych węzłów, aby dodać skoki, wybierz sposób powrotu śledzenia, a potem dotknij Uruchom śledzenie ścieżki.';

  @override
  String get map_pathTraceModeRoundTrip => 'Tam i z powrotem';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Śledzenie idzie przez te skoki i wraca tą samą drogą.';

  @override
  String get map_pathTraceModeAsEntered => 'Jak wprowadzono';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Śledzenie przechodzi dokładnie przez te skoki. Skoki powrotne do siebie dodaj samodzielnie.';

  @override
  String get map_pathTraceViewLast => 'Zobacz ostatni wynik';

  @override
  String get manualTrace_menuItem => 'Śledzenie ścieżki po hashach';

  @override
  String get manualTrace_inputLabel => 'Hasze przekaźników';

  @override
  String manualTrace_helper(String example) {
    return 'Przykład: $example. Oddziel przecinkami lub spacjami.';
  }

  @override
  String manualTrace_previewTitle(int count) {
    return 'Skoki ($count)';
  }

  @override
  String get manualTrace_unknownNode => 'Nieznany węzeł';

  @override
  String get manualTrace_enterHashes => 'Wpisz hasze';

  @override
  String get manualTrace_run => 'Uruchom śledzenie ścieżki';

  @override
  String get manualTrace_notConnected =>
      'Połącz się z radiem, aby uruchomić śledzenie';

  @override
  String get manualTrace_errorInvalidHex =>
      'Dozwolone są tylko znaki szesnastkowe (0-9, A-F)';

  @override
  String get manualTrace_errorOddLength =>
      'Każdy hasz musi mieć parzystą liczbę znaków szesnastkowych, zgodną z rozmiarem skoku';

  @override
  String get manualTrace_errorMixedWidths =>
      'Wszystkie hasze muszą mieć tę samą długość';

  @override
  String get manualTrace_errorUnsupportedWidth =>
      'Hasze muszą mieć 1, 2 lub 3 bajty (2, 4 lub 6 znaków szesnastkowych)';

  @override
  String manualTrace_errorTooManyHops(int max) {
    return 'Ścieżka jest zbyt długa (maksymalnie $max bajtów)';
  }

  @override
  String get manualTrace_errorTraceTooLong =>
      'Zbyt wiele skoków do prześledzenia w jednym żądaniu. Usuń część skoków lub wybierz „Jak wprowadzono”.';

  @override
  String get mapCache_title => 'Pamięć podręczna map offline';

  @override
  String get mapCache_selectAreaFirst =>
      'Najpierw wybierz obszar do zapisania w pamięci podręcznej.';

  @override
  String get mapCache_noTilesToDownload =>
      'Brak kafelków do pobrania dla tego obszaru.';

  @override
  String get mapCache_downloadTilesTitle => 'Pobierz kafelki';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Pobrać $count kafelków do użytku offline?';
  }

  @override
  String get mapCache_downloadAction => 'Pobierz';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Zapisano w pamięci podręcznej $count kafelków';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Zapisano w pamięci podręcznej $downloaded kafelków ($failed nieudanych)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle =>
      'Wyczyść pamięć podręczną offline';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Usunąć wszystkie zapisane kafelki mapy?';

  @override
  String get mapCache_offlineCacheCleared =>
      'Wyczyszczono pamięć podręczną offline';

  @override
  String get mapCache_noAreaSelected => 'Nie wybrano żadnego obszaru.';

  @override
  String get mapCache_cacheArea => 'Obszar pamięci podręcznej';

  @override
  String get mapCache_useCurrentView => 'Użyj aktualnego widoku';

  @override
  String get mapCache_zoomRange => 'Zakres przybliżenia';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Szacowana liczba kafelków: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Pobrano $completed / $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Pobierz kafelki';

  @override
  String get mapCache_clearCacheButton => 'Wyczyść pamięć podręczną';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Nieudane pobrania: $count';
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
    return 'N $north, S $south, E $east, W $west';
  }

  @override
  String get time_justNow => 'Właśnie teraz';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes minut temu';
  }

  @override
  String time_hoursAgo(int hours) {
    return '${hours}h temu';
  }

  @override
  String time_daysAgo(int days) {
    return '$days dni temu';
  }

  @override
  String get time_hour => 'godzina';

  @override
  String get time_hours => 'godziny';

  @override
  String get time_day => 'dzień';

  @override
  String get time_days => 'dni';

  @override
  String get time_week => 'tydzień';

  @override
  String get time_weeks => 'tygodnie';

  @override
  String get time_month => 'miesiąc';

  @override
  String get time_months => 'miesiące';

  @override
  String get time_minutes => 'minuty';

  @override
  String get time_allTime => 'Cały czas';

  @override
  String get dialog_disconnect => 'Odłącz';

  @override
  String get dialog_disconnectConfirm =>
      'Czy na pewno chcesz się odłączyć od tego urządzenia?';

  @override
  String get login_repeaterLogin => 'Logowanie do przekaźnika';

  @override
  String get login_roomLogin => 'Logowanie do pokoju';

  @override
  String get login_password => 'Hasło';

  @override
  String get login_enterPassword => 'Wprowadź hasło';

  @override
  String get login_showPassword => 'Pokaż hasło';

  @override
  String get login_hidePassword => 'Ukryj hasło';

  @override
  String get login_savePassword => 'Zapisz hasło';

  @override
  String get login_savePasswordSubtitle =>
      'Hasło będzie bezpiecznie przechowywane na tym urządzeniu.';

  @override
  String get login_repeaterDescription =>
      'Wprowadź hasło do przekaźnika, aby uzyskać dostęp do ustawień i stanu.';

  @override
  String get login_roomDescription =>
      'Wprowadź hasło do pokoju, aby uzyskać dostęp do ustawień i statusu.';

  @override
  String get login_advanced => 'Zaawansowany';

  @override
  String get login_routing => 'Trasowanie';

  @override
  String get login_routingMode => 'Tryb routingu';

  @override
  String get login_autoUseSavedPath => 'Automatycznie (użyj zapisanej ścieżki)';

  @override
  String get login_forceFloodMode => 'Wymuś tryb flood';

  @override
  String get login_managePaths => 'Zarządzaj Ścieżkami';

  @override
  String get login_login => 'Zaloguj się';

  @override
  String login_attempt(int current, int max) {
    return 'Próba $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Zalogowanie się nie powiodło: $error';
  }

  @override
  String get login_failedMessage =>
      'Logowanie nie powiodło się. Hasło jest nieprawidłowe albo przekaźnik jest nieosiągalny.';

  @override
  String get common_reload => 'Odśwież';

  @override
  String get common_clear => 'Wyczyść';

  @override
  String get common_clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get path_currentPathLabel => 'Aktualna ścieżka';

  @override
  String get path_noRepeatersFound =>
      'Nie znaleziono przekaźników ani serwerów pokoi.';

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
  String get repeater_management => 'Zarządzanie przekaźnikami';

  @override
  String get room_management => 'Zarządzanie Serwerem Pokoju';

  @override
  String get repeater_guest => 'Informacje dotyczące urządzenia powtarzającego';

  @override
  String get room_guest => 'Informacje o serwerze';

  @override
  String get repeater_managementTools => 'Narzędzia Zarządzania';

  @override
  String get repeater_guestTools => 'Narzędzia dla gości';

  @override
  String get repeater_roleAdmin => 'ADMIN';

  @override
  String get repeater_roleGuest => 'GOŚĆ';

  @override
  String get repeater_status => 'Stan';

  @override
  String get repeater_statusSubtitle =>
      'Wyświetl status przekaźnika, statystyki i sąsiadów.';

  @override
  String get repeater_telemetry => 'Telemetria';

  @override
  String get repeater_telemetrySubtitle =>
      'Wyświetl dane telemetryczne z czujników i statystyki systemu';

  @override
  String get repeater_cli => 'Interfejs wiersza poleceń';

  @override
  String get repeater_cliSubtitle => 'Wyślij polecenia do przekaźnika';

  @override
  String get repeater_neighbors => 'Sąsiedzi';

  @override
  String get repeater_neighborsSubtitle => 'Wyświetl sąsiadów zero-hop.';

  @override
  String get repeater_settings => 'Ustawienia';

  @override
  String get repeater_settingsSubtitle => 'Skonfiguruj parametry przekaźnika';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Synchronizacja zegara po zalogowaniu';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Domyślnie podąża za Przemienniki i pokoje w ustawieniach. Wł. i Wył. dotyczą tylko tego przemiennika.';

  @override
  String get repeater_clockSyncDefault => 'Domyślnie';

  @override
  String get repeater_clockSyncOn => 'Wł.';

  @override
  String get repeater_clockSyncOff => 'Wył.';

  @override
  String get repeater_statusTitle => 'Status przekaźnika';

  @override
  String get repeater_routingMode => 'Tryb routingu';

  @override
  String get repeater_refresh => 'Odśwież';

  @override
  String get repeater_statusRequestTimeout =>
      'Przekroczono czas oczekiwania na status.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Błąd podczas ładowania statusu: $error';
  }

  @override
  String get repeater_systemInformation => 'Informacje o systemie';

  @override
  String get repeater_battery => 'Bateria';

  @override
  String get repeater_clockAtLogin => 'Godzina (przy logowaniu)';

  @override
  String get repeater_uptime => 'Czas pracy';

  @override
  String get repeater_queueLength => 'Długość kolejki';

  @override
  String get repeater_debugFlags => 'Opcje debugowania';

  @override
  String get repeater_radioStatistics => 'Statystyki Radia';

  @override
  String get repeater_lastRssi => 'Ostatni RSSI';

  @override
  String get repeater_lastSnr => 'Ostatnie SNR';

  @override
  String get repeater_noiseFloor => 'Poziom Szumów';

  @override
  String get repeater_txAirtime => 'Czas nadawania TX';

  @override
  String get repeater_rxAirtime => 'Czas odbioru RX';

  @override
  String get repeater_chanUtil => 'Wykorzystanie kanału';

  @override
  String get repeater_packetStatistics => 'Statystyki pakietów';

  @override
  String get repeater_sent => 'Wysłane';

  @override
  String get repeater_received => 'Otrzymano';

  @override
  String get repeater_duplicates => 'Powtórzenia';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days dni ${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '${hours}h ${minutes}m ${seconds}s';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Razem: $total, Flood: $flood, Bezpośrednio: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Razem: $total, Flood: $flood, Bezpośrednio: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, Bezpośrednie: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Razem: $total';
  }

  @override
  String get repeater_settingsTitle => 'Ustawienia przekaźnika';

  @override
  String get repeater_basicSettings => 'Podstawowe Ustawienia';

  @override
  String get repeater_repeaterName => 'Nazwa przekaźnika';

  @override
  String get repeater_repeaterNameHelper => 'Wyświetl nazwę tego przekaźnika';

  @override
  String get repeater_adminPassword => 'Hasło Administracyjne';

  @override
  String get repeater_adminPasswordHelper => 'Hasło z pełnym dostępem';

  @override
  String get repeater_guestPassword => 'Hasło gościa';

  @override
  String get repeater_guestPasswordHelper => 'Hasło tylko do odczytu';

  @override
  String get repeater_radioSettings => 'Ustawienia radia';

  @override
  String get repeater_frequencyMhz => 'Częstotliwość (MHz)';

  @override
  String get repeater_frequencyHelper => '300–2500 MHz';

  @override
  String get repeater_txPower => 'Moc TX';

  @override
  String get repeater_txPowerHelper => '1-30 dBm';

  @override
  String get repeater_bandwidth => 'Przepustowość';

  @override
  String get repeater_spreadingFactor => 'Współczynnik rozpraszania';

  @override
  String get repeater_codingRate => 'Współczynnik kodowania';

  @override
  String get repeater_locationSettings => 'Ustawienia Lokalizacji';

  @override
  String get repeater_latitude => 'Szerokość';

  @override
  String get repeater_latitudeHelper => 'Stopnie dziesiętne (np. 37.7749)';

  @override
  String get repeater_longitude => 'Długość';

  @override
  String get repeater_longitudeHelper => 'Stopnie dziesiętne (np. -122,4194)';

  @override
  String get repeater_features => 'Funkcje';

  @override
  String get repeater_packetForwarding => 'Przekierowanie pakietów';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Włącz przekaźnik, aby przekazywać pakiety.';

  @override
  String get repeater_guestAccess => 'Dostęp dla gości';

  @override
  String get repeater_guestAccessSubtitle =>
      'Umożliw dostęp tylko do odczytu dla gości.';

  @override
  String get repeater_privacyMode => 'Tryb prywatności';

  @override
  String get repeater_privacyModeSubtitle =>
      'Ukryj imię/lokalizację w rozgłoszeniach';

  @override
  String get repeater_advertisementSettings => 'Ustawienia rozgłoszeń';

  @override
  String get repeater_localAdvertInterval => 'Interwał rozgłoszenia lokalnego';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes minut';
  }

  @override
  String get repeater_floodAdvertInterval => 'Interwał rozgłoszenia flood';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours godzin';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Interwał Zaszyfrowanego Rozgłoszenia';

  @override
  String get repeater_dangerZone => 'Strefa Zagrożeń';

  @override
  String get repeater_rebootRepeater => 'Zrestartuj Przekaźnik';

  @override
  String get repeater_rebootRepeaterSubtitle => 'Zrestartuj przekaźnik.';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Czy na pewno chcesz zrestartować ten przekaźnik?';

  @override
  String get repeater_regenerateIdentityKey => 'Wygeneruj klucz tożsamości';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Wygeneruj nową parę kluczy publicznych/prywatnych';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Zostanie wygenerowana nowa tożsamość dla przekaźnika. Kontynuować?';

  @override
  String get repeater_eraseFileSystem => 'Wyczyść System Plików';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Sformatuj system plików przekaźnika';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'OSTRZEŻENIE: To spowoduje usunięcie wszystkich danych z przekaźnika. Nie da się tego cofnąć!';

  @override
  String get repeater_eraseSerialOnly =>
      'Usunięcie jest dostępne tylko przez konsolę szeregową.';

  @override
  String repeater_commandSent(String command) {
    return 'Polecenie wysłane: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Błąd podczas wysyłania polecenia: $error';
  }

  @override
  String get repeater_confirm => 'Potwierdź';

  @override
  String get repeater_settingsSaved => 'Ustawienia zostały pomyślnie zapisane.';

  @override
  String get repeater_rxGain => 'Zwiększony zysk RX';

  @override
  String get repeater_rxGainHelper =>
      'Większa czułość, większe pobieranie prądu (dotyczy tylko SX1262/SX1268)';

  @override
  String get repeater_multiAcks => 'Wielokrotne potwierdzenia odbioru';

  @override
  String get repeater_multiAcksSubtitle =>
      'Potwierdź odbiór wiadomości za pomocą różnych ścieżek, aby zapewnić lepszą dostawę.';

  @override
  String get repeater_networkHealth => 'Stan sieci';

  @override
  String get repeater_loopDetect => 'Wykrywanie pętli';

  @override
  String get repeater_loopDetectHelper =>
      'Wysyłaj pakiety, które wyglądają jak pętle routingu.';

  @override
  String get repeater_loopDetectOff => 'Wyłączone';

  @override
  String get repeater_loopDetectMinimal => 'Minimalny';

  @override
  String get repeater_loopDetectModerate => 'Umiarkowany';

  @override
  String get repeater_loopDetectStrict => 'Surowe';

  @override
  String get repeater_dutyCycle => 'Cykl pracy';

  @override
  String get repeater_dutyCycleHelper =>
      'Maksymalny procent czasu, który stacja może wykorzystać.';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Informacje o operatorze';

  @override
  String get repeater_ownerInfoHelper =>
      'Publiczne metadane dla tego urządzenia powielającego';

  @override
  String get repeater_floodMax => 'Maksymalna liczba skoków flood';

  @override
  String get repeater_floodMaxHelper =>
      'Maksymalna liczba pakietów, które mogą przemieszczać się w jednym strumieniu (0-64)';

  @override
  String get repeater_advancedSettings => 'Zaawansowany';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Regulowane pokrętła dla doświadczonych operatorów';

  @override
  String get repeater_pathHashMode => 'Tryb haszujący ścieżkę';

  @override
  String get repeater_pathHashModeHelper =>
      'Bajty używane do kodowania identyfikatora tego repeatera w tagach ścieżki flood/wykrywania pętli. 0=1 bajt (256 identyfikatorów, do 64 skoków), 1=2 bajty (65 000 identyfikatorów, do 32 skoków), 2=3 bajty (16 milionów identyfikatorów, do 21 skoków). Firmware sprzed v1.14 zawsze używał ścieżek 1-bajtowych; v1.14 i nowsze można skonfigurować na ścieżki 2- lub 3-bajtowe.';

  @override
  String get repeater_keySettings => 'Zmiana kluczy tożsamości';

  @override
  String get repeater_keySettingsSubtitle =>
      'Zmień parę kluczy publiczną/prywatną';

  @override
  String get repeater_prvKey => 'Klucz prywatny';

  @override
  String get repeater_prvKeyHelper =>
      'Nowy klucz prywatny dla wzmacniacza, 128-znakowa string hexadecyimalny.';

  @override
  String get repeater_generatePrvKey => 'Wygeneruj losowy klucz parowy';

  @override
  String get repeater_stopGeneratingPrvKey =>
      'Przerwij wyszukiwanie kluczowego paru';

  @override
  String get repeater_pubKey => 'Klucz publiczny';

  @override
  String get repeater_pubKeyHelper =>
      'To jest klucz publiczny, który odpowiada wygenerowanemu kluczowi prywatnemu. Nie można go ustawić bezpośrednio.';

  @override
  String get repeater_pubKeyPrefix => 'Pożądane przedrostek';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Znajdź klucz publiczny, który zaczyna się od tych cyfr hex. Oczekiwana liczba prób: $tries.';
  }

  @override
  String get repeater_txDelay => 'Opóźnienie w Flood, TX';

  @override
  String get repeater_txDelayHelper =>
      'Ustawienie odstępu dla ruchu flood, jako mnożnik czasu przesyłania pakietu (0-2, domyślnie 0,5). Wyższe wartości oznaczają mniejszą liczbę kolizji, ale wolniejszą prędkość przesyłania.';

  @override
  String get repeater_directTxDelay => 'Bezpośrednie opóźnienie sygnału TX';

  @override
  String get repeater_directTxDelayHelper =>
      'Ustawienie odstępu dla ruchu bezpośredniego (bez rozgłaszania), jako mnożnika czasu przesyłania pakietu (0-2, domyślnie 0,3).';

  @override
  String get repeater_intThresh => 'Próg zakłóceń';

  @override
  String get repeater_intThreshHelper =>
      'Próg został ustawiony na poziom szumów w radiu, dzięki czemu odrzuca sygnały zakłócające powyżej tego poziomu. 0 oznacza wyłączenie – ustaw tylko wtedy, gdy występują błędy odbierania w szumie.';

  @override
  String get repeater_agcResetInterval => 'Interwał resetowania AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Jak często należy resetować automatyczną regulację głośności radia, aby odzyskać z sytuacji, w której głośność jest ustawiona na stałe. Ustawienie \"0\" dezaktywuje okresowe resetowanie.';

  @override
  String get repeater_actionsTitle => 'Działania';

  @override
  String get repeater_sendAdvert => 'Wysłać rozgłoszenie flood';

  @override
  String get repeater_sendAdvertSubtitle =>
      'Wyemituj rozgłoszenie flood w sieci.';

  @override
  String get repeater_sendAdvertZeroHop => 'Wysłać rozgłoszenie zero-hop';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Wyemituj rozgłoszenie jednoskokowe (bez pośredników).';

  @override
  String get repeater_clockSync => 'Synchronizuj zegar';

  @override
  String get repeater_clockSyncSubtitle =>
      'Przekaż czas z telefonu do urządzenia powielającego';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action zakończyło się pomyślnie';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action nie powiodło się: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Ustawienia zapisane – uruchom ponownie repeater, aby zastosować zmiany.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Niektóre ustawienia nie zostały zaimplementowane: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Błąd zapisu ustawień: $error';
  }

  @override
  String get repeater_refreshRadioSettings => 'Odśwież ustawienia radia';

  @override
  String get repeater_refreshPrivacyMode => 'Odśwież Tryb Prywatności';

  @override
  String get repeater_refreshAll => 'Odśwież wszystko';

  @override
  String get repeater_settingsNotLoaded =>
      'Ustawienia nie zostały jeszcze wczytane z tego przekaźnika.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Nie udało się wczytać niektórych ustawień. Użyj przycisków odświeżania, aby spróbować ponownie.';

  @override
  String repeater_refreshed(String label) {
    return '$label odświeżone';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Błąd podczas odświeżania $label';
  }

  @override
  String get repeater_cliTitle => 'Przekaźnik CLI';

  @override
  String get repeater_debugNextCommand => 'Debug Następną Komendę';

  @override
  String get repeater_commandHelp => 'Pomoc';

  @override
  String get repeater_clearHistory => 'Wyczyść historię';

  @override
  String get repeater_noCommandsSent => 'Nie wysłano jeszcze żadnych poleceń';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Wprowadź polecenie poniżej lub użyj szybkich poleceń';

  @override
  String get repeater_enterCommandHint => 'Wprowadź polecenie...';

  @override
  String get repeater_previousCommand => 'Poprzednia komenda';

  @override
  String get repeater_nextCommand => 'Następna komenda';

  @override
  String get repeater_enterCommandFirst => 'Wprowadź najpierw polecenie';

  @override
  String get repeater_cliCommandFrameTitle => 'Ramka polecenia CLI';

  @override
  String repeater_cliCommandError(String error) {
    return 'Błąd: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Pobierz nazwę';

  @override
  String get repeater_cliQuickGetRadio => 'Pobierz radio';

  @override
  String get repeater_cliQuickGetTx => 'Pobierz TX';

  @override
  String get repeater_cliQuickNeighbors => 'Sąsiedzi';

  @override
  String get repeater_cliQuickVersion => 'Wersja';

  @override
  String get repeater_cliQuickAdvertise => 'Rozgłoś';

  @override
  String get repeater_cliQuickClock => 'Godzina';

  @override
  String get repeater_cliQuickClockSync => 'Synchronizacja zegara';

  @override
  String get repeater_cliQuickDiscovery => 'Odkryj Sąsiadów';

  @override
  String get repeater_cliHelpAdvert => 'Wysyła pakiet rozgłoszeniowy';

  @override
  String get repeater_cliHelpReboot =>
      'Zresetuj urządzenie. (Uwaga, może pojawić się \'Timeout\', co jest normalne)';

  @override
  String get repeater_cliHelpClock =>
      'Wyświetla aktualny czas zgodnie z zegarem urządzenia.';

  @override
  String get repeater_cliHelpPassword =>
      'Ustawia nowe hasło administratora dla urządzenia.';

  @override
  String get repeater_cliHelpVersion =>
      'Wyświetla wersję urządzenia i datę budowy oprogramowania.';

  @override
  String get repeater_cliHelpClearStats =>
      'Resetuje różne wskaźniki statystyk do zera.';

  @override
  String get repeater_cliHelpSetAf => 'Ustawia czynnik czasu powietrznego.';

  @override
  String get repeater_cliHelpSetTx =>
      'Ustawia moc transmisji LoRa w dBm. (zrestartuj, aby zastosować)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Włącza lub wyłącza rolę przekaźnika dla tego węzła.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Serwer pokoju) Jeśli \'włączone\', to logowanie z pustym hasłem będzie dozwolone, ale nie można publikować w pokoju (tylko czytać).';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Ustawia maksymalną liczbę skoków pakietu flood (jeśli >= max, pakiet nie jest przekierowywany)';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Ustawia Próg Interferencji (w dB). Domyślnie wynosi 14. Ustaw na 0, aby wyłączyć wykrywanie zakłóceń kanału.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Ustawia interwał do zresetowania automatycznego wzmocnienia (AGC). Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Włącza lub wyłącza funkcję \'podwójnych potwierdzeń\'.';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Ustawia interwał timera w minutach do wysyłania pakietu rozgłoszenia lokalnego (bezpośredniego). Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Ustawia interwał timera w godzinach do wysłania pakietu rozgłoszeniowego typu \"flood\". Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Ustawia/aktualizuje hasło gościa. (dla przekaźników loginy gości mogą wysyłać żądanie \"Get Stats\")';

  @override
  String get repeater_cliHelpSetName => 'Ustawia nazwę rozgłoszenia.';

  @override
  String get repeater_cliHelpSetLat =>
      'Ustawia współrzędną geograficzną (w stopniach dziesiętnych) mapy rozgłoszeń.';

  @override
  String get repeater_cliHelpSetLon =>
      'Ustawia współrzędną długościową mapy rozgłoszeń. (stopnie dziesiętne)';

  @override
  String get repeater_cliHelpSetRadio =>
      'Ustawia nowe parametry radia i zapisuje je w preferencjach. Wymaga polecenia \"reboot\" do zastosowania.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Ustawienia (eksperymentalne) bazowe (muszą być > 1, aby działać) do stosowania lekkiego opóźnienia dla odebranych pakietów, w oparciu o siłę sygnału/wynik. Ustaw na 0, aby wyłączyć.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Ustawia czynnik mnożony przez czas utrzymania w trybie flood dla pakietu oraz z wykorzystaniem losowego systemu slotów, aby opóźnić jego przesyłanie (zmniejszając prawdopodobieństwo kolizji).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'Taki sam jak txdelay, ale dla stosowania losowej opóźnienia przy przekazywaniu pakietów w trybie bezpośrednim.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Włącz/Wyłącz mostek.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Ustaw czas opóźnienia przed ponownym wysyłaniem pakietów.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Wybierz, czy most będzie ponownie transmitował otrzymywane pakiety, czy też wysyłane.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Ustaw prędkość transmisji magistrali szeregowej dla mostów rs232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Ustaw sekret dla mostów ESPNOW.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Ustawia niestandardowy współczynnik do korekty zgłaszanego napięcia baterii (obsługa tylko na wybranych płytach).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Ustawia tymczasowe parametry radia na podany czas trwania w minutach, a następnie powraca do oryginalnych parametrów radia. (nie zapisuje zmian w preferencjach).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Modyfikuje ACL. Usuwa dopasowaną wpis (z prefiksem pubkey), jeśli \"permissions\" wynosi zero. Dodaje nowy wpis, jeśli pubkey-hex ma pełną długość i nie znajduje się obecnie w ACL. Aktualizuje wpis, dopasowując prefiks pubkey. Bit uprawnień zależy od roli firmware, ale dolne 2 bity to: 0 (Gość), 1 (tylko odczyt), 2 (odczyt i zapis), 3 (administrator).';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Pobiera typ mostka: brak, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Rozpoczyna się logowanie pakietów do systemu plików.';

  @override
  String get repeater_cliHelpLogStop =>
      'Zatrzymuje logowanie pakietów do systemu plików.';

  @override
  String get repeater_cliHelpLogErase =>
      'Usuwa logi pakietów z systemu plików.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Wyświetla listę innych węzłów przekaźnikowych usłyszanych przez rozgłoszenia zero-hop. Każda linia to: id-prefix-hex:timestamp:snr-times-4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Usuwa pierwszy pasujący wpis (z prefiksem pubkey (hex)) z listy sąsiadów.';

  @override
  String get repeater_cliHelpRegion =>
      '(tylko port szeregowy) Wyświetla wszystkie zdefiniowane regiony i aktualne uprawnienia flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'UWAGA: to jest specjalne wywołanie wielokomendowe. Każda następna komenda jest nazwą regionu (wcięta spacjami, aby wskazywać hierarchię nadrzędną, z minimum jedną spacją). Zakończona wysłaniem pustej linii/komendy.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Wyszukuje region o podanej nazwie prefiksu (lub \"\" dla zakresu globalnego). Odpowiada \"-> region-name (parent-name) \'F\'\"';

  @override
  String get repeater_cliHelpRegionPut =>
      'Dodaje lub aktualizuje definicję regionu z podaną nazwą.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Usuwa definicję regionu o podanej nazwie. (musi się dokładnie zgadzać i nie może mieć podregionów).';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Ustawia uprawnienia \'F\' (flood) dla podanego regionu. (\'\' dla zakresu globalnego/starszego)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Usuwa uprawnienie \'F\' (flood) dla podanej strefy. (ZALECANE: na tym etapie NIE zaleca się używania tego na globalnym/starszym zakresie!!).';

  @override
  String get repeater_cliHelpRegionHome =>
      'Odpowiada z aktualnej \'home\' region. (Uwaga: nie zostało jeszcze zastosowane, zarezerwowane na przyszłość).';

  @override
  String get repeater_cliHelpRegionHomeSet => 'Ustawia region \'domowe\'.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Zapisuje listę/mapę regionów do pamięci.';

  @override
  String get repeater_cliHelpGps =>
      'Wyświetla status GPS. Jeśli GPS jest wyłączony, odpowiada tylko \"off\", jeśli jest włączony, odpowiada z \"on\", \"status\", \"fix\", liczbą satelitów.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Włącza/wyłącza nawigację GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Synchronizuje czas węzła z zegarem GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Ustawia pozycję węzła na współrzędne GPS i zapisuje preferencje.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Udostępnia konfigurację rozgłoszeń lokalizacji węzła:\n- brak: nie uwzględniaj lokalizacji w rozgłoszeniach\n- udostępnia: udostępnia lokalizację GPS (z SensorManager)\n- ustawienia: rozgłaszaj lokalizację przechowywaną w ustawieniach';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Ustawia konfigurację rozgłoszeń lokalizacji.';

  @override
  String get repeater_commandsListTitle => 'Lista poleceń';

  @override
  String get repeater_commandsListNote =>
      'UWAGA: dla różnych poleceń \"set ...\" istnieje również polecenie \"get ...\".';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 MHz';

  @override
  String get repeater_frequencyInvalid =>
      'Nieprawidłowa częstotliwość (150-2500 MHz)';

  @override
  String get repeater_txPowerRangeHelper => '-9 do 30 dBm';

  @override
  String get repeater_recvErrors => 'Błędy Odbioru';

  @override
  String get room_postsStored => 'Posty';

  @override
  String get room_postsPushed => 'Wysłane Posty';

  @override
  String get repeater_cliRegionLoadActive =>
      'Tryb wczytywania regionów: wysyłaj po jednej nazwie regionu w linii, wcięte spacjami pod regionem nadrzędnym (dodaj F po nazwie, aby zezwolić na flood). Linie nie otrzymują odpowiedzi. Wyślij pustą linię, aby zakończyć, a następnie \"region save\", aby zachować wynik.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Linia regionu lub pusta, aby zakończyć';

  @override
  String get repeater_cliRegionLoadEnd => '(koniec wczytywania regionów)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Definiuje łańcuch regionów w jednej komendzie: każda nazwa jest dodawana pod poprzednią; \"name,parent\" dodaje nazwę, a następnie kontynuuje pod podanym regionem nadrzędnym. Odpowiada listą regionów.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Ustawia maksymalną liczbę skoków przy przekazywaniu pakietów flood bez przypisanego regionu (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Ustawia maksymalną liczbę skoków przy przekazywaniu rozgłoszeń flood (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Pokazuje maksymalną liczbę skoków dla pakietów flood bez przypisanego regionu.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Pokazuje maksymalną liczbę skoków dla rozgłoszeń flood.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Przełącza wzmocnienie RX (LNA) modułu front-end LoRa. Płytki bez tej funkcji odpowiadają \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Przełącza wzmocnienie TX (PA) modułu front-end LoRa. Płytki bez tej funkcji odpowiadają \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Pokazuje, czy wzmocnienie RX modułu front-end LoRa jest włączone.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Pokazuje, czy wzmocnienie TX modułu front-end LoRa jest włączone.';

  @override
  String get repeater_bridgeNote =>
      'Dostępne tylko w firmware zbudowanym z mostkiem (RS232 lub ESP-NOW).';

  @override
  String get repeater_general => 'Ogólne';

  @override
  String get repeater_settingsCategory => 'Ustawienia';

  @override
  String get repeater_bridge => 'Most';

  @override
  String get repeater_logging => 'Rejestrowanie';

  @override
  String get repeater_neighborsRepeaterOnly => 'Sąsiedzi (tylko przekaźnik)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Zarządzanie Regionem (tylko Przekaźnik)';

  @override
  String get repeater_regionNote =>
      'Wprowadzono komendy regionalne w celu zarządzania definicjami i uprawnieniami regionów.';

  @override
  String get repeater_gpsManagement => 'Zarządzanie GPS';

  @override
  String get repeater_gpsNote =>
      'Polecenie GPS zostało wprowadzone w celu zarządzania tematami związanymi z lokalizacją.';

  @override
  String get repeater_getCategory => 'Uzyskaj wartości';

  @override
  String get repeater_powerMgmt => 'Zarządzanie energią';

  @override
  String get repeater_sensors => 'Czujniki';

  @override
  String get repeater_cliHelpPowerOff =>
      'Wyłącza urządzenie. (oczekiwanie na brak reakcji)';

  @override
  String get repeater_cliHelpClkReboot =>
      'Przywraca zegar do znanego punktu odniesienia i resetuje urządzenie.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Wysyła rozgłoszenie, które dociera bezpośrednio do sąsiadów (bez pośrednictwa).';

  @override
  String get repeater_cliHelpStartOta =>
      'Rozpoczyna aktualizację oprogramowania przez sieć (bezpośrednio z urządzenia).';

  @override
  String get repeater_cliHelpTime =>
      'Ustawia zegar urządzenia na określone sekundy od epoki Unix. Zegar nie może się cofać.';

  @override
  String get repeater_cliHelpBoard =>
      'Wyświetla informacje o producencie płyty głównej / identyfikator sprzętu.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Wysyła żądanie wykrywania sąsiednich węzłów. (Działa tylko w urządzeniu powielającym sygnał)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Pokazuje, czy tryb oszczędzania energii jest włączony, czy wyłączony.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Umożliwia lub wyłącza tryb oszczędzania energii (jeśli jest obsługiwany).';

  @override
  String get repeater_cliHelpErase =>
      '(Dla urządzeń) Formatuje system plików urządzenia. Usuwa wszystkie ustawienia i kontakty.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Ustawia maksymalny dopuszczalny cykl przesyłania w procentach (1-100). Automatycznie dostosowuje współczynnik czasu przesyłania.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      '(Dla urządzeń) Zastępuje klucz prywatny identyfikujący urządzenie. Wymagana jest ponowna uruchomienie urządzenia, aby zastosować zmianę. Generuje nowy klucz publiczny.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(tylko SX126x) Włącza wzmocniony sygnał RX, co poprawia czułość przy wyższym poborze prądu.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Określa ciąg znaków zawierający dane kontaktowe właściciela, który znajduje się w ogłoszeniach. Użyj \'|\' jako separatora wierszy.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Ustawia tryb haszowania ścieżki. 0 = stary, 1 = standardowy, 2 = restrykcyjny. Wpływa na sposób dopasowywania ścieżek routingu.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Ustawia czułość detekcji pętli routingu: wyłączona, minimalna, umiarkowana lub rygorystyczna.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Dla urządzeń szeregowych) Szybko ustawia tylko częstotliwość. Wymagana ponowna uruchomienie. Zaleca się użycie opcji \"ustawienie radia\" w celu ustawienia wszystkich parametrów radia.';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Tylko most ESPNow) Ustawia kanał WiFi (od 1 do 14), który jest wykorzystywany przez most.';

  @override
  String get repeater_cliHelpGetName =>
      'Wyświetla nazwę skonfigurowanego węzła.';

  @override
  String get repeater_cliHelpGetRole =>
      'Pokazuje rolę oprogramowania (np. repeater, serwer dla pokoju).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Wyświetla publiczny klucz urządzenia.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Tylko dla serialu) Wyświetla prywatny klucz urządzenia. Traktuj go jako poufny.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Pokazuje, czy funkcja przekierowywania pakietów (funkcja repeatera) jest włączona lub wyłączona.';

  @override
  String get repeater_cliHelpGetTx => 'Pokazuje aktualną moc transmisji w dBm.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Pokazuje skonfigurowaną częstotliwość radiową w MHz.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Wyświetla pełne parametry radia: częstotliwość, szerokość pasma, współczynnik modulacji, stopień kodowania.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(tylko SX126x) Wyświetla stan wzmocnienia sygnału RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Pokazuje aktualny współczynnik czasu emisji.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Pokazuje aktualny dopuszczalny cykl pracy w procentach.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Pokazuje próg zakłóceń kanału w dB.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Pokazuje interwał resetowania AGC w sekundach.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Pokazuje, czy tryb podwójnego potwierdzania jest włączony (1) czy wyłączony (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Pokazuje, czy dostęp dla gości jest ograniczony do odczytu tylko.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Pokazuje interwał lokalnego rozgłoszenia w minutach.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Pokazuje interwał rozgłoszenia flood w godzinach.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Wyświetla ustawione hasło dla gościa.';

  @override
  String get repeater_cliHelpGetLat =>
      'Pokazuje ustawioną szerokość geograficzną.';

  @override
  String get repeater_cliHelpGetLon =>
      'Pokazuje ustawioną długość geograficzną.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Pokazuje bazową wartość opóźnienia RX.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Pokazuje współczynnik opóźnienia transmisji w trybie flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Pokazuje współczynnik opóźnienia w trybie bezpośrednim.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Pokazuje maksymalną liczbę skoków flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Wyświetla ciąg znaków zawierający dane kontaktowe właściciela.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Pokazuje tryb haszujący ścieżkę (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Pokazuje czułość detekcji pętli.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Tylko dla seriali) Wyświetla wpisy kontroli dostępu w repeaterze.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Pokazuje, czy most jest włączony.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Pokazuje opóźnienie mostu w milisekundach.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Pokazuje, czy most odbiera pakiety RX lub TX.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Tylko interfejs RS232) Wyświetla prędkość transmisji na interfejsie RS232.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Tylko moduł ESPNow) Wyświetla kanał WiFi modułu.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Tylko most ESPNow) Wyświetla sekret udostępniony przez most.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(tylko dla NRF52) Wyświetla wersję bootloadera.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Pokazuje wzmacniacz ADC (skalowanie napięcia baterii).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Informuje, czy rada nadzorcza posiada wsparcie w zakresie zarządzania energią.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Pokazuje aktualne źródło zasilania: zewnętrzne lub bateryjne.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Pokazuje najnowsze przyczyny resetowania i wyłączania.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Pokazuje napięcie baterii podczas uruchamiania systemu w milivoltach (mV).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Odczytuje ustawienie czujnika zdefiniowane za pomocą klawisza.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Tworzy niestandardowe ustawienia dla czujnika.';

  @override
  String get repeater_cliHelpSensorList =>
      'Wyświetla wszystkie ustawienia dla niestandardowych czujników, podzielone na strony, z opcjonalnym indeksem początkowym.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Pokazuje aktualny domyślny zakres regionu.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Ustawia domyślny zakres regionu. Użyj wartości \"<null>\", aby go zresetować.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Wymienia regiony, w których dozwolony jest ruch flood.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Wymienia regiony, w których ruch flood jest zabroniony.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Tylko dla serialu) Prezentuje statystyki na poziomie pakietów.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Tylko serial) Prezentuje statystyki dotyczące nadawania radiowego.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Tylko wersja serialowa) Wyświetla podstawowe statystyki o oprogramowaniu.';

  @override
  String get telemetry_receivedData => 'Odebrane dane telemetrii';

  @override
  String get telemetry_requestTimeout =>
      'Przekroczono czas oczekiwania na telemetrię.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Błąd podczas ładowania telemetrii: $error';
  }

  @override
  String get telemetry_noData => 'Brak dostępnych danych telemetrycznych.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Kanał $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Bateria';

  @override
  String get telemetry_voltageLabel => 'Napięcie';

  @override
  String get telemetry_mcuTemperatureLabel => 'Temperatura MCU';

  @override
  String get telemetry_temperatureLabel => 'Temperatura';

  @override
  String get telemetry_currentLabel => 'Prąd';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / $volts W';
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
  String get telemetry_digitalInputLabel => 'Wejście cyfrowe';

  @override
  String get telemetry_digitalOutputLabel => 'Wyjście cyfrowe';

  @override
  String get telemetry_analogInputLabel => 'Wejście analogowe';

  @override
  String get telemetry_analogOutputLabel => 'Wyjście analogowe';

  @override
  String get telemetry_genericLabel => 'Czujnik ogólny';

  @override
  String get telemetry_luminosityLabel => 'Jasność';

  @override
  String get telemetry_presenceLabel => 'Obecność';

  @override
  String get telemetry_humidityLabel => 'Wilgotność';

  @override
  String get telemetry_accelerometerLabel => 'Akcelerometr';

  @override
  String get telemetry_pressureLabel => 'Ciśnienie';

  @override
  String get telemetry_altitudeLabel => 'Wysokość';

  @override
  String get telemetry_frequencyLabel => 'Częstotliwość';

  @override
  String get telemetry_percentageLabel => 'Procent';

  @override
  String get telemetry_concentrationLabel => 'Stężenie';

  @override
  String get telemetry_powerLabel => 'Moc';

  @override
  String get telemetry_distanceLabel => 'Odległość';

  @override
  String get telemetry_energyLabel => 'Energia';

  @override
  String get telemetry_directionLabel => 'Kierunek';

  @override
  String get telemetry_timeLabel => 'Czas';

  @override
  String get telemetry_gyrometerLabel => 'Żyrometr';

  @override
  String get telemetry_colourLabel => 'Kolor';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Przełącznik';

  @override
  String get telemetry_polylineLabel => 'Polilinia';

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
  String get telemetry_autoFetchQuantity => 'Liczba żądań';

  @override
  String get telemetry_error => 'Nie udało się pobrać danych';

  @override
  String get neighbors_receivedData => 'Otrzymano dane sąsiedztwa';

  @override
  String get neighbors_requestTimedOut =>
      'Sąsiedzi proszą o wyłączenie timingu.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Błąd podczas ładowania sąsiadów: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Sąsiedzi przekaźników';

  @override
  String get neighbors_noData => 'Brak danych dotyczących sąsiadów.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Nieznana $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Usłyszano: $time temu';
  }

  @override
  String get channelPath_title => 'Ścieżka pakietu';

  @override
  String get channelPath_viewMap => 'Wyświetl mapę';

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
  String get channelPath_otherObservedPaths => 'Inne zaobserwowane ścieżki';

  @override
  String get channelPath_repeaterHops => 'Skoki przekaźników';

  @override
  String get channelPath_noHopDetails =>
      'Szczegóły dotyczące tego pakietu nie zostały podane.';

  @override
  String get channelPath_messageDetails => 'Szczegóły wiadomości';

  @override
  String get channelPath_senderLabel => 'Nadawca';

  @override
  String get channelPath_timeLabel => 'Czas';

  @override
  String get channelPath_repeatsLabel => 'Powtórzenia';

  @override
  String channelPath_pathLabel(int index) {
    return 'Ścieżka $index';
  }

  @override
  String get channelPath_observedLabel => 'Obserwowane';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Obserwowana ścieżka $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Brak danych lokalizacyjnych';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Nieznane';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Bezpośrednio';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 z $total skoków';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed z $total skoków';
  }

  @override
  String get channelPath_mapTitle => 'Mapa ścieżek';

  @override
  String get channelPath_noRepeaterLocations =>
      'Brak dostępnych lokalizacji przekaźników dla tej ścieżki.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Ścieżka $index (Główna)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Ścieżka';

  @override
  String get channelPath_observedPathHeader => 'Obserwowana ścieżka';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Brak dostępnych szczegółów hopa dla tego pakietu.';

  @override
  String get channelPath_unknownRepeater => 'Nieznany Przekaźnik';

  @override
  String get community_title => 'Społeczność';

  @override
  String get community_create => 'Utwórz Społeczność';

  @override
  String get community_createDesc =>
      'Utwórz nową społeczność i udostępnij za pomocą kodu QR.';

  @override
  String get community_join => 'Dołącz';

  @override
  String get community_joinTitle => 'Dołącz do społeczności';

  @override
  String community_joinConfirmation(String name) {
    return 'Czy chcesz dołączyć do społeczności \"$name\"?';
  }

  @override
  String get community_scanQr => 'Skanuj QR kod społeczności';

  @override
  String get community_scanInstructions =>
      'Skieruj kamerę w kierunku kodu QR społeczności.';

  @override
  String get community_showQr => 'Pokaż kod QR';

  @override
  String get community_publicChannel => 'Społeczność Publiczna';

  @override
  String get community_hashtagChannel => 'Hashtag Społeczności';

  @override
  String get community_name => 'Nazwa Społeczności';

  @override
  String get community_enterName => 'Wprowadź nazwę społeczności';

  @override
  String community_created(String name) {
    return 'Społeczność \"$name\" została utworzona';
  }

  @override
  String community_joined(String name) {
    return 'Dołączył do społeczności \"$name\"';
  }

  @override
  String get community_qrTitle => 'Dziel się Społecznością';

  @override
  String community_qrInstructions(String name) {
    return 'Skanuj ten kod QR, aby dołączyć $name';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Kanały hashtagowe społeczności są dostępne tylko dla członków społeczności';

  @override
  String get community_invalidQrCode => 'Nieprawidłowy kod QR społeczności.';

  @override
  String get community_alreadyMember => 'Już jesteś członkiem.';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Jesteś już członkiem \"$name\".';
  }

  @override
  String get community_addPublicChannel => 'Dodaj Kanał Publiczny Społeczności';

  @override
  String get community_addPublicChannelHint =>
      'Automatycznie dodaj kanał publiczny dla tej społeczności.';

  @override
  String get community_noCommunities =>
      'Nie dołączono jeszcze żadnych społeczności.';

  @override
  String get community_scanOrCreate =>
      'Skanuj kod QR lub utwórz społeczność, aby zacząć.';

  @override
  String get community_manageCommunities => 'Zarządzaj Grupami';

  @override
  String get community_delete => 'Opuszczenie Społeczności';

  @override
  String community_deleteConfirm(String name) {
    return 'Opuścić \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Spowoduje to również usunięcie $count kanału/kanałów i ich wiadomości.';
  }

  @override
  String community_deleted(String name) {
    return 'Opuszczono społeczność \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Zregeneruj sekret';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Regeneruj tajny klucz dla \"$name\"? Wszyscy członkowie będą musieli zeskanować nowy kod QR, aby kontynuować komunikację.';
  }

  @override
  String get community_regenerate => 'Zregeneruj';

  @override
  String community_secretRegenerated(String name) {
    return 'Hasło ponownie wygenerowane dla \"$name\"';
  }

  @override
  String get community_updateSecret => 'Zaktualizuj tajny klucz';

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
    return 'Hasło zaktualizowane dla \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Skanuj nowy kod QR, aby zaktualizować sekret dla \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Dodaj hashtag społeczności';

  @override
  String get community_addHashtagChannelDesc =>
      'Dodaj kanał z hashtagiem dla tej społeczności';

  @override
  String get community_selectCommunity => 'Wybierz społeczność';

  @override
  String get community_regularHashtag => 'Hashtag regular';

  @override
  String get community_regularHashtagDesc =>
      'Publiczny hashtag (każdy może dołączyć)';

  @override
  String get community_communityHashtag => 'Hashtag Społeczności';

  @override
  String get community_communityHashtagDesc =>
      'Dostępne tylko dla członków społeczności';

  @override
  String community_forCommunity(String name) {
    return 'Dla $name';
  }

  @override
  String get listFilter_tooltip => 'Filtruj i sortuj';

  @override
  String get listFilter_sortBy => 'Sortuj po';

  @override
  String get listFilter_latestMessages => 'Najnowsze wiadomości';

  @override
  String get listFilter_heardRecently => 'Słyszano niedawno';

  @override
  String get listFilter_az => 'Od A do Z';

  @override
  String get listFilter_filters => 'Filtry';

  @override
  String get listFilter_all => 'Wszystko';

  @override
  String get listFilter_favorites => 'Ulubione';

  @override
  String get listFilter_addToFavorites => 'Dodaj do ulubionych';

  @override
  String get listFilter_removeFromFavorites => 'Usuń z ulubionych';

  @override
  String get listFilter_users => 'Użytkownicy';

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
  String get listFilter_repeaters => 'Przekaźniki';

  @override
  String get listFilter_roomServers => 'Serwery pokoju';

  @override
  String get listFilter_unreadOnly => 'Tylko nieprzeczytane';

  @override
  String get listFilter_newGroup => 'Nowa grupa';

  @override
  String get pathTrace_you => 'Ty';

  @override
  String get pathTrace_failed => 'Śledzenie ścieżki nie powiodło się.';

  @override
  String get pathTrace_notAvailable => 'Ścieżka śledzenia niedostępna.';

  @override
  String get pathTrace_refreshTooltip => 'Odśwież ścieżkę.';

  @override
  String get pathTrace_someHopsNoLocation =>
      'Jeden lub więcej skoków nie ma określonej lokalizacji!';

  @override
  String get pathTrace_clearTooltip => 'Wyczyść ścieżkę';

  @override
  String get losSelectStartEnd => 'Wybierz węzły początkowe i końcowe dla LOS.';

  @override
  String losRunFailed(String error) {
    return 'Sprawdzenie pola widzenia nie powiodło się: $error';
  }

  @override
  String get losClearAllPoints => 'Wyczyść wszystkie punkty';

  @override
  String get losRunToViewElevationProfile =>
      'Uruchom LOS, aby wyświetlić profil wysokości';

  @override
  String get losMenuTitle => 'Menu LOS';

  @override
  String get losMenuSubtitle =>
      'Stuknij węzły lub naciśnij i przytrzymaj mapę, aby uzyskać niestandardowe punkty';

  @override
  String get losShowDisplayNodes => 'Pokaż węzły wyświetlające';

  @override
  String get losCustomPoints => 'Punkty niestandardowe';

  @override
  String losCustomPointLabel(int index) {
    return 'Niestandardowe $index';
  }

  @override
  String get losPointA => 'Punkt A';

  @override
  String get losPointB => 'Punkt B';

  @override
  String losAntennaA(String value, String unit) {
    return 'Antena A: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Antena B: $value $unit';
  }

  @override
  String get losRun => 'Uruchom LOS-a';

  @override
  String get losNoElevationData => 'Brak danych o wysokości';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, czysty LOS, minimalny prześwit $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, zablokowane przez $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'LOS: sprawdzam...';

  @override
  String get losStatusNoData => 'LOS: brak danych';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total jasne, $blocked zablokowane, $unknown nieznane';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Dane dotyczące wysokości są niedostępne dla jednej lub większej liczby próbek.';

  @override
  String get losErrorInvalidInput =>
      'Nieprawidłowe dane punktów/wysokości do obliczenia LOS.';

  @override
  String get losRenameCustomPoint => 'Zmień nazwę punktu niestandardowego';

  @override
  String get losPointName => 'Nazwa punktu';

  @override
  String get losShowPanelTooltip => 'Pokaż panel LOS';

  @override
  String get losHidePanelTooltip => 'Ukryj panel LOS';

  @override
  String get losElevationAttribution =>
      'Dane dotyczące wysokości: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Horyzont radiowy';

  @override
  String get losLegendLosBeam => 'Linia widoczności';

  @override
  String get losLegendTerrain => 'Teren';

  @override
  String get losBlockedSpotsTitle => 'Zablokowane miejsca';

  @override
  String get losBlockedSpotsHint =>
      'Kliknij zablokowane miejsce, aby je zaznaczyć na mapie.';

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
  String get losSelectedObstructionTitle => 'Wybór przeszkody';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Blocked by $obstruction $heightUnit, $distanceFromA from A and $distanceFromB from B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Częstotliwość';

  @override
  String get losFrequencyInfoTooltip => 'Zobacz szczegóły obliczenia';

  @override
  String get losFrequencyDialogTitle => 'Obliczanie horyzontu radiowego';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Zaczynając od k=$baselineK przy $baselineFreq MHz, obliczenia korygują współczynnik k dla bieżącego pasma $frequencyMHz MHz, które definiuje zakrzywiony limit horyzontu radiowego.';
  }

  @override
  String get contacts_pathTrace => 'Śledzenie Ścieżek';

  @override
  String get contacts_ping => 'Pingować';

  @override
  String get contacts_showQrCode => 'Show QR code';

  @override
  String get contacts_playBySound => 'Share by Sound Link';

  @override
  String get contacts_shareQrInstructions =>
      'Scan with NEXIS Mesh or the MeshCore app to add this contact.';

  @override
  String get contacts_repeaterPathTrace => 'Śledzenie ścieżki do przekaźnika';

  @override
  String get contacts_repeaterPing => 'Ping przekaźnika';

  @override
  String get contacts_roomPathTrace =>
      'Śledzenie ścieżki do serwera pokojowego';

  @override
  String get contacts_roomPing => 'Pinguj serwer pokoju';

  @override
  String get contacts_chatTraceRoute => 'Śledź trasę promienia';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Śledź trasę do $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Schowek jest pusty.';

  @override
  String get contacts_invalidAdvertFormat => 'Nieprawidłowe dane kontaktowe';

  @override
  String get contacts_contactImported => 'Kontakt został zaimportowany.';

  @override
  String get contacts_contactImportFailed =>
      'Kontakt nie został zaimportowany.';

  @override
  String get discoveredContacts_export => 'Eksportuj odkryte kontakty';

  @override
  String get discoveredContacts_import => 'Importuj odkryte kontakty';

  @override
  String discoveredContacts_exported(String path) {
    return 'Wyeksportowano odkryte kontakty do $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Nie udało się wyeksportować odkrytych kontaktów: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Zaimportowano $count odkrytych kontaktów.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'Nie znaleziono kontaktów w pliku importu.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Zaimportowano: $imported, pominięto już znane: $skipped, nieczytelne wpisy: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Ten plik nie jest eksportem odkrytych kontaktów.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Plik importu jest zbyt duży (maksymalnie $maxMb MB).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Nie udało się zaimportować odkrytych kontaktów: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Rozgłoszenie zero-hop';

  @override
  String get contacts_floodAdvert => 'Rozgłoszenie flood';

  @override
  String get contacts_copyAdvertToClipboard => 'Kopiuj rozgłoszenie do schowka';

  @override
  String get contacts_addContactFromClipboard => 'Dodaj kontakt z schowka';

  @override
  String get contacts_scanQrCode => 'Skanuj kod QR';

  @override
  String get contacts_scanQrInstructions =>
      'Skieruj kamerę na kod QR kontaktu MeshCore';

  @override
  String get contacts_qrFromGallery => 'Skanuj kod QR z galerii';

  @override
  String get contacts_noQrCodeFound =>
      'Nie znaleziono kodu QR na wybranym obrazie.';

  @override
  String get contacts_qrGalleryFailed => 'Nie udało się otworzyć galerii.';

  @override
  String get contacts_ShareContact => 'Kopiuj kontakt do schowka';

  @override
  String get contacts_ShareContactZeroHop =>
      'Udostępnij kontakt przez rozgłoszenie';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Wysłano kontakt przez rozgłoszenie.';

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
      'Nie udało się wysłać kontaktu.';

  @override
  String get contacts_contactAdvertCopied =>
      'Rozgłoszenie skopiowano do schowka.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Kopiowanie rozgłoszenia do schowka nie powiodło się.';

  @override
  String get notification_activityTitle => 'Aktywność MeshCore';

  @override
  String get notification_lowBatteryTitle => 'Niski poziom baterii';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Bateria urządzenia $deviceName ma $percent%';
  }

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wiadomości',
      many: 'wiadomości',
      few: 'wiadomości',
      one: 'wiadomość',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'wiadomości kanału',
      many: 'wiadomości kanału',
      few: 'wiadomości kanału',
      one: 'wiadomość kanału',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'nowych węzłów',
      many: 'nowych węzłów',
      few: 'nowe węzły',
      one: 'nowy węzeł',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Nowy $contactType wykryty';
  }

  @override
  String get notification_receivedNewMessage => 'Otrzymano nową wiadomość';

  @override
  String get notification_sharedLocation => 'Udostępnił(a) lokalizację';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Udostępnił(a) lokalizację: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Zareagował(a) $emoji';
  }

  @override
  String get notification_sentGif => 'Wysłał(a) GIF';

  @override
  String get notification_sentImage => 'Wysłał(a) obraz';

  @override
  String get notification_actionReply => 'Odpowiedz';

  @override
  String get notification_actionMarkRead => 'Oznacz jako przeczytane';

  @override
  String get notification_actionMuteChannel => 'Wycisz kanał';

  @override
  String get notification_replyHint => 'Wiadomość';

  @override
  String get notification_you => 'Ty';

  @override
  String get notification_replyFailedTitle => 'Odpowiedź nie została wysłana';

  @override
  String get notification_replyNotConnected =>
      'Brak połączenia z radiem. Połącz się ponownie w NEXIS Mesh i wyślij odpowiedź jeszcze raz.';

  @override
  String get notification_replyTooLong =>
      'Twoja odpowiedź jest za długa, aby wysłać ją z powiadomienia. Wyślij ją zamiast tego z NEXIS Mesh.';

  @override
  String get notification_replyUnavailable =>
      'Tej rozmowy nie ma już na podłączonym radiu.';

  @override
  String get notification_replySendFailed =>
      'Twoja odpowiedź mogła nie zostać wysłana. Sprawdź w NEXIS Mesh i spróbuj ponownie.';

  @override
  String get notification_replyAppNotRunning =>
      'NEXIS Mesh nie jest uruchomiony. Otwórz go i wyślij odpowiedź jeszcze raz.';

  @override
  String get settings_exportBookmarks => 'Eksportuj zakładki do Markdown';

  @override
  String get settings_exportBookmarksSubtitle =>
      'Udostępnij lub zapisz wiadomości z zakładek jako plik Markdown.';

  @override
  String get settings_exportBookmarksSuccess => 'Zakładki wyeksportowane.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Brak zakładek do wyeksportowania.';

  @override
  String get settings_gpxExportRepeaters =>
      'Eksportuj przekaźniki / roomservery do GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Eksportuje przekaźniki / roomservery z lokalizacją do pliku GPX.';

  @override
  String get settings_gpxExportContacts => 'Eksportuj towarzyszy do GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Eksportuje towarzyszy z lokalizacją do pliku GPX.';

  @override
  String get settings_gpxExportAll => 'Eksportuj wszystkie kontakty do GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Eksportuje wszystkie kontakty z lokalizacją do pliku GPX.';

  @override
  String get settings_gpxExportSuccess => 'Pomyślnie wyeksportowano plik GPX.';

  @override
  String get settings_gpxExportNoContacts =>
      'Brak kontaktów do wyeksportowania.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Nie obsługiwane na Twoim urządzeniu/systemie operacyjnym';

  @override
  String get settings_gpxExportError => 'Wystąpił błąd podczas eksportowania.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Lokalizacje przekaźników i roomserverów';

  @override
  String get settings_gpxExportChat => 'Lokalizacje towarzyszy';

  @override
  String get settings_gpxExportAllContacts => 'Wszystkie lokalizacje kontaktów';

  @override
  String get settings_gpxExportShareText =>
      'Dane mapy wyeksportowane z meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'Eksport danych mapy GPX meshcore-open';

  @override
  String get snrIndicator_nearByRepeaters => 'Pobliskie przekaźniki';

  @override
  String get snrIndicator_lastSeen => 'Ostatnio widziany';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Przekaźniki usłyszane bezpośrednio przez Twoje radio, najpierw te ostatnio usłyszane.';

  @override
  String get snrIndicator_unknownRepeater => 'Nieznany przekaźnik';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Tego przekaźnika nie ma jeszcze w Twoich kontaktach. Jego nazwa, lokalizacja i opcje pojawią się, gdy radio odbierze jego rozgłoszenie.';

  @override
  String get contactsSettings_title => 'Ustawienia kontaktów';

  @override
  String get contactsSettings_autoAddTitle => 'Automatyczne odnajdywanie';

  @override
  String get contactsSettings_otherTitle =>
      'Inne ustawienia związane z kontaktami';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Automatycznie dodaj użytkowników';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Pozwól towarzyszowi automatycznie dodawać znalezione użytkowników.';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Automatyczne dodawanie przekaźników';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Zezwól towarzyszowi na automatyczne dodawanie odkrytych przekaźników.';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Automatycznie dodaj roomservery';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Zezwól towarzyszowi na automatyczne dodawanie znalezionych roomserverów.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Automatycznie dodaj czujniki';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Zezwól towarzyszowi na automatyczne dodawanie wykrytych czujników.';

  @override
  String get contactsSettings_overwriteOldestTitle => 'Nadpisz najstarszy';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Gdy lista kontaktów jest pełna, najstarszy nieulubiony kontakt zostanie zastąpiony.';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Usuwaj odkryte kontakty';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Gdy ta opcja jest włączona, aplikacja usuwa najstarsze odkryte kontakty, gdy lista odkrytych osiągnie limit $limit wpisów.';
  }

  @override
  String get discoveredContacts_Title => 'Odkryte Kontakty';

  @override
  String get discoveredContacts_noMatching => 'Brak pasujących kontaktów';

  @override
  String get discoveredContacts_searchHint => 'Wyszukaj odkryte kontakty';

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
  String get discoveredContacts_contactAdded => 'Kontakt dodany';

  @override
  String get discoveredContacts_addContact => 'Dodaj kontakt';

  @override
  String get discoveredContacts_copyContact => 'Kopiuj kontakt do schowka';

  @override
  String get discoveredContacts_deleteContact => 'Usuń kontakt';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Usuń wszystkie odkryte kontakty';

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Czy na pewno chcesz usunąć wszystkie znalezione kontakty?';

  @override
  String get discoveredContacts_scan => 'Skanuj pobliskie węzły';

  @override
  String get discoveredContacts_scanTitle => 'Pobliskie węzły';

  @override
  String get discoveredContacts_scanExplanation =>
      'Prosi węzły w bezpośrednim zasięgu radia o zgłoszenie się. Odpowiadają przekaźniki i czujniki. Serwery pokoi i companiony zwykle nie.';

  @override
  String get discoveredContacts_scanning => 'Skanowanie…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Znaleziono $count węzła',
      many: 'Znaleziono $count węzłów',
      few: 'Znaleziono $count węzły',
      one: 'Znaleziono 1 węzeł',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Żaden węzeł nie odpowiedział. Przekaźniki ograniczają częstotliwość odpowiedzi, więc spróbuj ponownie za minutę.';

  @override
  String get discoveredContacts_scanAgain => 'Skanuj ponownie';

  @override
  String get discoveredContacts_scanFailed =>
      'Nie udało się wysłać żądania skanowania.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Sygnał $snr dB · usłyszeli nas z $remoteSnr dB';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Już w kontaktach';

  @override
  String get discoveredContacts_scanNameLater =>
      'Nazwa pojawi się po następnym ogłoszeniu';

  @override
  String get chat_sendCooldown =>
      'Prosimy o chwilowe oczekiwanie przed ponownym wysłaniem.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Przejdź do najstarszego nieodczytanej wiadomości';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'Przy otwieraniu czatu z nieodczytanymi wiadomościami, przewijaj, aby przejść do pierwszej nieodczytanej wiadomości, zamiast do najnowszej.';

  @override
  String get appSettings_keepScreenOn => 'Keep screen on';

  @override
  String get appSettings_keepScreenOnSubtitle =>
      'Don\'t let the screen sleep or lock while the app is open. Uses more battery.';

  @override
  String get appSettings_autoFetchRepeaterSettings =>
      'Automatycznie pobieraj ustawienia przekaźnika';

  @override
  String get appSettings_autoFetchRepeaterSettingsSubtitle =>
      'Żądaj wszystkich ustawień po otwarciu ustawień przekaźnika. Każde z nich to osobne żądanie przez LoRa, więc jest to wolne i zużywa czas antenowy. Gdy wyłączone, dotknij Odśwież wszystko lub odśwież poszczególne sekcje.';

  @override
  String get appSettings_languageHu => 'Węgierski';

  @override
  String get appSettings_languageJa => 'Japoński';

  @override
  String get appSettings_languageKo => 'Koreański';

  @override
  String get radioStats_tooltip => 'Statystyki dotyczące radia i siatki';

  @override
  String get radioStats_screenTitle => 'Statystyki radiowe';

  @override
  String get radioStats_sectionSignal => 'Sygnał';

  @override
  String get radioStats_sectionAirtime => 'Czas w eterze';

  @override
  String get radioStats_notConnected =>
      'Połącz się z urządzeniem, aby wyświetlić statystyki radiowe.';

  @override
  String get radioStats_firmwareTooOld =>
      'Statystyki radiowe wymagają towarzyszącej oprogramowania w wersji 8 lub nowszej.';

  @override
  String get radioStats_waiting => 'Czekam na dane…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Poziom szumów: $noiseDbm dBm';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Ostatni poziom RSSI: $rssiDbm dBm';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Ostatni poziom SNR: $snr dB';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Czas emisji w stacji TX (całkowity): $seconds s';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Czas wykorzystania kanału RX (całkowity): $seconds s';
  }

  @override
  String get radioStats_chartCaption =>
      'Poziom szumów (dBm) w ostatnich próbkach.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Poziom szumów: $noiseDbm dBm';
  }

  @override
  String get radioStats_stripWaiting => 'Pobieranie danych dotyczących radia…';

  @override
  String get radioStats_settingsTile => 'Statystyki radiowe';

  @override
  String get radioStats_settingsSubtitle =>
      'Szum tła, RSSI, SNR oraz czas dostępny';

  @override
  String get translation_title => 'Tłumaczenie';

  @override
  String get imageMessages_enableTitle => 'Włącz wiadomości ze zdjęciami';

  @override
  String get imageMessages_enableSubtitle =>
      'Przesyłaj zdjęcia przez siatkę. Wymaga jednorazowego pobrania modelu obrazu.';

  @override
  String get imageMessages_modelSectionTitle => 'Model obrazowy';

  @override
  String get imageMessages_downloadModel => 'Pobierz';

  @override
  String get imageMessages_cancelDownload => 'Anuluj';

  @override
  String get imageMessages_removeModel => 'Usuń model';

  @override
  String get imageMessages_modelReady => 'Gotowy';

  @override
  String get imageMessages_modelNotPublished =>
      'Nie opublikowane — ten build nie może tego pobrać.';

  @override
  String get imageMessages_downloadFailed =>
      'Model obrazowy nie mógł zostać pobrany.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Obrazki są przetwarzane automatycznie.';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Odbuduj każde zdjęcie, jak tylko przyjdzie. Zużywa około 2 GB pamięci za każdą drugą sekundę; wyłącz odbudowywanie jednym dotknięciem.';

  @override
  String get translation_enableTitle => 'Włącz tłumaczenie';

  @override
  String get translation_enableSubtitle =>
      'Tłumaczenie otrzymywanych wiadomości oraz umożliwienie tłumaczenia przed wysłaniem.';

  @override
  String get translation_composerTitle => 'Przekład przed wysłaniem';

  @override
  String get translation_composerSubtitle =>
      'Kontroluje domyślny stan ikony tłumaczenia w edytorze.';

  @override
  String get translation_autoIncomingTitle =>
      'Automatycznie tłumacz wiadomości';

  @override
  String get translation_autoIncomingSubtitle =>
      'Automatycznie tłumaczy wiadomości do powiadomień oraz do czatów lub kanałów.';

  @override
  String get translation_translateMessage => 'Przetłumacz wiadomość';

  @override
  String get translation_targetLanguage => 'Język docelowy';

  @override
  String get translation_useAppLanguage => 'Użyj języka aplikacji';

  @override
  String get translation_downloadedModelLabel => 'Pobudowany model';

  @override
  String get translation_presetModelLabel => 'Wspólny model Hugging Face';

  @override
  String get translation_manualUrlLabel => 'Adres URL do wersji manualnej';

  @override
  String get translation_downloadModel => 'Pobierz model';

  @override
  String get translation_downloading => 'Pobieranie...';

  @override
  String get translation_working => 'Praca...';

  @override
  String get translation_stop => 'Zatrzymaj się';

  @override
  String get translation_mergingChunks =>
      'Scalanie pobranych fragmentów w jeden plik końcowy...';

  @override
  String get translation_downloadedModels => 'Pobrane modele';

  @override
  String get translation_deleteModel => 'Usuń model';

  @override
  String get translation_modelDownloaded => 'Model tłumaczenia został pobrany.';

  @override
  String get translation_downloadStopped => 'Pobieranie zakończone.';

  @override
  String translation_downloadFailed(String error) {
    return 'Nie udało się pobrać: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Najpierw wprowadź adres URL modelu.';

  @override
  String get scanner_linuxPairingShowPin => 'Pokaż PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Ukryj PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'Kod PIN parowania Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Wprowadź kod PIN dla $deviceName (pozostaw puste, jeśli brak).';
  }

  @override
  String get translation_messageTranslation => 'Tłumaczenie wiadomości';

  @override
  String get translation_translateBeforeSending => 'Przekład przed wysłaniem';

  @override
  String get translation_composerEnabledHint =>
      'Komunikaty zostaną przetłumaczone przed wysłaniem.';

  @override
  String get translation_composerDisabledHint =>
      'Wysyłaj wiadomości w oryginalnym, wpisanym formacie.';

  @override
  String translation_translateTo(String language) {
    return 'Tłumacz na $language';
  }

  @override
  String get translation_translationOptions => 'Opcje tłumaczenia';

  @override
  String get translation_systemLanguage => 'Język systemu';

  @override
  String get background_serviceTitle => 'MeshCore działa';

  @override
  String get background_serviceText => 'Utrzymywanie połączenia BLE';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Usunięto $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Nie udało się usunąć: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Nie udało się zaktualizować kanału: $error';
  }

  @override
  String get contact_typeChat => 'Chat';

  @override
  String get contact_typeRepeater => 'Repeater';

  @override
  String get contact_typeRoom => 'Room';

  @override
  String get contact_typeSensor => 'Sensor';

  @override
  String get contact_typeUnknown => 'Nieznany';

  @override
  String get map_zoomIn => 'Przybliż';

  @override
  String get map_zoomOut => 'Przybliż z powrotem';

  @override
  String get map_centerMap => 'Mapa centrum';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Web Bluetooth wymaga przeglądarki Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'ID: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS potwierdzone';

  @override
  String get pathTrace_legendInferred => 'Wywnioskowana pozycja';

  @override
  String get pathMap_viewSingle => 'Pojedyncza';

  @override
  String get pathMap_viewCombined => 'Połączone';

  @override
  String get pathMap_play => 'Odtwórz';

  @override
  String get pathMap_pause => 'Wstrzymaj';

  @override
  String get pathMap_replay => 'Odtwórz ponownie';

  @override
  String get pathMap_stepBack => 'Poprzedni skok';

  @override
  String get pathMap_stepForward => 'Następny skok';

  @override
  String get pathMap_animationOn => 'Pokaż animację pakietu';

  @override
  String get pathMap_animationOff => 'Ukryj animację pakietu';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Skok $current z $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Obserwowane trasy: $count';
  }

  @override
  String get pathMap_primary => 'Główna';

  @override
  String pathMap_alternate(int index) {
    return 'Alt. $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skoku',
      many: '$count skoków',
      few: '$count skoki',
      one: '1 skok',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Wspólny segment';

  @override
  String get pathMap_legendEstimated => 'Szacunkowy segment';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Wykorzystywane przez $count ścieżek';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count skoku nie ma lokalizacji — pokazana ścieżka jest niekompletna',
      many:
          '$count skoków nie ma lokalizacji — pokazana ścieżka jest niekompletna',
      few:
          '$count skoki nie mają lokalizacji — pokazana ścieżka jest niekompletna',
      one: '1 skok nie ma lokalizacji — pokazana ścieżka jest niekompletna',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Pokaż wszystkie';

  @override
  String get pathMap_hidePath => 'Ukryj ścieżkę';

  @override
  String get pathMap_showPath => 'Wyświetl trasę';

  @override
  String get pathMap_collapsePanel => 'Zwiń panel';

  @override
  String get pathMap_expandPanel => 'Rozwiń panel';

  @override
  String get pathMap_expandHopList => 'Rozwiń listę przeskoków';

  @override
  String get pathMap_showMap => 'Pokaż mapę';

  @override
  String get pathMap_noLocation => 'Brak lokalizacji';

  @override
  String get pathMap_followPacket => 'Śledź pakiet';

  @override
  String get pathMap_unfollowPacket => 'Przestań śledzić pakiet';

  @override
  String get imageSend_title => 'Wyślij obraz';

  @override
  String get imageSend_cropNote =>
      'Zmniejszone do 512 × 512 · proporcje nie zostały zachowane';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Skompresowano do około $bytes bajtów. Model odbiorcy odtworzy obraz, więc szczegóły będą się różnić.';
  }

  @override
  String get imageSend_viewOriginal => 'Oryginał';

  @override
  String get imageSend_viewReconstruction => 'Co widzą odbiorcy';

  @override
  String get imageSend_reconstructionUnavailable =>
      'To urządzenie nie może wyświetlić podglądu rekonstrukcji.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'powtórzony $count razy',
      many: 'powtórzony $count razy',
      few: 'powtórzony $count razy',
      one: 'powtórzony raz',
      zero: 'żaden przekaźnik nie usłyszał',
    );
    return 'Pakiet $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'powtórzony $count razy',
      many: 'powtórzony $count razy',
      few: 'powtórzony $count razy',
      one: 'powtórzony raz',
      zero: 'żaden przekaźnik nie usłyszał',
    );
    return 'Pakiet odzyskiwania: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Przygotowywanie podglądu…';

  @override
  String get imageSend_tryAnother => 'Spróbuj innej wersji';

  @override
  String get imageSend_versionsHint =>
      'Każda wersja jest odtwarzana nieco inaczej. Wybierz tę, która najbardziej przypomina Twoje zdjęcie.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Wersja $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pakietu',
      many: '$count pakietów',
      few: '$count pakiety',
      one: '1 pakiet',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Model obrazowy nie jest jeszcze pobrany. Pobierz go w Ustawieniach, aby wysyłać obrazy.';

  @override
  String get imageSend_originalSize => 'Oryginalny';

  @override
  String get imageSend_onAirSize => 'W eterze';

  @override
  String get imageSend_quality => 'Jakość';

  @override
  String get imageSend_qualityStandard => 'Standard';

  @override
  String get imageSend_qualityHigh => 'Wysoko';

  @override
  String get imageSend_packetsLabel => 'Pakiet';

  @override
  String get imageSend_airtimeLabel => 'Czas w eterze';

  @override
  String get imageSend_sizeLabel => 'Dane';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakietów',
      one: 'pakiet',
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
  String get imageSend_radioUnknownTitle => 'Ustawienia radia nieznane';

  @override
  String get imageSend_radioUnknownBody =>
      'Połącz urządzenie, aby można było obliczyć czas trwania transmisji.';

  @override
  String get imageSend_longSendTitle => 'Długa transmisja';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Ten kanał będzie dostępny przez około $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Routing flood: każdy przekaźnik w zasięgu retransmituje każdy pakiet, przez co kanał pozostaje zajęty dłużej niż ten czas.';

  @override
  String get imageSend_parityTitle => 'Pakiet odzysku';

  @override
  String get imageSend_paritySubtitle =>
      'Jedna dodatkowa paczka. Wiadomości grupowe nie są potwierdzane, dzięki czemu odbiorca może odbudować obraz, jeśli zostanie utracona pojedyncza paczka.';

  @override
  String get imageSend_send => 'Wyślij';

  @override
  String get imageSend_cancel => 'Anuluj';

  @override
  String get imageSend_encodeFailed => 'Ten obraz nie mógł zostać zakodowany.';

  @override
  String get imageSend_codecDownloading =>
      'Model obrazowy jest nadal pobierany.';

  @override
  String get imageSend_codecUnavailable =>
      'Wysyłanie obrazu nie jest dostępne na tym urządzeniu.';

  @override
  String get imageSend_codecDisabled =>
      'Wiadomości ze zdjęciami są wyłączone w ustawieniach.';

  @override
  String get imageSend_deviceUnsupported =>
      'Ten radiodysk nie może wysyłać pakietów obrazu. Podłącz urządzenie z oprogramowaniem firmware 13 lub nowszym.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Obrazy są przesyłane jako dane grupowe, więc można je wysłać tylko do kanału — nie w wiadomości prywatnej.';

  @override
  String get imageSend_tooLarge =>
      'Obraz zakodowany do więcej pakietów niż pozwala format siatki.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'pakietów',
      one: 'pakiet',
    );
    return 'Obraz wysłany jako $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Obraz nie mogł zostać wysłany: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Wysyłanie obrazu — pakiet $sent z $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Węzeł $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return 'Otrzymano: $received z $total pakietów';
  }

  @override
  String get receivedImage_queued => 'Oczekiwanie na rozszyfrowanie';

  @override
  String get receivedImage_tapToDecode => 'Kliknij, aby odszyfrować';

  @override
  String get receivedImage_decoding => 'Odtwarzanie… około 1 sekundy';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Obraz niepełny — $received z $total pakietów dotarło';
  }

  @override
  String get receivedImage_corrupt => 'Obraz nie może zostać zrekonstruowany';

  @override
  String get receivedImage_decoderMissing =>
      'Otrzymano obraz — dekodowanie obrazu jest nieprawidłowe.';

  @override
  String get receivedImage_evicted => 'Obraz nie jest już przechowywany';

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
  String get receivedImage_retry => 'Spróbuj ponownie';

  @override
  String get receivedImage_decodeAgain => 'Zdekoduj ponownie';

  @override
  String get receivedImage_openSettings => 'Ustaw';

  @override
  String get receivedImage_tapToProcess => 'Kliknij, aby przetworzyć';

  @override
  String get receivedImage_save => 'Zapisz obraz';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Odtworzony przez AI z $bytes bajtów; drobne szczegóły są generowane, a nie przesyłane.';
  }

  @override
  String get receivedImage_syntheticBadge => 'Odtworzone przez AI';

  @override
  String get receivedImage_packetInfo => 'Informacje o pakiecie';

  @override
  String get receivedImage_parityRecovered =>
      'Jeden pakiet został odtworzony z pakietu odzysku.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Odtworzono w $ms ms';
  }

  @override
  String get receivedImage_saveFailed => 'Nie udało się zapisać obrazu';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'pakiety',
      one: 'pakiet',
    );
    return '$bytes bajtów · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds sekund';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes minut $seconds sekundy';
  }

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Powyżej 158 bajtów: wysyłane maksymalnie $count razy';
  }

  @override
  String get reviewMode_dialogTitle => 'Włączyć tryb recenzji?';

  @override
  String get reviewMode_dialogBody =>
      'Tryb recenzji łączy się z symulowanym radiem z przykładowymi kontaktami, kanałami i wiadomościami. Prawdziwe radio nie jest potrzebne.';

  @override
  String get reviewMode_confirm => 'Włącz';

  @override
  String get reviewMode_cancel => 'Anuluj';

  @override
  String get reviewMode_banner => 'Tryb recenzji — dane symulowane';

  @override
  String get reviewMode_sendTest => 'Wyślij wiadomość testową';

  @override
  String get reviewMode_testSent => 'Wiadomość testowa wkrótce nadejdzie.';

  @override
  String get reviewMode_exit => 'Wyjdź';

  @override
  String reviewMode_connectFailed(String error) {
    return 'Nie udało się uruchomić trybu recenzji: $error';
  }

  @override
  String get channels_waitForSync =>
      'Kanały są jeszcze wczytywane z radia. Spróbuj ponownie po zakończeniu synchronizacji.';

  @override
  String channels_nameTooLong(int maxBytes) {
    return 'Nazwa jest za długa (maks. $maxBytes bajtów).';
  }

  @override
  String repeater_valueRequired(String field) {
    return '$field: wpisz wartość';
  }

  @override
  String get repeater_floodMaxAdvert =>
      'Maks. liczba skoków flood dla advertów';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Maksymalna liczba skoków, które może pokonać rozgłaszany (flood) advert (0-64, domyślnie 8)';

  @override
  String get repeater_floodMaxUnscoped =>
      'Maks. liczba skoków flood bez zakresu';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Maksymalna liczba skoków dla floodów bez zakresu regionu (0-64, domyślnie 64). Niska wartość, np. 3, utrzymuje ruch bez zakresu lokalnie.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Jak maks. flood';

  @override
  String get repeater_rxDelay => 'Opóźnienie odbioru';

  @override
  String get repeater_rxDelayHelper =>
      'Wstrzymuje pakiety flood odebrane ze słabym sygnałem przed przekazaniem dalej, dzięki czemu ścieżki z silnym sygnałem są pierwsze i wysyłanych jest mniej duplikatów (0-20, 0 wyłącza).';

  @override
  String get repeater_cad => 'Wykrywanie aktywności kanału';

  @override
  String get repeater_cadHelper =>
      'Nasłuchuje aktywności przed nadawaniem i czeka, dopóki kanał jest zajęty. Działa razem z progiem zakłóceń.';

  @override
  String get repeater_adcMultiplier => 'Kalibracja napięcia baterii';

  @override
  String get repeater_adcMultiplierHelper =>
      'Mnożnik odczytu napięcia baterii (0-10). 0 używa wartości domyślnej płytki.';

  @override
  String get repeater_boardSupportNote =>
      'Nie każda płytka to obsługuje. Nieobsługiwane płytki odrzucają zmianę.';

  @override
  String get repeater_extraSf => 'Dodatkowe współczynniki rozpraszania';

  @override
  String get repeater_extraSfHelper =>
      'Do 3 dodatkowych współczynników rozpraszania, na których nasłuchiwać jednocześnie, oddzielonych przecinkami (na przykład 9,10). Pozostaw puste, aby wyłączyć.';

  @override
  String get repeater_lr2021Only =>
      'Tylko dla przekaźników z radiem LR2021. Inne przekaźniki nie mają tego ustawienia i je odrzucają.';

  @override
  String get losMapDetailTooltip => 'Szczegóły mapy';

  @override
  String get losUnitsTooltip => 'Jednostki';

  @override
  String get losDistance => 'Odległość';

  @override
  String get losClearance => 'Prześwit';

  @override
  String get losBlockedBy => 'Zablokowane przez';

  @override
  String get losObstruction => 'Przeszkoda';

  @override
  String losDistanceFromA(String distance) {
    return '$distance od A';
  }

  @override
  String get losWorstBadge => 'NAJGORSZA';

  @override
  String losBlockedAmount(String amount) {
    return 'Zablokowane $amount';
  }

  @override
  String get losFromA => 'Od A';

  @override
  String get losFromB => 'Od B';

  @override
  String get losElevation => 'Wysokość';

  @override
  String get losCenterOnMap => 'Wyśrodkuj na mapie';

  @override
  String get losStatusClear => 'Wolne';

  @override
  String get losStatusMarginal => 'Graniczne';

  @override
  String get losStatusBlocked => 'Zablokowane';

  @override
  String get losStatusCheckingShort => 'Sprawdzanie';

  @override
  String get losStatusNoResult => 'Brak wyniku';

  @override
  String get losSelectedPill => 'Wybrano';

  @override
  String get gif_tapToLoad => 'Dotknij, aby wczytać GIF';

  @override
  String get gif_loadFailedRetry =>
      'Nie można wczytać GIF-a\nDotknij, aby spróbować ponownie';

  @override
  String get qr_cameraPermissionDenied =>
      'Odmowa dostępu do aparatu.\nWłącz dostęp do aparatu w ustawieniach.';

  @override
  String get qr_cameraUnsupported =>
      'Aparat nie jest obsługiwany na tym urządzeniu.';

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
    return 'Nie udało się uruchomić aparatu.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(String error) {
    return 'Nie udało się pobrać modelu obrazów: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint => 'Ukryj: ukryty do czasu opuszczenia mapy.';

  @override
  String get map_markerRemoveHint =>
      'Usuń: pozostaje ukryty, dopóki nie przywrócisz go z menu filtrów.';

  @override
  String get map_markerRemoved => 'Znacznik usunięty';

  @override
  String get map_restoreRemovedMarkers => 'Przywróć usunięte znaczniki';

  @override
  String map_restoreRemovedMarkersSubtitle(int count) {
    return 'Usunięto: $count';
  }

  @override
  String map_markersRestored(int count) {
    return 'Przywrócono znaczniki: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Ustawić jako Twoją lokalizację?';

  @override
  String map_setLocationConfirmBody(String lat, String lon) {
    return 'Twój węzeł będzie ogłaszał tę pozycję:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Ustaw lokalizację';

  @override
  String get map_locationSetSuccess => 'Zaktualizowano lokalizację węzła';

  @override
  String get map_locationSetFailed =>
      'Urządzenie nie potwierdziło nowej lokalizacji. Spróbuj ponownie.';

  @override
  String map_poiClusterTitle(int count) {
    return 'Znaczniki tutaj: $count';
  }

  @override
  String map_poiClusterSemantics(int count) {
    return 'Udostępnione znaczniki: $count. Dotknij, aby je wyświetlić.';
  }

  @override
  String map_youWithMarkers(int count) {
    return 'Ty i znaczniki: $count';
  }

  @override
  String map_sharedMarkerSemantics(String label) {
    return 'Udostępniony znacznik: $label';
  }

  @override
  String map_nodeMarkerSemantics(String name, String type, String status) {
    return '$name, $type, $status';
  }

  @override
  String get map_requestLocation => 'Zaktualizuj lokalizację';

  @override
  String get map_locationUpdated => 'Lokalizacja zaktualizowana';

  @override
  String map_locationNotShared(String name) {
    return '$name odpowiedział bez lokalizacji';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Brak odpowiedzi od $name';
  }

  @override
  String mapCache_zoomLevel(int zoom) {
    return 'Zoom $zoom';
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
    return 'Pobieranie anulowane. Zapisano w pamięci podręcznej kafelki: $count.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Obszar zbyt duży';

  @override
  String mapCache_tooManyTiles(int count, int max) {
    return 'Ten obszar wymaga $count kafelków, co przekracza limit $max. Wybierz mniejszy obszar lub zmniejsz maksymalny zoom.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Spowoduje to usunięcie z tego urządzenia wszystkich wiadomości w tej rozmowie. Tej operacji nie można cofnąć.';

  @override
  String get channels_clearChatConfirm =>
      'Spowoduje to usunięcie z tego urządzenia wszystkich wiadomości w tym kanale, w tym odebranych obrazów. Tej operacji nie można cofnąć.';

  @override
  String get channels_timeNow => 'teraz';

  @override
  String channels_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String channels_timeHours(int hours) {
    return '$hours godz.';
  }

  @override
  String channels_timeDays(int days) {
    return '$days d';
  }

  @override
  String channels_indexChip(int index) {
    return 'KN $index';
  }

  @override
  String get reaction_unknownSender => 'Nieznany';

  @override
  String get pathMap_noSelfGpsFix => 'Lokalny węzeł nie ma pozycji GPS';

  @override
  String pathTrace_sendFailed(String error) {
    return 'Nie udało się wysłać śledzenia trasy: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Dane wysokościowe wymagają połączenia z internetem';

  @override
  String get losResultStale => 'Nieaktualne: zmieniono wysokość anteny';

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
  String get telemetry_loading => 'Wczytywanie telemetrii…';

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
      'Brak połączenia z radiem. Połącz się i spróbuj ponownie.';

  @override
  String get settings_requiresConnection =>
      'Połącz się z radiem, aby z tego korzystać';

  @override
  String settings_txPowerInvalidRange(int min, int max) {
    return 'Nieprawidłowa moc TX (od $min do $max dBm)';
  }

  @override
  String get settings_contactSettingsSaved => 'Zapisano ustawienia kontaktu';

  @override
  String get settings_batteryToggleHint =>
      'Dotknij, aby przełączyć między procentami a napięciem';

  @override
  String get settings_publicKeyCopyHint => 'Kopiuj klucz publiczny';

  @override
  String get settings_locationClearHelper =>
      'Pozostaw oba pola puste, aby usunąć swoją lokalizację.';

  @override
  String get settings_locationCleared => 'Lokalizacja usunięta';

  @override
  String get settings_regionFetchDiscovering =>
      'Wyszukiwanie pobliskich przekaźników…';

  @override
  String settings_regionFetchProgress(int current, int total) {
    return 'Odpytywanie przekaźnika $current z $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Nie są jeszcze znane żadne przekaźniki. Dodaj przekaźnik jako kontakt lub poczekaj, aż któryś się ogłosi, a następnie spróbuj ponownie.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Żaden pobliski przekaźnik nie odpowiedział. Zbliż się do przekaźnika i spróbuj ponownie.';

  @override
  String appSettings_sourceSummary(String label, String description) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Routing';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Resetuj ustawienia trasowania do domyślnych';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Przywróć ustawienia trasowania w tej sekcji do wartości domyślnych';

  @override
  String get appSettings_routingResetToDefault =>
      'Ustawienia trasowania zresetowane do domyślnych';

  @override
  String get appSettings_imageMessagesSection => 'Wiadomości z obrazami';

  @override
  String get appSettings_showApiKey => 'Pokaż klucz API';

  @override
  String get appSettings_hideApiKey => 'Ukryj klucz API';

  @override
  String get translation_defaultModelName => 'Model';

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
  String get repeater_radioDisconnected => 'Radio rozłączone';

  @override
  String get repeater_radioDisconnectedHint =>
      'Połącz się ponownie z radiem, aby wysyłać polecenia, odświeżać lub zapisywać zmiany.';

  @override
  String get repeater_cliSend => 'Wyślij polecenie';

  @override
  String get repeater_cliCopyTranscript => 'Kopiuj zapis';

  @override
  String get repeater_cliShareTranscript => 'Udostępnij zapis';

  @override
  String get repeater_cliTranscriptCopied => 'Skopiowano zapis';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Wyczyścić historię poleceń? Tej operacji nie można cofnąć.';

  @override
  String get repeater_cliCommandCopied => 'Command copied';

  @override
  String get repeater_cliSearchCommands => 'Szukaj poleceń';

  @override
  String get repeater_cliNoMatchingCommands => 'Brak pasujących poleceń';

  @override
  String get repeater_cliPaste => 'Paste';

  @override
  String get debugLog_clearConfirm =>
      'Wyczyścić wszystkie wpisy dziennika? Tej operacji nie można cofnąć.';

  @override
  String get repeater_unsavedChangesTitle => 'Niezapisane zmiany';

  @override
  String get repeater_unsavedChangesMessage =>
      'Masz zmiany, które nie zostały zapisane w przekaźniku.';

  @override
  String get repeater_discardChanges => 'Odrzuć';

  @override
  String repeater_actionSentNoReply(String action) {
    return '$action: polecenie wysłane. Przekaźnik nie odpowiada na to polecenie.';
  }

  @override
  String repeater_invalidSettingValue(String setting, String value) {
    return '$setting: $value jest nieprawidłowe';
  }

  @override
  String repeater_prvKeyLengthError(int length) {
    return 'Klucz prywatny musi mieć dokładnie $length znaków szesnastkowych';
  }

  @override
  String get contacts_advertFailed => 'Nie udało się wysłać ogłoszenia';

  @override
  String get contacts_manageGroups => 'Zarządzaj grupami';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Prefiks klucza $prefix';
  }

  @override
  String community_shortId(String id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Połączono z';

  @override
  String get usbChooseSerialPort => 'Wybierz port szeregowy';

  @override
  String neighbors_durationSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String neighbors_durationMinutes(int minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hours godz. $minutes min';
  }

  @override
  String get networkMap_settingsSection => 'Mapa sieci';

  @override
  String get networkMap_uploadTitle => 'Udostępniaj to, co słyszy moje radio';

  @override
  String get networkMap_uploadExplanation =>
      'Gdy ta opcja jest włączona, a radio połączone, aplikacja wysyła krótkie podsumowanie pakietów słyszanych przez radio do mapy sieci MeshCore Open, aby każdy mógł zobaczyć, jakie repeatery istnieją i jak się łączą. Wysyłany jest typ, trasa, liczba skoków, siła sygnału i rozmiar każdego pakietu oraz nazwy repeaterów i przybliżone lokalizacje z ich własnych rozgłoszeń. Nigdy nie wysyła treści wiadomości, informacji o tym, kto z kim rozmawia, nazw kanałów, Twoich kontaktów ani Twojej dokładnej pozycji: lokalizacje są zaokrąglane do około 2 km, a aplikacja co dzień dostaje nowy losowy identyfikator.';

  @override
  String get networkMap_whatWeCollect => 'Co zbieramy';

  @override
  String get networkMap_promptTitle => 'Pomóc w budowie mapy sieci?';

  @override
  String get networkMap_promptBody =>
      'NEXIS Mesh może udostępniać to, co słyszy Twoje radio, publicznej mapie sieci na map.meshcoreopen.org, aby każdy mógł zobaczyć, jakie repeatery istnieją i jak się łączą.\n\nNigdy nie wysyła treści wiadomości, informacji o tym, kto z kim rozmawia, nazw kanałów, Twoich kontaktów ani Twojej dokładnej pozycji. Lokalizacje są zaokrąglane do około 2 km.';

  @override
  String get networkMap_promptSettingsHint =>
      'Możesz to zmienić w dowolnym momencie w Ustawienia → Ustawienia aplikacji → Mapa sieci.';

  @override
  String get networkMap_promptAccept => 'Udostępnij';

  @override
  String get networkMap_promptDecline => 'Nie, dziękuję';

  @override
  String get networkMap_statusOff => 'Wyłączone. Nic nie jest wysyłane.';

  @override
  String get networkMap_statusWaiting =>
      'Włączone. Oczekiwanie na połączenie z radiem.';

  @override
  String get networkMap_statusNothingSent =>
      'Włączone. Nic jeszcze nie wysłano.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Ostatnio wysłano $time. Pakiety dzisiaj: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Lokalna';

  @override
  String get networkMap_sourceOnline => 'Online';

  @override
  String get networkMap_sourceBoth => 'Obie';

  @override
  String get networkMap_sourceLocalHint => 'Węzły słyszane przez Twoje radio';

  @override
  String get networkMap_sourceOnlineHint => 'Przekaźniki z mapy sieci online';

  @override
  String get networkMap_sourceBothHint =>
      'Węzły Twojego radia oraz mapa sieci online';

  @override
  String get networkMap_zoomInHint =>
      'Przybliż, aby zobaczyć mapę sieci online';

  @override
  String get networkMap_loadFailed => 'Nie udało się wczytać mapy sieci online';

  @override
  String get networkMap_inYourContacts => 'W Twoich kontaktach';

  @override
  String get networkMap_status => 'Stan';

  @override
  String get networkMap_statusActive => 'Aktywny w ostatniej godzinie';

  @override
  String get networkMap_statusRecent => 'Słyszany w ostatniej dobie';

  @override
  String get networkMap_statusStale => 'Dawno niesłyszany';

  @override
  String get networkMap_confirmed => 'Potwierdzony';

  @override
  String get networkMap_singleSource => 'Jedno źródło, jeszcze niepotwierdzone';

  @override
  String get networkMap_reports => 'Raporty';

  @override
  String get networkMap_locationEstimated =>
      'Przybliżona lokalizacja, oszacowana na podstawie tego, kto go słyszał';

  @override
  String get networkMap_locationAdvertised =>
      'Przybliżona lokalizacja, z jego własnego rozgłoszenia';

  @override
  String get networkMap_heardByRadio => 'Słyszany przez Twoje radio';

  @override
  String get networkMap_inYourArea => 'W Twojej okolicy';

  @override
  String get networkMap_farAway => 'Daleko. Zarządzanie tam nie dotrze.';

  @override
  String get networkMap_addToContacts => 'Dodaj do kontaktów';

  @override
  String get networkMap_manage => 'Zarządzaj';

  @override
  String get networkMap_addedToContacts => 'Dodano do kontaktów';

  @override
  String get networkMap_addFailed => 'Nie udało się dodać do kontaktów';

  @override
  String get networkMap_unnamed => 'Repeater bez nazwy';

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
      'Wesołego Halloween|Szczęśliwego Halloween|Straszne Halloween|Cukierek albo psikus|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'Szczęśliwego Święta Dziękczynienia|Wesołego Święta Dziękczynienia|Szczęśliwego Dnia Dziękczynienia|Wesołego Dnia Dziękczynienia|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'Wesołych Świąt|Wesołych Świąt Bożego Narodzenia|Wesołej Gwiazdki|Radosnych Świąt|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'Szczęśliwego Nowego Roku|Dobrego Nowego Roku|Udanego Nowego Roku|Happy New Year';

  @override
  String get chat_loadOlderMessages => 'Wczytaj starsze wiadomości';

  @override
  String get messageFilter_title => 'Filtr wiadomości';

  @override
  String get messageFilter_settingsSubtitle =>
      'Ukrywaj spam i powtarzające się wiadomości';

  @override
  String get messageFilter_enabled => 'Filtruj wiadomości';

  @override
  String get messageFilter_enabledSubtitle => 'Dotyczy wiadomości na kanałach';

  @override
  String get messageFilter_displayTitle => 'Przefiltrowane wiadomości';

  @override
  String get messageFilter_displayPlaceholder => 'Pokaż mały znacznik';

  @override
  String get messageFilter_displayHide => 'Ukryj całkowicie';

  @override
  String get messageFilter_displayHideHelp =>
      'Ukryte wiadomości pozostają na liście Przefiltrowanych wiadomości.';

  @override
  String get messageFilter_rulesSection => 'Twoje reguły';

  @override
  String get messageFilter_rulesEmpty =>
      'Brak reguł. Dodaj słowo, wyrażenie lub nazwę nadawcy, aby ukrywać pasujące wiadomości.';

  @override
  String get messageFilter_addRule => 'Dodaj regułę';

  @override
  String get messageFilter_editRule => 'Edytuj regułę';

  @override
  String get messageFilter_rulePattern => 'Słowo, wyrażenie lub nazwa';

  @override
  String get messageFilter_rulePatternHint => 'np. meshos';

  @override
  String get messageFilter_ruleWhere => 'Szukaj w';

  @override
  String get messageFilter_ruleFieldText => 'Treść wiadomości';

  @override
  String get messageFilter_ruleFieldSender => 'Nazwa nadawcy';

  @override
  String get messageFilter_ruleFieldBoth => 'Oba';

  @override
  String get messageFilter_ruleMatch => 'Dopasowanie';

  @override
  String get messageFilter_ruleMatchContains => 'Zawiera';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Całe słowo';

  @override
  String get messageFilter_ruleMatchExact => 'Dokładne';

  @override
  String get messageFilter_ruleDeleted => 'Reguła usunięta';

  @override
  String get messageFilter_ruleSaved => 'Reguła zapisana';

  @override
  String get messageFilter_automaticSection => 'Automatyczne';

  @override
  String get messageFilter_duplicates => 'Powtarzające się wiadomości';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Ta sama wiadomość wysłana ponownie lub przez kilku nadawców';

  @override
  String get messageFilter_repeatSends => 'Liczba wysłań uznawana za powtórkę';

  @override
  String messageFilter_repeatSendsSubtitle(int count) {
    return 'Ukryj wiadomość, gdy ten sam nadawca wyśle ją w ciągu 10 minut tyle razy: $count';
  }

  @override
  String get messageFilter_repeatedCharacters => 'Powtarzające się znaki';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Długie ciągi jednego znaku, np. „aaaaaaaaaaaaaaaaaaaa”';

  @override
  String get messageFilter_learning => 'Ucz się z oznaczeń Spam';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Przykłady: $spam spam i $notSpam nie-spam';
  }

  @override
  String get messageFilter_resetLearning => 'Zresetuj naukę';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Zapomnieć wszystko, czego nauczył się filtr z Twoich oznaczeń Spam i Nie spam? Twoje reguły zostaną zachowane.';

  @override
  String messageFilter_filteredMessages(int count) {
    return 'Przefiltrowane wiadomości ($count)';
  }

  @override
  String get messageFilter_filteredMessagesEmpty =>
      'Nic nie zostało przefiltrowane.';

  @override
  String get messageFilter_ghostSingle =>
      'Ukryta wiadomość · Dotknij, aby zobaczyć';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ukrytej wiadomości · Dotknij, aby zobaczyć',
      many: '$count ukrytych wiadomości · Dotknij, aby zobaczyć',
      few: '$count ukryte wiadomości · Dotknij, aby zobaczyć',
      one: '$count ukryta wiadomość · Dotknij, aby zobaczyć',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_ghostSingleExpanded =>
      'Pokazano ukrytą wiadomość · Dotknij, aby ukryć';

  @override
  String messageFilter_ghostManyExpanded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokazano $count ukrytej wiadomości · Dotknij, aby ukryć',
      many: 'Pokazano $count ukrytych wiadomości · Dotknij, aby ukryć',
      few: 'Pokazano $count ukryte wiadomości · Dotknij, aby ukryć',
      one: 'Pokazano 1 ukrytą wiadomość · Dotknij, aby ukryć',
    );
    return '$_temp0';
  }

  @override
  String messageFilter_reasonTextRule(String pattern) {
    return 'Przefiltrowano: pasuje do „$pattern”';
  }

  @override
  String messageFilter_reasonSenderRule(String pattern) {
    return 'Przefiltrowano: nadawca „$pattern”';
  }

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Przefiltrowano: powtarzające się znaki';

  @override
  String get messageFilter_reasonDuplicate =>
      'Przefiltrowano: powtórzona wiadomość';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Przefiltrowano: ta sama wiadomość od kilku nadawców';

  @override
  String get messageFilter_reasonLearned =>
      'Przefiltrowano: podobna do wiadomości oznaczonych jako spam';

  @override
  String get messageFilter_reasonManual =>
      'Przefiltrowano: oznaczyłeś to jako spam';

  @override
  String get messageFilter_notSpam => 'Nie spam';

  @override
  String get messageFilter_hideAgain => 'Ukryj';

  @override
  String get messageFilter_markSpam => 'Oznacz jako spam';

  @override
  String get messageFilter_markedSpam => 'Oznaczono jako spam';

  @override
  String get messageFilter_markedNotSpam => 'Oznaczono jako nie spam';

  @override
  String get messageFilter_filterSender => 'Filtruj tego nadawcę';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Ukryć wszystkie wiadomości od „$name”?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Filtruj podobne wiadomości…';

  @override
  String get messageFilter_channelToggle => 'Filtruj wiadomości na tym kanale';

  @override
  String get messageFilter_ghostIconTooltip =>
      'Ukryte przez Twój filtr wiadomości';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Offline · $name';
  }

  @override
  String get appBar_offline => 'Offline';

  @override
  String get appBar_reconnecting => 'Ponowne łączenie…';

  @override
  String get connectSheet_title => 'Połącz z radiem';

  @override
  String connectSheet_reconnect(String name) {
    return 'Połącz ponownie z $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Wybierz radio';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB lub TCP';

  @override
  String get connectSheet_stopReconnecting => 'Zatrzymaj ponowne łączenie';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Nie można połączyć z $name. Upewnij się, że jest włączone i w pobliżu.';
  }

  @override
  String get chat_composerOffline =>
      'Połącz się z radiem, aby wysyłać wiadomości';

  @override
  String get modelDownload_notDownloaded => 'Nie pobrano';

  @override
  String get modelDownload_downloading => 'Pobieranie';

  @override
  String get modelDownload_active => 'Aktywny';

  @override
  String get modelDownload_failed => 'Nie udało się pobrać';

  @override
  String get modelDownload_incomplete => 'Niekompletny';

  @override
  String get modelDownload_verifying => 'Sprawdzanie pobierania';

  @override
  String get modelDownload_useModel => 'Użyj tego modelu';

  @override
  String modelDownload_removeFailed(String error) {
    return 'Nie udało się usunąć modelu: $error';
  }

  @override
  String modelDownload_progress(String current, String total, String percent) {
    return '$current / $total MB ($percent%)';
  }

  @override
  String get chatCompression_title => 'Kompresja';

  @override
  String chatCompression_label(String mode) {
    return 'Kompresja: $mode';
  }

  @override
  String get chatCompression_off => 'Wyłączona';

  @override
  String get chatCompression_smaz => 'SMAZ';

  @override
  String get chatCompression_cyr2lat => 'Cyr2Lat';

  @override
  String get chatCompression_changeHint => 'Zmień kompresję w tej rozmowie';

  @override
  String get chatCompression_sheetSubtitle =>
      'Dotyczy wiadomości wysyłanych w tej rozmowie. Zapisane na tym telefonie.';

  @override
  String get chatCompression_offDescription =>
      'Bez kompresji. Wysyła tekst dokładnie tak, jak go wpisano. Każda aplikacja może go odczytać. Nie oszczędza bajtów.';

  @override
  String get chatCompression_smazDescription =>
      'Bezstratna kompresja krótkich tekstów. Aplikacja odbiorcy musi obsługiwać SMAZ; inne aplikacje pokażą nieczytelny tekst \"s:…\". Używana tylko wtedy, gdy zmniejsza wiadomość, więc nie każda wiadomość jest kompresowana.';

  @override
  String get chatCompression_cyr2latDescription =>
      'Stratna. Zamienia niektóre litery cyrylicy na podobne litery łacińskie (А→A, З→3), aby oszczędzić bajty. Czytelna w każdej aplikacji bez dekodowania, ale dokładne znaki się zmieniają, także w Twoich własnych wysłanych tu wiadomościach. Kopiowanie, wyszukiwanie i tekst techniczny mogą być zaburzone. Wyniki zależą od wybranego profilu.';

  @override
  String get chatCompression_profile => 'Profil Cyr2Lat';

  @override
  String get chatCompression_noStorageId =>
      'Nie można zmienić kompresji, dopóki ten kanał nie zsynchronizuje się z radiem.';

  @override
  String get chatCompression_saveFailed =>
      'Nie udało się zapisać ustawienia kompresji. Pokazano zapisane ustawienie.';

  @override
  String get messageMeta_smazCompressed => 'Skompresowano SMAZ';

  @override
  String get addContact_title => 'Dodaj kontakt';

  @override
  String get addContact_infoBanner =>
      'Jeśli znasz klucz publiczny osoby, z którą chcesz się skontaktować, możesz dodać ją ręcznie, nie czekając na jej anons.';

  @override
  String get addContact_contactType => 'Typ kontaktu';

  @override
  String get addContact_name => 'Nazwa';

  @override
  String get addContact_nameRequired => 'Wpisz nazwę';

  @override
  String get addContact_publicKeyHex => 'Klucz publiczny (hex)';

  @override
  String get addContact_publicKeyRequired => 'Wpisz klucz publiczny';

  @override
  String get addContact_publicKeyInvalid =>
      'Klucz publiczny musi mieć 64 znaki szesnastkowe (32 bajty)';

  @override
  String get addContact_clipboardKeyLoaded =>
      'Klucz publiczny wypełniony. Wybierz typ kontaktu, wpisz nazwę i dotknij zapisz.';

  @override
  String get addContact_fromDiscovered => 'Dodaj z odkrytych kontaktów';

  @override
  String get addContact_saveFailed => 'Nie udało się dodać kontaktu.';

  @override
  String get coordinateMap_title => 'Lokalizacja';

  @override
  String get coordinate_copyLocation => 'Kopiuj lokalizację';

  @override
  String get coordinate_openInMaps => 'Otwórz w mapach';

  @override
  String get coordinate_copied => 'Skopiowano lokalizację';

  @override
  String get chess_menuGames => 'Gry w szachy';

  @override
  String chess_menuGamesCount(int count) {
    return 'Gry w szachy ($count)';
  }

  @override
  String get chess_sheetTitle => 'Szachy';

  @override
  String get chess_sectionNewGame => 'Nowa gra';

  @override
  String get chess_sectionYourGames => 'Twoje gry';

  @override
  String get chess_sectionInvites => 'Otwarte zaproszenia';

  @override
  String get chess_sectionLive => 'Gry w toku';

  @override
  String get chess_sectionFinished => 'Zakończone';

  @override
  String get chess_newChallenge => 'Rzuć komuś wyzwanie';

  @override
  String get chess_newChallengeSubtitle =>
      'Wybierz kogoś ostatnio słyszanego na tym kanale';

  @override
  String get chess_newOpenInvite => 'Opublikuj otwarte zaproszenie';

  @override
  String get chess_newOpenInviteSubtitle => 'Każdy na tym kanale może przyjąć';

  @override
  String get chess_emptyTitle => 'Brak gier';

  @override
  String get chess_emptySubtitle =>
      'Rzuć komuś wyzwanie lub opublikuj otwarte zaproszenie. Każdy na kanale może oglądać.';

  @override
  String chess_vs(String white, String black) {
    return '$white vs $black';
  }

  @override
  String get chess_unknownPlayer => 'Nieznany';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter rzuca wyzwanie: $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Twoje otwarte zaproszenie';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Rzucono wyzwanie: $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Gra z $name';
  }

  @override
  String get chess_rowStarting => 'Oczekiwanie na początek gry';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Ruch $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name szuka partii';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name rzuca Ci wyzwanie';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Czas na ruch: $deadline';
  }

  @override
  String get chess_accept => 'Przyjmij';

  @override
  String get chess_decline => 'Odrzuć';

  @override
  String get chess_remove => 'Usuń';

  @override
  String get chess_cancelInvite => 'Anuluj zaproszenie';

  @override
  String get chess_cancelInviteTitle => 'Anulować to zaproszenie?';

  @override
  String get chess_sendFailed =>
      'Nie udało się wysłać. Sprawdź połączenie z radiem.';

  @override
  String chess_challengeSent(String name) {
    return 'Wyzwanie wysłane do: $name';
  }

  @override
  String get chess_inviteSent => 'Otwarte zaproszenie opublikowane';

  @override
  String get chess_pickOpponent => 'Kogo wyzwać';

  @override
  String get chess_noRecentSenders => 'Nikt ostatnio nie pisał na tym kanale.';

  @override
  String get chess_deadlineLabel => 'Czas na ruch';

  @override
  String get chess_deadlineNone => 'Bez limitu';

  @override
  String get chess_deadline15m => '15 minut';

  @override
  String get chess_deadline1h => '1 godzina';

  @override
  String get chess_deadline6h => '6 godzin';

  @override
  String get chess_deadline1d => '1 dzień';

  @override
  String get chess_deadline3d => '3 dni';

  @override
  String get chess_colourLabel => 'Twój kolor';

  @override
  String get chess_colourRandom => 'Losowy';

  @override
  String get chess_colourWhite => 'Białe';

  @override
  String get chess_colourBlack => 'Czarne';

  @override
  String get chess_sendChallenge => 'Wyślij wyzwanie';

  @override
  String get chess_postInvite => 'Opublikuj zaproszenie';

  @override
  String get chess_gameGone => 'Ta gra jest już niedostępna.';

  @override
  String chess_playerYou(String name) {
    return '$name (Ty)';
  }

  @override
  String get chess_toMoveChip => 'Na ruchu';

  @override
  String get chess_statusYourMove => 'Twój ruch';

  @override
  String chess_statusWaiting(String name) {
    return 'Oczekiwanie na: $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Ruch: $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Pozostało $time na ten ruch';
  }

  @override
  String get chess_statusOverdue => 'Czas na ten ruch minął';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name proponuje remis';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Szachownica pojawi się wraz z następnym ruchem.';

  @override
  String get chess_statusUnverified =>
      'Gracze nie zostali jeszcze potwierdzeni. Poproś o aktualizację, aby ich sprawdzić.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Gracze niepotwierdzeni: ten telefon nie słyszał zaproszenia.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Twój ruch mógł nie zostać wysłany. Dotknij „Poproś o aktualizację”, aby wysłać go ponownie.';

  @override
  String get chess_actionResign => 'Poddaj się';

  @override
  String get chess_actionOfferDraw => 'Zaproponuj remis';

  @override
  String get chess_actionAcceptDraw => 'Przyjmij remis';

  @override
  String get chess_actionClaimTimeout => 'Zgłoś wygraną na czas';

  @override
  String get chess_actionNudge => 'Poproś o aktualizację';

  @override
  String get chess_actionNudgeTooltip =>
      'Poproś graczy o ponowne wysłanie ostatniego ruchu';

  @override
  String get chess_resignConfirmTitle => 'Poddać tę grę?';

  @override
  String get chess_resignConfirmBody => 'Przeciwnik wygrywa.';

  @override
  String get chess_movesTitle => 'Ruchy';

  @override
  String get chess_noMovesYet => 'Brak ruchów';

  @override
  String get chess_movesMissed => '(pominięty)';

  @override
  String get chess_promoteTitle => 'Promuj na';

  @override
  String get chess_pieceQueen => 'Hetman';

  @override
  String get chess_pieceRook => 'Wieża';

  @override
  String get chess_pieceBishop => 'Goniec';

  @override
  String get chess_pieceKnight => 'Skoczek';

  @override
  String get chess_pieceKing => 'Król';

  @override
  String get chess_piecePawn => 'Pion';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, białe';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, czarne';
  }

  @override
  String get chess_resultDraw => 'Remis';

  @override
  String chess_resultWon(String name) {
    return 'Wygrywa $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Szach mat';

  @override
  String get chess_endResignation => 'Poddanie';

  @override
  String get chess_endTimeout => 'Na czas';

  @override
  String get chess_endDrawAgreed => 'Remis za zgodą';

  @override
  String get chess_endStalemate => 'Pat';

  @override
  String get chess_endInsufficient => 'Zbyt mało figur do mata';

  @override
  String get chess_endFiftyMoves => 'Reguła 50 posunięć';

  @override
  String get chess_endRepetition => 'Powtórzenie pozycji';

  @override
  String get chess_endCancelled => 'Zaproszenie anulowane';

  @override
  String get chess_endDeclined => 'Wyzwanie odrzucone';

  @override
  String get chess_endExpired => 'Zaproszenie wygasło';

  @override
  String get chess_endTaken => 'Ktoś inny przyjął pierwszy';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours godz. $minutes min';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days d $hours godz.';
  }

  @override
  String get chess_notificationSender => 'Szachy';

  @override
  String chess_notifyChallenge(String name) {
    return '$name rzuca Ci wyzwanie w szachy';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name przyjął(-ęła) Twoją grę';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name przyjął(-ęła) Twoją grę. Grasz białymi, Twój ruch.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name odrzucił(a) Twoje wyzwanie';
  }

  @override
  String get chess_notifyTaken => 'Ktoś inny przyjął tę grę pierwszy';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Twoja gra się rozpoczęła. Grasz białymi, Twój ruch.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name zagrał(a) $move. Twój ruch.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Twoja gra z $name dobiegła końca';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name poddał(a) się. Wygrywasz.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name proponuje remis';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name przyjął(-ęła) remis';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name zgłosił(a) wygraną na czas';
  }
}
