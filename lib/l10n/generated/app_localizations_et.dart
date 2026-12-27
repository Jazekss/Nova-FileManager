// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'Nova File Manager';

  @override
  String get navHome => 'Avaleht';

  @override
  String get navFiles => 'Failid';

  @override
  String get navSearch => 'Otsi';

  @override
  String get permTitle => 'Vajalik on salvestusruumi juurdepääs';

  @override
  String get permBody =>
      'Nova vajab „Kõigi failide juurdepääsu\", et sirvida, kopeerida ja teisaldada faile sisemälus ja SD-kaardil.\n\nIsegi sellega blokeerib Android juurdepääsu teiste rakenduste Android/data kaustadele ja tõelised süsteemifailid nõuavad rooti.';

  @override
  String get permGrant => 'Anna juurdepääs';

  @override
  String get permContinueLimited => 'Jätka piiratud juurdepääsuga';

  @override
  String get settings => 'Seaded';

  @override
  String get appearance => 'Välimus';

  @override
  String get themeSystem => 'Süsteem';

  @override
  String get themeLight => 'Hele';

  @override
  String get themeDark => 'Tume';

  @override
  String get sizeUnits => 'Suuruse ühikud';

  @override
  String get unitAuto => 'Auto';

  @override
  String get showHidden => 'Näita peidetud faile';

  @override
  String get showHiddenSubtitle => 'Punktiga algavad failid ja kaustad';

  @override
  String get language => 'Keel';

  @override
  String get languageSystem => 'Süsteemi keel';

  @override
  String get about => 'Teave';

  @override
  String versionLabel(Object version) {
    return 'Versioon $version';
  }

  @override
  String get developerLine => 'Arendaja: JKdizains — jkdizains.lv';

  @override
  String get developerThanks => 'Arendanud üks inimene. Tänan toetuse eest!';

  @override
  String get coffeeButton => 'Kingi mulle kohv';

  @override
  String get storage => 'Salvestusruum';

  @override
  String get internalStorage => 'Sisemälu';

  @override
  String get sdCard => 'SD-kaart';

  @override
  String get save => 'Salvesta';

  @override
  String get saved => 'Salvestatud';

  @override
  String get fileTooLarge => 'Fail on liiga suur muutmiseks';

  @override
  String get change => 'Muuda';

  @override
  String get renameExtWarnTitle => 'Muuta laiendit?';

  @override
  String renameExtWarnBody(String oldExt, String newExt) {
    return 'Laiendi $oldExt muutmine $newExt-ks võib muuta faili teistes rakendustes kasutamatuks.';
  }

  @override
  String get shareWifi => 'Jaga Wi-Fi kaudu';

  @override
  String get wifiTransfer => 'Wi-Fi ülekanne';

  @override
  String get wifiCardSubtitle => 'Saada ja võta vastu faile arvutiga';

  @override
  String get wifiOpenHint => 'Ava see aadress arvutis (sama Wi-Fi võrk)';

  @override
  String get wifiSharedFiles => 'Jagatud failid';

  @override
  String wifiUploadNote(String path) {
    return 'Üleslaadimised salvestatakse kausta $path';
  }

  @override
  String wifiReceived(String name) {
    return 'Võetud vastu: $name';
  }

  @override
  String get wifiStop => 'Lõpeta jagamine';

  @override
  String get vault => 'Seif';

  @override
  String get vaultCardSubtitle => 'Krüpteeritud privaatsed failid';

  @override
  String get vaultUnlockReason => 'Ava seif';

  @override
  String get vaultSetPin => 'Sea PIN (4–8 numbrit)';

  @override
  String get vaultEnterPin => 'Sisesta seifi PIN';

  @override
  String get vaultUnlock => 'Ava';

  @override
  String get vaultUseBiometric => 'Kasuta biomeetriat';

  @override
  String get vaultPinTooShort => 'PIN peab olema vähemalt 4 numbrit';

  @override
  String get vaultWrongPin => 'Vale PIN';

  @override
  String get vaultEmpty => 'Seif on tühi';

  @override
  String get vaultEmptyHint =>
      'Teisalda failid siia: faili kontekstimenüü → Seifi';

  @override
  String get vaultExport => 'Ekspordi seifist';

  @override
  String get movedToVault => 'Teisaldatud seifi';

  @override
  String get exported => 'Eksporditud';

  @override
  String get moveToVault => 'Seifi';

  @override
  String get convertTo => 'Teisenda';

  @override
  String get converted => 'Teisendatud';

  @override
  String get convertFailed => 'Faili ei saanud teisendada';

  @override
  String get download => 'Laadi alla';

  @override
  String get downloaded => 'Alla laaditud';

  @override
  String get upload => 'Laadi üles';

  @override
  String get uploaded => 'Üles laaditud';

  @override
  String get signOut => 'Logi välja';

  @override
  String get driveIntro =>
      'Logi sisse, et sirvida ja hallata oma Google Drive\'i faile.';

  @override
  String get driveScopeNote =>
      'Nova kasutab väikseimat Drive\'i luba: näeb ainult rakenduse loodud või selle kaudu avatud faile.';

  @override
  String get driveSignIn => 'Logi sisse Google\'iga';

  @override
  String get driveSignInFailed => 'Sisselogimine katkestati või ebaõnnestus';

  @override
  String get driveTrashQ => 'Teisalda Drive\'i prügikasti?';

  @override
  String get comingSoon => 'Varsti';

  @override
  String get sharedToPc => 'Jagatud PC-sse';

  @override
  String get sharedFromPc => 'Jagatud PC-st';

  @override
  String get pairWithPc => 'Seo arvutiga';

  @override
  String get pcPairHint =>
      'Ava arvutis Nova File Manager Desktop ja näita ühenduse menüüst sidumise QR-i.';

  @override
  String get invalidPairLink => 'Vigane sidumislink';

  @override
  String get uploadHere => 'Laadi siia';

  @override
  String get sharePhoneFolder => 'Jaga telefoni kausta';

  @override
  String get pairFailed => 'Sidumine ebaõnnestus';

  @override
  String get pair => 'Seo';

  @override
  String get disconnect => 'Katkesta';

  @override
  String get scanQr => 'Skanni QR';

  @override
  String get pcShare => 'PC jagamine';

  @override
  String get enterManually => 'Sisesta käsitsi';

  @override
  String get enterPairLink => 'Sisesta sidumislink';

  @override
  String get refresh => 'Värskenda';

  @override
  String get pressAgainToExit => 'Väljudes vajuta uuesti tagasi';

  @override
  String get shareThumbs => 'Pisipildid PC jagamises';

  @override
  String get shareThumbsNote =>
      'Näitab pildi/video/APK eelvaateid — nimekiri laeb aeglasemalt.';

  @override
  String get noStorage => 'Salvestusruume ei leitud';

  @override
  String get notAvailable => 'Pole saadaval';

  @override
  String get noData => 'Andmed puuduvad';

  @override
  String freeOf(Object free, Object total) {
    return '$free vaba $total-st';
  }

  @override
  String get installedApps => 'Installitud rakendused';

  @override
  String get recycleBin => 'Prügikast';

  @override
  String binItems(Object count, Object size) {
    return '$count üksust · $size';
  }

  @override
  String get quickAccess => 'Kiirpääs';

  @override
  String get androidLimits => 'Androidi piirangud';

  @override
  String get limitData =>
      'Teiste rakenduste Android/data ja Android/obb kaustad on Android 11+ poolt blokeeritud isegi täieliku failijuurdepääsuga.';

  @override
  String get limitSystem =>
      'Tõelised süsteemifailid (/system, /data) nõuavad rooti — see rakendus rooti ei kasuta.';

  @override
  String get limitSd =>
      'Mõnes seadmes võib SD-kaardile kirjutamine nõuda juurdepääsu süsteemi dialoogi kaudu.';

  @override
  String get fileManager => 'Failihaldur';

  @override
  String get newFolder => 'Uus kaust';

  @override
  String get folderName => 'Kausta nimi';

  @override
  String get select => 'Vali';

  @override
  String get selectAll => 'Vali kõik';

  @override
  String get openWith => 'Ava rakendusega';

  @override
  String get rename => 'Nimeta ümber';

  @override
  String get copyTo => 'Kopeeri...';

  @override
  String get moveTo => 'Teisalda...';

  @override
  String get createZip => 'Loo ZIP';

  @override
  String get properties => 'Atribuudid';

  @override
  String get delete => 'Kustuta';

  @override
  String get view => 'Vaade';

  @override
  String get viewDetailed => 'Detailne loend';

  @override
  String get viewSmall => 'Väikesed ikoonid';

  @override
  String get viewLarge => 'Suured ikoonid';

  @override
  String get sort => 'Sorteeri';

  @override
  String get sortName => 'Nimi';

  @override
  String get sortSize => 'Suurus';

  @override
  String get sortDate => 'Kuupäev';

  @override
  String selectedCount(Object count) {
    return 'Valitud: $count';
  }

  @override
  String deleteTitle(Object count) {
    return 'Kustutada $count üksus(t)?';
  }

  @override
  String get deleteBody =>
      'Teisalda prügikasti, et saaksid need hiljem taastada, või kustuta jäädavalt.';

  @override
  String get cancel => 'Tühista';

  @override
  String get ok => 'OK';

  @override
  String get close => 'Sulge';

  @override
  String get deletePermanently => 'Kustuta jäädavalt';

  @override
  String get toRecycleBin => 'Prügikasti';

  @override
  String get movedToBin => 'Teisaldatud prügikasti';

  @override
  String get deleted => 'Kustutatud';

  @override
  String get moved => 'Teisaldatud';

  @override
  String get copied => 'Kopeeritud';

  @override
  String get renamed => 'Ümber nimetatud';

  @override
  String get folderCreated => 'Kaust loodud';

  @override
  String get zipCreated => 'ZIP loodud';

  @override
  String get noAppToOpen => 'Faili avamiseks pole sobivat rakendust';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String get emptyFolder => 'See kaust on tühi';

  @override
  String get sameFolderError => 'Sihtkoht on praegune kaust';

  @override
  String get permissionDeniedError =>
      'Juurdepääs keelatud. Mõned kohad (nt Android/data või süsteemikaustad) on Androidi poolt piiratud ja nõuavad erijuurdepääsu.';

  @override
  String get typeFolder => 'Kaust';

  @override
  String typeFile(Object ext) {
    return 'Fail (.$ext)';
  }

  @override
  String get propType => 'Tüüp';

  @override
  String get propPath => 'Tee';

  @override
  String get propSize => 'Suurus';

  @override
  String get propModified => 'Muudetud';

  @override
  String get propCreated => 'Loodud';

  @override
  String get chooseDestination => 'Vali sihtkoht';

  @override
  String get up => 'Üles';

  @override
  String get noSubfolders => 'Alamkaustu pole';

  @override
  String get selectHere => 'Vali siin';

  @override
  String get cannotOpenFolder => 'Kausta ei saa avada';

  @override
  String get fileNamePattern => 'Failinimi või muster';

  @override
  String get searchHint => 'nt *.pdf või aruanne';

  @override
  String get wholeStorage => 'Kogu salvestusruum';

  @override
  String get searchWholeStorage => 'Otsi kogu salvestusruumist';

  @override
  String get fromDate => 'Alates kuupäevast';

  @override
  String get toDate => 'Kuni kuupäevani';

  @override
  String get clearDates => 'Tühjenda kuupäevad';

  @override
  String get search => 'Otsi';

  @override
  String scannedCount(Object count) {
    return 'Skannitud $count üksust…';
  }

  @override
  String get noResults => 'Tulemusi veel pole';

  @override
  String get emptyBinQ => 'Tühjendada prügikast?';

  @override
  String get emptyBinBody =>
      'Kõik üksused kustutatakse jäädavalt. Seda ei saa tagasi võtta.';

  @override
  String get emptyBin => 'Tühjenda';

  @override
  String get binEmptied => 'Prügikast tühjendatud';

  @override
  String get binEmpty => 'Prügikast on tühi';

  @override
  String get restore => 'Taasta';

  @override
  String get restored => 'Taastatud';

  @override
  String get deleteForeverQ => 'Kustutada jäädavalt?';

  @override
  String get extractAll => 'Paki kõik lahti';

  @override
  String get archiveEmpty => 'Arhiiv on tühi';

  @override
  String archiveReadError(Object error) {
    return 'Arhiivi ei saanud lugeda: $error';
  }

  @override
  String extractedTo(Object path) {
    return 'Lahti pakitud kausta $path';
  }

  @override
  String extractFailed(Object error) {
    return 'Lahtipakkimine ebaõnnestus: $error';
  }

  @override
  String cannotPlay(Object error) {
    return 'Esitamine ebaõnnestus: $error';
  }

  @override
  String get pcReconnecting =>
      'Arvuti pole kättesaadav — ühendan automaatselt uuesti…';

  @override
  String get pcRejected =>
      'Arvuti ei tunne seda telefoni enam ära. Skanni QR-kood uuesti.';

  @override
  String get pcUnreachableHint =>
      'Arvutiga ei saa ühendust. Veendu, et Nova Transfer on avatud, mõlemad seadmed on samas Wi-Fis ja Windowsi tulemüür lubab Nova Transferi.';

  @override
  String get otherDevices => 'Muud seadmed';

  @override
  String get otherDevicesHint =>
      'Ühenda oma teised arvutid ja telefonid, et faile kiiresti liigutada. Nova peab olema avatud mõlemas seadmes; seotud seadmed ühenduvad ise uuesti.';

  @override
  String get thisDevice => 'See seade';

  @override
  String get deviceName => 'Seadme nimi';

  @override
  String get devices => 'Seadmed';

  @override
  String get addDevice => 'Lisa seade';

  @override
  String get pairCode => 'Kood';

  @override
  String get deviceAddress => 'Aadress';

  @override
  String get pairCodeWrong =>
      'Vale või aegunud kood — kontrolli ja proovi uuesti.';

  @override
  String get deviceUnreachable =>
      'Seadmega ei saa ühendust. Kas Nova on seal avatud ja samas Wi-Fis?';

  @override
  String get noDevices => 'Seadmeid veel pole';

  @override
  String get online => 'Võrgus';

  @override
  String get offline => 'Pole võrgus — ava seal Nova';

  @override
  String get deviceRejected => 'See seade eemaldas sidumise';

  @override
  String get removeDevice => 'Eemalda seade';

  @override
  String get removeDeviceNote =>
      'Mõlemad seadmed unustavad teineteise. Uuesti sidumiseks on vaja uut koodi.';

  @override
  String get shareWith => 'Jaga';

  @override
  String get shareAll => 'Kõigi seotud seadmetega';

  @override
  String get deviceOffline =>
      'Seade ei vasta — ava seal Nova samas Wi-Fi võrgus.';

  @override
  String pairedWith(String name) {
    return 'Seotud: $name';
  }

  @override
  String receivedFrom(String name, String file) {
    return 'Saadud seadmest $name: $file';
  }

  @override
  String get otherDevicesCard => 'Lisaarvutid ja -telefonid';

  @override
  String get scanOtherQr => 'Skanni teise seadme QR';

  @override
  String get showMyQr => 'Näita selle telefoni QR-i';

  @override
  String get enterAddressCode => 'Sisesta aadress ja kood';

  @override
  String get pcAddress => 'Arvuti aadress';

  @override
  String get myQrHint =>
      'Ava teises seadmes Nova → Muud seadmed → Lisa seade, seejärel skanni see QR või sisesta aadress ja kood. Kood kehtib ühe korra.';

  @override
  String get sharedWithDevices => 'Sellest telefonist jagatud';

  @override
  String get shareScopeAll => 'Kõik seadmed';

  @override
  String get addShare => 'Jaga kausta või faili';

  @override
  String get appsCardSubtitle => 'Suurused, viimane kasutus, eemaldamine';

  @override
  String get files => 'Failid';

  @override
  String get filesCardSubtitle =>
      'Fotod, videod, dokumendid jm kategooriate kaupa';

  @override
  String get uninstall => 'Eemalda';

  @override
  String uninstallQ(int count) {
    return 'Eemaldada $count rakendust?';
  }

  @override
  String get uninstallNote =>
      'Android küsib iga rakenduse kohta kinnitust. Eemaldamisel kustutatakse ka rakenduse vahemälu ja privaatsed andmed; mahajäänud kaustad pakume hiljem kustutada.';

  @override
  String uninstalledCount(int count) {
    return 'Eemaldatud rakendusi: $count';
  }

  @override
  String get total => 'Kokku';

  @override
  String get appInfo => 'Rakenduse teave';

  @override
  String get appInfoNote =>
      'Androidi seadetes saab tühjendada selle rakenduse vahemälu või andmed';

  @override
  String get cleaner => 'Puhastus';

  @override
  String get sortBySize => 'Suurus';

  @override
  String get sortByLastUsed => 'Viimane kasutus (vanimad enne)';

  @override
  String get sortByName => 'Nimi';

  @override
  String get sortByDate => 'Kuupäev';

  @override
  String appsSummary(int count, String size) {
    return '$count rakendust · $size';
  }

  @override
  String get cacheTotal => 'Vahemälu';

  @override
  String get usageAccessTitle => 'Luba „Kasutusjuurdepääs“';

  @override
  String get usageAccessNote =>
      'Vajalik rakenduste täissuuruse, vahemälu ja viimase kasutuse kuvamiseks.';

  @override
  String get allow => 'Luba';

  @override
  String get neverUsed => 'Hiljuti pole kasutatud';

  @override
  String get lastUsedUnknown => 'Viimane kasutus: luba kasutusjuurdepääs';

  @override
  String get lastUsed => 'Viimati kasutatud';

  @override
  String get leftoversTitle => 'Mahajäänud kaustad';

  @override
  String get leftoversNote =>
      'Need kaustad kuulusid eemaldatud rakendustele. Eemalda linnuke sellelt, mida soovid alles jätta.';

  @override
  String get keep => 'Jäta alles';

  @override
  String deletedCount(int count) {
    return 'Kustutatud: $count';
  }

  @override
  String get rescan => 'Skanni uuesti';

  @override
  String get clearAllCaches => 'Tühjenda kõigi rakenduste vahemälu';

  @override
  String get clearAllCachesQ => 'Tühjendada kõigi rakenduste vahemälu?';

  @override
  String get clearAllCachesNote =>
      'Android küsib kinnitust. Rakendused säilitavad andmed ja sisselogimised — kustutatakse vaid ajutised failid.';

  @override
  String get clearAllCachesUnavailable =>
      'Vajab Android 11+ ja juurdepääsu kõigile failidele. Vanemas Androidis ava rakenduse teave.';

  @override
  String get clear => 'Tühjenda';

  @override
  String deleteJunkQ(int count) {
    return 'Kustutada $count üksust?';
  }

  @override
  String get deleteJunkNote => 'See on lõplik — üksused ei lähe prügikasti.';

  @override
  String get junkThumbs => 'Pisipiltide vahemälu';

  @override
  String get junkTemp => 'Ajutised failid';

  @override
  String get junkCacheDirs => 'Vahemälu kaustad';

  @override
  String get junkTempDirs => '„Temp“ kaustad (kontrolli enne)';

  @override
  String get junkLogs => 'Logifailid';

  @override
  String get junkEmpty => 'Tühjad kaustad';

  @override
  String get junkLeftovers => 'Eemaldatud rakendustest jäänud';

  @override
  String get junkNova => 'Nova ajutised failid';

  @override
  String get deleteSelected => 'Kustuta valitud';

  @override
  String get scanning => 'Skannin…';

  @override
  String get appCaches => 'Rakenduste vahemälu';

  @override
  String get appCachesNote =>
      'Märgi puhastatavad rakendused või puhasta kõik korraga.';

  @override
  String get junkFiles => 'Ebavajalikud failid';

  @override
  String get selectNone => 'Tühista valik';

  @override
  String get noJunk => 'Pole midagi puhastada — tore!';

  @override
  String get catImages => 'Pildid';

  @override
  String get catVideos => 'Videod';

  @override
  String get catAudio => 'Heli';

  @override
  String get catDocuments => 'Dokumendid';

  @override
  String get catArchives => 'Arhiivid';

  @override
  String get catApks => 'Installifailid (APK)';

  @override
  String get catLarge => 'Suured failid (100 MB+)';

  @override
  String get catOther => 'Muud failid';

  @override
  String moveToBinQ(int count) {
    return 'Teisaldada $count faili prügikasti?';
  }

  @override
  String get moveToBinNote => 'Neid saab prügikastist taastada.';

  @override
  String movedToBinN(int count) {
    return '$count teisaldatud prügikasti';
  }

  @override
  String moveFilesQ(int count) {
    return 'Teisaldada $count faili siia?';
  }

  @override
  String get move => 'Teisalda';

  @override
  String movedCount(int count) {
    return 'Teisaldatud faile: $count';
  }

  @override
  String get pcAddressHelp =>
      'Kasuta aadressi ja koodi Nova Transfer → Ühendus (mitte „Muud seadmed“).';

  @override
  String get pcAddressBad =>
      'Sisesta aadress, nt 192.168.1.10 või 192.168.1.10:48320';

  @override
  String get pcOtherDevicesCode =>
      'See aadress/kood on jaotisest „Muud seadmed“. Oma arvuti jaoks kasuta Nova Transfer → Ühendus.';

  @override
  String get receiveFolder => 'Vastuvõetud failide kaust';

  @override
  String get receiveFolderDefault => 'Download/Nova (vaikimisi)';

  @override
  String get share => 'Jaga';

  @override
  String get shareApps => 'Saada rakendusega';

  @override
  String get shareAppsNote => 'WhatsApp, e-post, Quick Share jt';

  @override
  String get shareBluetoothNote => 'Lähedalasuvasse seadmesse';

  @override
  String get shareSave => 'Salvesta koopia';

  @override
  String get shareSaveNote => 'Telefoni, SD-kaardile või Google Drive’i';

  @override
  String get shareToPc => 'Saada minu arvutisse';

  @override
  String get shareToPcNote => 'Ühendatud';

  @override
  String get shareToPcOffline => 'Praegu pole ühendatud — ava Nova Transfer';

  @override
  String get shareToPcFailed =>
      'Saatmine ebaõnnestus. Kontrolli, et Nova Transfer on avatud ja samas Wi-Fis.';

  @override
  String get shareUpdatePc =>
      'Failide nii vastuvõtmiseks uuenda arvutis Nova Transfer.';

  @override
  String get shareSending => 'Saadan arvutisse…';

  @override
  String get shareZipping => 'Valmistan kausta ette (ZIP)…';

  @override
  String get shareNoBluetooth =>
      'See telefon ei saa neid faile Bluetoothi kaudu saata.';

  @override
  String shareSaved(int count) {
    return 'Salvestatud: $count';
  }

  @override
  String shareSentToPc(int count) {
    return 'Arvutisse saadetud: $count';
  }

  @override
  String shareFailed(String error) {
    return 'Jagamine ebaõnnestus: $error';
  }

  @override
  String get preview => 'Eelvaade';

  @override
  String get analyzer => 'Mäluruumi analüüs';

  @override
  String usedOf(String used, String total) {
    return 'Kasutusel $used / $total';
  }

  @override
  String get partApps => 'Rakendused';

  @override
  String get partAppData => 'Rakenduste andmed';

  @override
  String get partCache => 'Rakenduste vahemälu';

  @override
  String get partSystem => 'Süsteem ja muu';

  @override
  String get partRestWithApps => 'Rakendused, süsteem ja muu';

  @override
  String get largestFolders => 'Suurimad kaustad';

  @override
  String cleanCache(String size) {
    return 'Puhasta vahemälu ($size)';
  }

  @override
  String get chooseApps => 'Vali rakendused';

  @override
  String clearPickedCaches(int count, String size) {
    return 'Puhasta vahemälu: $count rakendust ($size)';
  }

  @override
  String get clearOneHowTo =>
      'Android avab selle rakenduse lehe: puuduta Salvestusruum → Tühjenda vahemälu ja mine tagasi. Nova jätkab järgmisega.\n\nÄra puuduta „Kustuta andmed“ — see kustutab rakenduse andmed.';

  @override
  String cacheFreed(String size) {
    return 'Vabastatud $size';
  }

  @override
  String get deleteJunkFiles => 'Kustuta ebavajalikud failid';

  @override
  String get skip => 'Jäta vahele';

  @override
  String get stop => 'Lõpeta';

  @override
  String get open => 'Ava';
}
