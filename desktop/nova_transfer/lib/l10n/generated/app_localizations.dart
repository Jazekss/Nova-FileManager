import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_et.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sv.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('et'),
    Locale('lt'),
    Locale('lv'),
    Locale('nb'),
    Locale('pl'),
    Locale('ru'),
    Locale('sv'),
  ];

  /// No description provided for @pcFolders.
  ///
  /// In en, this message translates to:
  /// **'Shared PC folders'**
  String get pcFolders;

  /// No description provided for @phoneFiles.
  ///
  /// In en, this message translates to:
  /// **'Shared from phone'**
  String get phoneFiles;

  /// No description provided for @addFolder.
  ///
  /// In en, this message translates to:
  /// **'Add folder'**
  String get addFolder;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @connection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get connection;

  /// No description provided for @showQr.
  ///
  /// In en, this message translates to:
  /// **'Show pairing QR'**
  String get showQr;

  /// No description provided for @qrHint.
  ///
  /// In en, this message translates to:
  /// **'Scan this with the Nova app on your phone'**
  String get qrHint;

  /// No description provided for @phoneConnected.
  ///
  /// In en, this message translates to:
  /// **'Phone connected'**
  String get phoneConnected;

  /// No description provided for @noPhone.
  ///
  /// In en, this message translates to:
  /// **'No phone connected'**
  String get noPhone;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeAuto.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeAuto;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @buyCoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy me a coffee'**
  String get buyCoffee;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @uploadHere.
  ///
  /// In en, this message translates to:
  /// **'Upload to this folder'**
  String get uploadHere;

  /// No description provided for @emptyList.
  ///
  /// In en, this message translates to:
  /// **'Nothing shared yet'**
  String get emptyList;

  /// No description provided for @folderEmpty.
  ///
  /// In en, this message translates to:
  /// **'Folder is empty'**
  String get folderEmpty;

  /// No description provided for @up.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get up;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @manualCode.
  ///
  /// In en, this message translates to:
  /// **'Or enter manually on the phone:'**
  String get manualCode;

  /// No description provided for @pairUrl.
  ///
  /// In en, this message translates to:
  /// **'Pairing link'**
  String get pairUrl;

  /// No description provided for @phoneUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the phone — check it is sharing and on the same Wi-Fi.'**
  String get phoneUnreachable;

  /// No description provided for @shareApk.
  ///
  /// In en, this message translates to:
  /// **'Share APK via QR'**
  String get shareApk;

  /// No description provided for @chooseApk.
  ///
  /// In en, this message translates to:
  /// **'Choose .apk file'**
  String get chooseApk;

  /// No description provided for @apkQrHint.
  ///
  /// In en, this message translates to:
  /// **'Pick an APK first, then scan the QR with your phone camera — the file downloads to Download/.'**
  String get apkQrHint;

  /// No description provided for @apkScanNow.
  ///
  /// In en, this message translates to:
  /// **'Scan with the phone camera to download this APK.'**
  String get apkScanNow;

  /// No description provided for @shareThumbs.
  ///
  /// In en, this message translates to:
  /// **'Show thumbnails'**
  String get shareThumbs;

  /// No description provided for @shareThumbsNote.
  ///
  /// In en, this message translates to:
  /// **'Image/video/APK previews — slower list loading.'**
  String get shareThumbsNote;

  /// No description provided for @view.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get view;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @managePhone.
  ///
  /// In en, this message translates to:
  /// **'Manage files on phone'**
  String get managePhone;

  /// No description provided for @managePhoneNote.
  ///
  /// In en, this message translates to:
  /// **'Select and delete files in the phone\'s shared folders'**
  String get managePhoneNote;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sortName;

  /// No description provided for @sortSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get sortSize;

  /// No description provided for @sortDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get sortDate;

  /// No description provided for @sortAsc.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get sortAsc;

  /// No description provided for @sortDesc.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get sortDesc;

  /// No description provided for @statusReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get statusReconnecting;

  /// No description provided for @statusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for phone'**
  String get statusWaiting;

  /// No description provided for @connectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect your phone'**
  String get connectTitle;

  /// No description provided for @connectStep1.
  ///
  /// In en, this message translates to:
  /// **'On the phone open Nova → PC share'**
  String get connectStep1;

  /// No description provided for @connectStep2.
  ///
  /// In en, this message translates to:
  /// **'Tap “Scan QR” and point the camera at this code'**
  String get connectStep2;

  /// No description provided for @connectAuto.
  ///
  /// In en, this message translates to:
  /// **'Already paired? Just open Nova on the phone — it reconnects by itself.'**
  String get connectAuto;

  /// No description provided for @noNetwork.
  ///
  /// In en, this message translates to:
  /// **'No network connection found on this PC.'**
  String get noNetwork;

  /// No description provided for @firewallOk.
  ///
  /// In en, this message translates to:
  /// **'Windows Firewall allows Nova Transfer'**
  String get firewallOk;

  /// No description provided for @firewallBlocked.
  ///
  /// In en, this message translates to:
  /// **'Windows Firewall is blocking the phone from connecting.'**
  String get firewallBlocked;

  /// No description provided for @firewallUnknown.
  ///
  /// In en, this message translates to:
  /// **'If the phone can\'t connect, allow Nova Transfer in Windows Firewall.'**
  String get firewallUnknown;

  /// No description provided for @firewallFix.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get firewallFix;

  /// No description provided for @sameWifiHint.
  ///
  /// In en, this message translates to:
  /// **'Phone and PC must be on the same network. Guest Wi-Fi often stops devices from seeing each other.'**
  String get sameWifiHint;

  /// No description provided for @phoneShareHint.
  ///
  /// In en, this message translates to:
  /// **'Nothing shared yet. On the phone: PC share → ⋮ → Share a phone folder.'**
  String get phoneShareHint;

  /// No description provided for @phoneReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Phone isn\'t answering — reconnecting automatically…'**
  String get phoneReconnecting;

  /// No description provided for @phoneReconnectHint.
  ///
  /// In en, this message translates to:
  /// **'Open Nova on the phone and keep it on the same Wi-Fi — it will reconnect within a few seconds.'**
  String get phoneReconnectHint;

  /// No description provided for @disconnectNote.
  ///
  /// In en, this message translates to:
  /// **'The phone will forget this PC and must scan the QR code again.'**
  String get disconnectNote;

  /// No description provided for @otherDevices.
  ///
  /// In en, this message translates to:
  /// **'Other devices'**
  String get otherDevices;

  /// No description provided for @otherDevicesHint.
  ///
  /// In en, this message translates to:
  /// **'Link your other computers and phones to move files fast. Nova must be open on both devices; paired devices reconnect by themselves.'**
  String get otherDevicesHint;

  /// No description provided for @thisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get thisDevice;

  /// No description provided for @deviceName.
  ///
  /// In en, this message translates to:
  /// **'Device name'**
  String get deviceName;

  /// No description provided for @devices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get devices;

  /// No description provided for @addDevice.
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get addDevice;

  /// No description provided for @pairCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get pairCode;

  /// No description provided for @deviceAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get deviceAddress;

  /// No description provided for @pairCodeWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong or expired code — check it and try again.'**
  String get pairCodeWrong;

  /// No description provided for @deviceUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the device. Is Nova open there and on the same Wi-Fi?'**
  String get deviceUnreachable;

  /// No description provided for @noDevices.
  ///
  /// In en, this message translates to:
  /// **'No devices yet'**
  String get noDevices;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline — open Nova on it'**
  String get offline;

  /// No description provided for @deviceRejected.
  ///
  /// In en, this message translates to:
  /// **'This device removed the pairing'**
  String get deviceRejected;

  /// No description provided for @removeDevice.
  ///
  /// In en, this message translates to:
  /// **'Remove device'**
  String get removeDevice;

  /// No description provided for @removeDeviceNote.
  ///
  /// In en, this message translates to:
  /// **'Both devices forget each other. To link them again you need a new code.'**
  String get removeDeviceNote;

  /// No description provided for @shareWith.
  ///
  /// In en, this message translates to:
  /// **'Share with'**
  String get shareWith;

  /// No description provided for @shareAll.
  ///
  /// In en, this message translates to:
  /// **'All paired devices'**
  String get shareAll;

  /// No description provided for @deviceOffline.
  ///
  /// In en, this message translates to:
  /// **'The device isn\'t answering — open Nova on it and keep it on the same Wi-Fi.'**
  String get deviceOffline;

  /// No description provided for @pairedWith.
  ///
  /// In en, this message translates to:
  /// **'Linked with {name}'**
  String pairedWith(String name);

  /// No description provided for @receivedFrom.
  ///
  /// In en, this message translates to:
  /// **'Received from {name}: {file}'**
  String receivedFrom(String name, String file);

  /// No description provided for @myPhone.
  ///
  /// In en, this message translates to:
  /// **'My phone'**
  String get myPhone;

  /// No description provided for @addByAddress.
  ///
  /// In en, this message translates to:
  /// **'Add by address'**
  String get addByAddress;

  /// No description provided for @pairOtherHint.
  ///
  /// In en, this message translates to:
  /// **'Phone: Nova → Other devices → Add device → scan this QR. Other PC: Other devices → Add by address, then type the address and code.'**
  String get pairOtherHint;

  /// No description provided for @shareOnlyPhone.
  ///
  /// In en, this message translates to:
  /// **'Only my phone'**
  String get shareOnlyPhone;

  /// No description provided for @shareSelected.
  ///
  /// In en, this message translates to:
  /// **'Only the devices picked below'**
  String get shareSelected;

  /// No description provided for @shareNote.
  ///
  /// In en, this message translates to:
  /// **'Your phone always sees every shared folder.'**
  String get shareNote;

  /// No description provided for @scopePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get scopePhone;

  /// No description provided for @scopeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get scopeAll;

  /// No description provided for @scopeSome.
  ///
  /// In en, this message translates to:
  /// **'+{count} devices'**
  String scopeSome(int count);

  /// No description provided for @chooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose folder'**
  String get chooseFolder;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @manualPair.
  ///
  /// In en, this message translates to:
  /// **'No camera? Type on the phone'**
  String get manualPair;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copied;

  /// No description provided for @codeOnce.
  ///
  /// In en, this message translates to:
  /// **'The code works once and changes after use.'**
  String get codeOnce;

  /// No description provided for @pickTab.
  ///
  /// In en, this message translates to:
  /// **'Double-click a tab to rename the device'**
  String get pickTab;

  /// No description provided for @downloadFolder.
  ///
  /// In en, this message translates to:
  /// **'Received files folder'**
  String get downloadFolder;

  /// No description provided for @askEveryTime.
  ///
  /// In en, this message translates to:
  /// **'Ask every time'**
  String get askEveryTime;

  /// No description provided for @installOnPhone.
  ///
  /// In en, this message translates to:
  /// **'Install APK on phone'**
  String get installOnPhone;

  /// No description provided for @installPhoneOffline.
  ///
  /// In en, this message translates to:
  /// **'Your phone is not connected — open Nova on the phone first.'**
  String get installPhoneOffline;

  /// No description provided for @installSent.
  ///
  /// In en, this message translates to:
  /// **'{name} sent — confirm the install on the phone.'**
  String installSent(String name);

  /// No description provided for @installFetched.
  ///
  /// In en, this message translates to:
  /// **'Phone received {name}'**
  String installFetched(String name);

  /// No description provided for @receivedFile.
  ///
  /// In en, this message translates to:
  /// **'Received from phone: {path}'**
  String receivedFile(String path);

  /// No description provided for @showInFolder.
  ///
  /// In en, this message translates to:
  /// **'Show in folder'**
  String get showInFolder;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'et',
    'lt',
    'lv',
    'nb',
    'pl',
    'ru',
    'sv',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'et':
      return AppLocalizationsEt();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'nb':
      return AppLocalizationsNb();
    case 'pl':
      return AppLocalizationsPl();
    case 'ru':
      return AppLocalizationsRu();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
