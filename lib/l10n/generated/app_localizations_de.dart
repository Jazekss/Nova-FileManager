// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Nova File Manager';

  @override
  String get navHome => 'Start';

  @override
  String get navFiles => 'Dateien';

  @override
  String get navSearch => 'Suche';

  @override
  String get permTitle => 'Speicherzugriff erforderlich';

  @override
  String get permBody =>
      'Nova benötigt den Zugriff „Alle Dateien“, um Dateien im internen Speicher und auf der SD-Karte zu durchsuchen, zu kopieren und zu verschieben.\n\nSelbst damit blockiert Android den Zugriff auf Android/data-Ordner anderer Apps, und echte Systemdateien erfordern Root.';

  @override
  String get permGrant => 'Zugriff erlauben';

  @override
  String get permContinueLimited => 'Mit eingeschränktem Zugriff fortfahren';

  @override
  String get settings => 'Einstellungen';

  @override
  String get appearance => 'Erscheinungsbild';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get sizeUnits => 'Größeneinheiten';

  @override
  String get unitAuto => 'Auto';

  @override
  String get showHidden => 'Versteckte Dateien anzeigen';

  @override
  String get showHiddenSubtitle =>
      'Dateien und Ordner, die mit einem Punkt beginnen';

  @override
  String get language => 'Sprache';

  @override
  String get languageSystem => 'Systemsprache';

  @override
  String get about => 'Über';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get developerLine => 'Entwickelt von JKdizains — jkdizains.lv';

  @override
  String get developerThanks =>
      'Von einer einzigen Person entwickelt. Danke für deine Unterstützung!';

  @override
  String get coffeeButton => 'Spendiere mir einen Kaffee';

  @override
  String get storage => 'Speicher';

  @override
  String get internalStorage => 'Interner Speicher';

  @override
  String get sdCard => 'SD-Karte';

  @override
  String get save => 'Speichern';

  @override
  String get saved => 'Gespeichert';

  @override
  String get fileTooLarge => 'Datei ist zu groß zum Bearbeiten';

  @override
  String get change => 'Ändern';

  @override
  String get renameExtWarnTitle => 'Erweiterung ändern?';

  @override
  String renameExtWarnBody(String oldExt, String newExt) {
    return 'Das Ändern von $oldExt auf $newExt kann dazu führen, dass andere Apps die Datei nicht mehr öffnen.';
  }

  @override
  String get shareWifi => 'Per WLAN teilen';

  @override
  String get wifiTransfer => 'WLAN-Übertragung';

  @override
  String get wifiCardSubtitle =>
      'Dateien mit einem Computer senden und empfangen';

  @override
  String get wifiOpenHint => 'Öffne diese Adresse am Computer (gleiches WLAN)';

  @override
  String get wifiSharedFiles => 'Geteilte Dateien';

  @override
  String wifiUploadNote(String path) {
    return 'Uploads werden in $path gespeichert';
  }

  @override
  String wifiReceived(String name) {
    return 'Empfangen: $name';
  }

  @override
  String get wifiStop => 'Freigabe stoppen';

  @override
  String get vault => 'Tresor';

  @override
  String get vaultCardSubtitle => 'Verschlüsselte private Dateien';

  @override
  String get vaultUnlockReason => 'Tresor entsperren';

  @override
  String get vaultSetPin => 'PIN festlegen (4–8 Ziffern)';

  @override
  String get vaultEnterPin => 'Tresor-PIN eingeben';

  @override
  String get vaultUnlock => 'Entsperren';

  @override
  String get vaultUseBiometric => 'Biometrie verwenden';

  @override
  String get vaultPinTooShort => 'PIN muss mindestens 4 Ziffern haben';

  @override
  String get vaultWrongPin => 'Falsche PIN';

  @override
  String get vaultEmpty => 'Tresor ist leer';

  @override
  String get vaultEmptyHint =>
      'Dateien hierher verschieben: Kontextmenü der Datei → In Tresor verschieben';

  @override
  String get vaultExport => 'Aus Tresor exportieren';

  @override
  String get movedToVault => 'In Tresor verschoben';

  @override
  String get exported => 'Exportiert';

  @override
  String get moveToVault => 'In Tresor verschieben';

  @override
  String get convertTo => 'Konvertieren zu';

  @override
  String get converted => 'Konvertiert';

  @override
  String get convertFailed => 'Datei konnte nicht konvertiert werden';

  @override
  String get download => 'Herunterladen';

  @override
  String get downloaded => 'Heruntergeladen';

  @override
  String get upload => 'Hochladen';

  @override
  String get uploaded => 'Hochgeladen';

  @override
  String get signOut => 'Abmelden';

  @override
  String get driveIntro =>
      'Melde dich an, um deine Google-Drive-Dateien zu durchsuchen und zu verwalten.';

  @override
  String get driveScopeNote =>
      'Nova nutzt die kleinste Drive-Berechtigung: Es sieht nur Dateien, die die App selbst erstellt oder darüber geöffnet hat.';

  @override
  String get driveSignIn => 'Mit Google anmelden';

  @override
  String get driveSignInFailed => 'Anmeldung abgebrochen oder fehlgeschlagen';

  @override
  String get driveTrashQ => 'In den Drive-Papierkorb verschieben?';

  @override
  String get comingSoon => 'Demnächst';

  @override
  String get sharedToPc => 'An PC freigegeben';

  @override
  String get sharedFromPc => 'Vom PC freigegeben';

  @override
  String get pairWithPc => 'Mit dem Computer koppeln';

  @override
  String get pcPairHint =>
      'Öffne Nova File Manager Desktop auf dem PC und zeige den Kopplungs-QR im Verbindungsmenü.';

  @override
  String get invalidPairLink => 'Ungültiger Kopplungslink';

  @override
  String get uploadHere => 'Hier hochladen';

  @override
  String get sharePhoneFolder => 'Telefonordner freigeben';

  @override
  String get pairFailed => 'Kopplung fehlgeschlagen';

  @override
  String get pair => 'Koppeln';

  @override
  String get disconnect => 'Trennen';

  @override
  String get scanQr => 'QR scannen';

  @override
  String get pcShare => 'PC-Freigabe';

  @override
  String get enterManually => 'Link manuell eingeben';

  @override
  String get enterPairLink => 'Kopplungslink eingeben';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get pressAgainToExit => 'Zum Beenden erneut zurück drücken';

  @override
  String get shareThumbs => 'Miniaturen in PC-Freigabe';

  @override
  String get shareThumbsNote =>
      'Zeigt Bild-/Video-/APK-Vorschauen beim PC-Ordner-Browsing — lädt langsamer.';

  @override
  String get noStorage => 'Keine Speicher gefunden';

  @override
  String get notAvailable => 'Nicht verfügbar';

  @override
  String get noData => 'Keine Daten';

  @override
  String freeOf(Object free, Object total) {
    return '$free frei von $total';
  }

  @override
  String get installedApps => 'Installierte Apps';

  @override
  String get recycleBin => 'Papierkorb';

  @override
  String binItems(Object count, Object size) {
    return '$count Elemente · $size';
  }

  @override
  String get quickAccess => 'Schnellzugriff';

  @override
  String get androidLimits => 'Android-Einschränkungen';

  @override
  String get limitData =>
      'Android/data und Android/obb anderer Apps werden von Android 11+ blockiert, auch mit Zugriff auf alle Dateien.';

  @override
  String get limitSystem =>
      'Echte Systemdateien (/system, /data) erfordern Root — diese App nutzt kein Root.';

  @override
  String get limitSd =>
      'Auf manchen Geräten erfordern Schreibzugriffe auf die SD-Karte eine Freigabe über die Systemauswahl.';

  @override
  String get fileManager => 'Dateimanager';

  @override
  String get newFolder => 'Neuer Ordner';

  @override
  String get folderName => 'Ordnername';

  @override
  String get select => 'Auswählen';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get openWith => 'Öffnen mit';

  @override
  String get rename => 'Umbenennen';

  @override
  String get copyTo => 'Kopieren nach...';

  @override
  String get moveTo => 'Verschieben nach...';

  @override
  String get createZip => 'ZIP erstellen';

  @override
  String get properties => 'Eigenschaften';

  @override
  String get delete => 'Löschen';

  @override
  String get view => 'Ansicht';

  @override
  String get viewDetailed => 'Detaillierte Liste';

  @override
  String get viewSmall => 'Kleine Symbole';

  @override
  String get viewLarge => 'Große Symbole';

  @override
  String get sort => 'Sortieren';

  @override
  String get sortName => 'Name';

  @override
  String get sortSize => 'Größe';

  @override
  String get sortDate => 'Datum';

  @override
  String selectedCount(Object count) {
    return '$count ausgewählt';
  }

  @override
  String deleteTitle(Object count) {
    return '$count Element(e) löschen?';
  }

  @override
  String get deleteBody =>
      'In den Papierkorb verschieben, um sie später wiederherzustellen, oder endgültig löschen.';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ok => 'OK';

  @override
  String get close => 'Schließen';

  @override
  String get deletePermanently => 'Endgültig löschen';

  @override
  String get toRecycleBin => 'In den Papierkorb';

  @override
  String get movedToBin => 'In den Papierkorb verschoben';

  @override
  String get deleted => 'Gelöscht';

  @override
  String get moved => 'Verschoben';

  @override
  String get copied => 'Kopiert';

  @override
  String get renamed => 'Umbenannt';

  @override
  String get folderCreated => 'Ordner erstellt';

  @override
  String get zipCreated => 'ZIP erstellt';

  @override
  String get noAppToOpen => 'Keine App zum Öffnen dieser Datei gefunden';

  @override
  String get retry => 'Wiederholen';

  @override
  String get emptyFolder => 'Dieser Ordner ist leer';

  @override
  String get sameFolderError => 'Ziel ist der aktuelle Ordner';

  @override
  String get permissionDeniedError =>
      'Zugriff verweigert. Einige Orte (z. B. Android/data oder Systemordner) sind von Android eingeschränkt und erfordern besonderen Zugriff.';

  @override
  String get typeFolder => 'Ordner';

  @override
  String typeFile(Object ext) {
    return 'Datei (.$ext)';
  }

  @override
  String get propType => 'Typ';

  @override
  String get propPath => 'Pfad';

  @override
  String get propSize => 'Größe';

  @override
  String get propModified => 'Geändert';

  @override
  String get propCreated => 'Erstellt';

  @override
  String get chooseDestination => 'Ziel wählen';

  @override
  String get up => 'Nach oben';

  @override
  String get noSubfolders => 'Keine Unterordner';

  @override
  String get selectHere => 'Hier auswählen';

  @override
  String get cannotOpenFolder => 'Ordner kann nicht geöffnet werden';

  @override
  String get fileNamePattern => 'Dateiname oder Muster';

  @override
  String get searchHint => 'z. B. *.pdf oder bericht';

  @override
  String get wholeStorage => 'Ganzer Speicher';

  @override
  String get searchWholeStorage => 'Ganzen Speicher durchsuchen';

  @override
  String get fromDate => 'Von Datum';

  @override
  String get toDate => 'Bis Datum';

  @override
  String get clearDates => 'Daten löschen';

  @override
  String get search => 'Suchen';

  @override
  String scannedCount(Object count) {
    return '$count Elemente durchsucht…';
  }

  @override
  String get noResults => 'Noch keine Ergebnisse';

  @override
  String get emptyBinQ => 'Papierkorb leeren?';

  @override
  String get emptyBinBody =>
      'Alle Elemente werden endgültig gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get emptyBin => 'Leeren';

  @override
  String get binEmptied => 'Papierkorb geleert';

  @override
  String get binEmpty => 'Papierkorb ist leer';

  @override
  String get restore => 'Wiederherstellen';

  @override
  String get restored => 'Wiederhergestellt';

  @override
  String get deleteForeverQ => 'Endgültig löschen?';

  @override
  String get extractAll => 'Alle entpacken';

  @override
  String get archiveEmpty => 'Archiv ist leer';

  @override
  String archiveReadError(Object error) {
    return 'Archiv konnte nicht gelesen werden: $error';
  }

  @override
  String extractedTo(Object path) {
    return 'Entpackt nach $path';
  }

  @override
  String extractFailed(Object error) {
    return 'Entpacken fehlgeschlagen: $error';
  }

  @override
  String cannotPlay(Object error) {
    return 'Wiedergabe nicht möglich: $error';
  }

  @override
  String get pcReconnecting =>
      'PC nicht erreichbar – Verbindung wird automatisch wiederhergestellt…';

  @override
  String get pcRejected =>
      'Der PC erkennt dieses Telefon nicht mehr. Scanne den QR-Code erneut.';

  @override
  String get pcUnreachableHint =>
      'PC nicht erreichbar. Prüfe, ob Nova Transfer geöffnet ist, beide Geräte im selben WLAN sind und die Windows-Firewall Nova Transfer erlaubt.';

  @override
  String get otherDevices => 'Andere Geräte';

  @override
  String get otherDevicesHint =>
      'Verbinde deine anderen Computer und Telefone, um Dateien schnell zu übertragen. Nova muss auf beiden Geräten geöffnet sein; gekoppelte Geräte verbinden sich selbst neu.';

  @override
  String get thisDevice => 'Dieses Gerät';

  @override
  String get deviceName => 'Gerätename';

  @override
  String get devices => 'Geräte';

  @override
  String get addDevice => 'Gerät hinzufügen';

  @override
  String get pairCode => 'Code';

  @override
  String get deviceAddress => 'Adresse';

  @override
  String get pairCodeWrong =>
      'Falscher oder abgelaufener Code – prüfe ihn und versuche es erneut.';

  @override
  String get deviceUnreachable =>
      'Gerät nicht erreichbar. Ist Nova dort geöffnet und im selben WLAN?';

  @override
  String get noDevices => 'Noch keine Geräte';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline – öffne dort Nova';

  @override
  String get deviceRejected => 'Dieses Gerät hat die Kopplung entfernt';

  @override
  String get removeDevice => 'Gerät entfernen';

  @override
  String get removeDeviceNote =>
      'Beide Geräte vergessen einander. Zum erneuten Koppeln ist ein neuer Code nötig.';

  @override
  String get shareWith => 'Teilen mit';

  @override
  String get shareAll => 'Alle gekoppelten Geräte';

  @override
  String get deviceOffline =>
      'Gerät antwortet nicht – öffne dort Nova im selben WLAN.';

  @override
  String pairedWith(String name) {
    return 'Verbunden mit $name';
  }

  @override
  String receivedFrom(String name, String file) {
    return 'Empfangen von $name: $file';
  }

  @override
  String get otherDevicesCard => 'Weitere Computer und Telefone';

  @override
  String get scanOtherQr => 'QR des anderen Geräts scannen';

  @override
  String get showMyQr => 'QR dieses Telefons anzeigen';

  @override
  String get enterAddressCode => 'Adresse und Code eingeben';

  @override
  String get pcAddress => 'PC-Adresse';

  @override
  String get myQrHint =>
      'Öffne auf dem anderen Gerät Nova → Andere Geräte → Gerät hinzufügen und scanne diesen QR oder gib Adresse und Code ein. Der Code gilt einmal.';

  @override
  String get sharedWithDevices => 'Von diesem Telefon geteilt';

  @override
  String get shareScopeAll => 'Alle Geräte';

  @override
  String get addShare => 'Ordner oder Datei teilen';

  @override
  String get appsCardSubtitle => 'Größe, zuletzt genutzt, deinstallieren';

  @override
  String get files => 'Dateien';

  @override
  String get filesCardSubtitle =>
      'Fotos, Videos, Dokumente u. a. nach Kategorie';

  @override
  String get uninstall => 'Deinstallieren';

  @override
  String uninstallQ(int count) {
    return '$count Apps deinstallieren?';
  }

  @override
  String get uninstallNote =>
      'Android fragt bei jeder App nach. Beim Deinstallieren werden auch Cache und private Daten gelöscht; zurückgelassene Ordner bieten wir danach zum Löschen an.';

  @override
  String uninstalledCount(int count) {
    return '$count Apps deinstalliert';
  }

  @override
  String get total => 'Gesamt';

  @override
  String get appInfo => 'App-Info';

  @override
  String get appInfoNote =>
      'Cache oder Daten dieser App in den Android-Einstellungen leeren';

  @override
  String get cleaner => 'Bereinigung';

  @override
  String get sortBySize => 'Größe';

  @override
  String get sortByLastUsed => 'Zuletzt genutzt (älteste zuerst)';

  @override
  String get sortByName => 'Name';

  @override
  String get sortByDate => 'Datum';

  @override
  String appsSummary(int count, String size) {
    return '$count Apps · $size';
  }

  @override
  String get cacheTotal => 'Cache';

  @override
  String get usageAccessTitle => '„Nutzungsdatenzugriff“ erlauben';

  @override
  String get usageAccessNote =>
      'Nötig, um volle App-Größe, Cache und letzte Nutzung anzuzeigen.';

  @override
  String get allow => 'Erlauben';

  @override
  String get neverUsed => 'Länger nicht genutzt';

  @override
  String get lastUsedUnknown => 'Zuletzt genutzt: Nutzungszugriff erlauben';

  @override
  String get lastUsed => 'Zuletzt genutzt';

  @override
  String get leftoversTitle => 'Zurückgelassene Ordner';

  @override
  String get leftoversNote =>
      'Diese Ordner gehörten zu den entfernten Apps. Entferne das Häkchen bei allem, was bleiben soll.';

  @override
  String get keep => 'Behalten';

  @override
  String deletedCount(int count) {
    return '$count Elemente gelöscht';
  }

  @override
  String get rescan => 'Erneut scannen';

  @override
  String get clearAllCaches => 'Cache aller Apps leeren';

  @override
  String get clearAllCachesQ => 'Cache aller Apps leeren?';

  @override
  String get clearAllCachesNote =>
      'Android fragt nach. Apps behalten Daten und Anmeldungen – nur temporäre Dateien werden entfernt.';

  @override
  String get clearAllCachesUnavailable =>
      'Benötigt Android 11+ und Zugriff auf alle Dateien. Bei älterem Android die App-Info öffnen.';

  @override
  String get clear => 'Leeren';

  @override
  String deleteJunkQ(int count) {
    return '$count Elemente löschen?';
  }

  @override
  String get deleteJunkNote =>
      'Das ist endgültig – nichts landet im Papierkorb.';

  @override
  String get junkThumbs => 'Vorschaubild-Caches';

  @override
  String get junkTemp => 'Temporäre Dateien';

  @override
  String get junkCacheDirs => 'Cache-Ordner';

  @override
  String get junkTempDirs => '„Temp“-Ordner (vorher prüfen)';

  @override
  String get junkLogs => 'Protokolldateien';

  @override
  String get junkEmpty => 'Leere Ordner';

  @override
  String get junkLeftovers => 'Von deinstallierten Apps';

  @override
  String get junkNova => 'Temporäre Nova-Dateien';

  @override
  String get deleteSelected => 'Ausgewählte löschen';

  @override
  String get scanning => 'Wird gescannt…';

  @override
  String get appCaches => 'App-Caches';

  @override
  String get appCachesNote =>
      'Hake die zu leerenden Apps an oder leere alles auf einmal.';

  @override
  String get junkFiles => 'Unnötige Dateien';

  @override
  String get selectNone => 'Keine auswählen';

  @override
  String get noJunk => 'Nichts zu bereinigen – super!';

  @override
  String get catImages => 'Bilder';

  @override
  String get catVideos => 'Videos';

  @override
  String get catAudio => 'Audio';

  @override
  String get catDocuments => 'Dokumente';

  @override
  String get catArchives => 'Archive';

  @override
  String get catApks => 'Installationsdateien (APK)';

  @override
  String get catLarge => 'Große Dateien (100 MB+)';

  @override
  String get catOther => 'Andere Dateien';

  @override
  String moveToBinQ(int count) {
    return '$count Dateien in den Papierkorb verschieben?';
  }

  @override
  String get moveToBinNote =>
      'Du kannst sie aus dem Papierkorb wiederherstellen.';

  @override
  String movedToBinN(int count) {
    return '$count in den Papierkorb verschoben';
  }

  @override
  String moveFilesQ(int count) {
    return '$count Dateien hierher verschieben?';
  }

  @override
  String get move => 'Verschieben';

  @override
  String movedCount(int count) {
    return '$count Dateien verschoben';
  }

  @override
  String get pcAddressHelp =>
      'Adresse und Code aus Nova Transfer → Verbindung verwenden (nicht „Andere Geräte“).';

  @override
  String get pcAddressBad =>
      'Adresse eingeben, z. B. 192.168.1.10 oder 192.168.1.10:48320';

  @override
  String get pcOtherDevicesCode =>
      'Diese Adresse/dieser Code gehört zu „Andere Geräte“. Für deinen PC: Nova Transfer → Verbindung.';

  @override
  String get receiveFolder => 'Ordner für empfangene Dateien';

  @override
  String get receiveFolderDefault => 'Download/Nova (Standard)';

  @override
  String get share => 'Teilen';

  @override
  String get shareApps => 'Mit einer App senden';

  @override
  String get shareAppsNote => 'WhatsApp, E-Mail, Quick Share u. a.';

  @override
  String get shareBluetoothNote => 'An ein Gerät in der Nähe';

  @override
  String get shareSave => 'Kopie speichern';

  @override
  String get shareSaveNote => 'Telefon, SD-Karte oder Google Drive';

  @override
  String get shareToPc => 'An meinen Computer senden';

  @override
  String get shareToPcNote => 'Verbunden';

  @override
  String get shareToPcOffline => 'Gerade nicht verbunden – öffne Nova Transfer';

  @override
  String get shareToPcFailed =>
      'Senden fehlgeschlagen. Prüfe, ob Nova Transfer geöffnet und im selben WLAN ist.';

  @override
  String get shareUpdatePc =>
      'Aktualisiere Nova Transfer auf dem Computer, um Dateien so zu empfangen.';

  @override
  String get shareSending => 'Wird an den Computer gesendet…';

  @override
  String get shareZipping => 'Ordner wird vorbereitet (ZIP)…';

  @override
  String get shareNoBluetooth =>
      'Dieses Telefon kann diese Dateien nicht per Bluetooth senden.';

  @override
  String shareSaved(int count) {
    return 'Gespeichert: $count';
  }

  @override
  String shareSentToPc(int count) {
    return 'An den Computer gesendet: $count';
  }

  @override
  String shareFailed(String error) {
    return 'Teilen fehlgeschlagen: $error';
  }

  @override
  String get preview => 'Vorschau';

  @override
  String get analyzer => 'Speicheranalyse';

  @override
  String usedOf(String used, String total) {
    return '$used von $total belegt';
  }

  @override
  String get partApps => 'Apps';

  @override
  String get partAppData => 'App-Daten';

  @override
  String get partCache => 'App-Cache';

  @override
  String get partSystem => 'System und Sonstiges';

  @override
  String get partRestWithApps => 'Apps, System und Sonstiges';

  @override
  String get largestFolders => 'Größte Ordner';

  @override
  String cleanCache(String size) {
    return 'Cache leeren ($size)';
  }

  @override
  String get chooseApps => 'Apps auswählen';

  @override
  String clearPickedCaches(int count, String size) {
    return 'Cache leeren: $count Apps ($size)';
  }

  @override
  String get clearOneHowTo =>
      'Android öffnet die Seite dieser App: Speicher → Cache leeren antippen und zurückgehen. Nova macht mit der nächsten weiter.\n\nNicht „Speicherinhalt/Daten löschen“ antippen – das löscht die App-Daten.';

  @override
  String cacheFreed(String size) {
    return '$size freigegeben';
  }

  @override
  String get deleteJunkFiles => 'Unnötige Dateien löschen';

  @override
  String get skip => 'Überspringen';

  @override
  String get stop => 'Beenden';

  @override
  String get open => 'Öffnen';
}
