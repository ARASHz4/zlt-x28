import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fa.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
    Locale('en'),
    Locale('fa'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'ZLT X28 Manager'**
  String get appTitle;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginTitle;

  /// No description provided for @hostLabel.
  ///
  /// In en, this message translates to:
  /// **'Router IP / Host'**
  String get hostLabel;

  /// No description provided for @hostHint.
  ///
  /// In en, this message translates to:
  /// **'192.168.70.1'**
  String get hostHint;

  /// No description provided for @usernameLabel.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Modem Dashboard'**
  String get dashboardTitle;

  /// No description provided for @sessionUser.
  ///
  /// In en, this message translates to:
  /// **'Session / User'**
  String get sessionUser;

  /// No description provided for @modemStatus.
  ///
  /// In en, this message translates to:
  /// **'Modem Status'**
  String get modemStatus;

  /// No description provided for @deviceInfo.
  ///
  /// In en, this message translates to:
  /// **'Device Info'**
  String get deviceInfo;

  /// No description provided for @wanLte.
  ///
  /// In en, this message translates to:
  /// **'WAN / LTE'**
  String get wanLte;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @customApiCommand.
  ///
  /// In en, this message translates to:
  /// **'Custom API Command (all settings/actions)'**
  String get customApiCommand;

  /// No description provided for @sendCommand.
  ///
  /// In en, this message translates to:
  /// **'Send Command'**
  String get sendCommand;

  /// No description provided for @rawSections.
  ///
  /// In en, this message translates to:
  /// **'Raw Sections (debug)'**
  String get rawSections;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get errorTitle;

  /// No description provided for @loginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Login successful'**
  String get loginSuccess;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @getDataSwitch.
  ///
  /// In en, this message translates to:
  /// **'Get Data Switch'**
  String get getDataSwitch;

  /// No description provided for @getRoaming.
  ///
  /// In en, this message translates to:
  /// **'Get Roaming'**
  String get getRoaming;

  /// No description provided for @getApn.
  ///
  /// In en, this message translates to:
  /// **'Get APN'**
  String get getApn;

  /// No description provided for @getWifi.
  ///
  /// In en, this message translates to:
  /// **'Get WiFi'**
  String get getWifi;

  /// No description provided for @getSms.
  ///
  /// In en, this message translates to:
  /// **'Get SMS'**
  String get getSms;

  /// No description provided for @reboot.
  ///
  /// In en, this message translates to:
  /// **'Reboot'**
  String get reboot;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredField;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @savedSessionHint.
  ///
  /// In en, this message translates to:
  /// **'After login, session/user info is saved in Hive. App settings are saved in SharedPreferences.'**
  String get savedSessionHint;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @network.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get network;

  /// No description provided for @wifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get wifi;

  /// No description provided for @mobileData.
  ///
  /// In en, this message translates to:
  /// **'Mobile Data'**
  String get mobileData;

  /// No description provided for @sms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get sms;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @advanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advanced;

  /// No description provided for @signal.
  ///
  /// In en, this message translates to:
  /// **'Signal'**
  String get signal;

  /// No description provided for @battery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get battery;

  /// No description provided for @connection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get connection;

  /// No description provided for @connected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connected;

  /// No description provided for @disconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get disconnected;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @operator.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get operator;

  /// No description provided for @networkType.
  ///
  /// In en, this message translates to:
  /// **'Network Type'**
  String get networkType;

  /// No description provided for @roaming.
  ///
  /// In en, this message translates to:
  /// **'Roaming'**
  String get roaming;

  /// No description provided for @dataSwitch.
  ///
  /// In en, this message translates to:
  /// **'Data Switch'**
  String get dataSwitch;

  /// No description provided for @wanInfo.
  ///
  /// In en, this message translates to:
  /// **'WAN Info'**
  String get wanInfo;

  /// No description provided for @lanInfo.
  ///
  /// In en, this message translates to:
  /// **'LAN Info'**
  String get lanInfo;

  /// No description provided for @lteStatus.
  ///
  /// In en, this message translates to:
  /// **'LTE Status'**
  String get lteStatus;

  /// No description provided for @wifi24g.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi 2.4G'**
  String get wifi24g;

  /// No description provided for @wifi5g.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi 5G'**
  String get wifi5g;

  /// No description provided for @wirelessConfig.
  ///
  /// In en, this message translates to:
  /// **'Wireless Config'**
  String get wirelessConfig;

  /// No description provided for @apnConfig.
  ///
  /// In en, this message translates to:
  /// **'APN Config'**
  String get apnConfig;

  /// No description provided for @smsInboxInfo.
  ///
  /// In en, this message translates to:
  /// **'SMS Info'**
  String get smsInboxInfo;

  /// No description provided for @sendSmsTitle.
  ///
  /// In en, this message translates to:
  /// **'Send SMS'**
  String get sendSmsTitle;

  /// No description provided for @ussdTitle.
  ///
  /// In en, this message translates to:
  /// **'USSD'**
  String get ussdTitle;

  /// No description provided for @rebootDevice.
  ///
  /// In en, this message translates to:
  /// **'Reboot Device'**
  String get rebootDevice;

  /// No description provided for @logoutDevice.
  ///
  /// In en, this message translates to:
  /// **'Logout from Router'**
  String get logoutDevice;

  /// No description provided for @customCommand.
  ///
  /// In en, this message translates to:
  /// **'Custom Command'**
  String get customCommand;

  /// No description provided for @run.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get run;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noValue.
  ///
  /// In en, this message translates to:
  /// **'-'**
  String get noValue;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get on;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @ussdCode.
  ///
  /// In en, this message translates to:
  /// **'USSD Code'**
  String get ussdCode;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @commandId.
  ///
  /// In en, this message translates to:
  /// **'Command ID (cmd)'**
  String get commandId;

  /// No description provided for @method.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get method;

  /// No description provided for @extraJson.
  ///
  /// In en, this message translates to:
  /// **'Extra JSON'**
  String get extraJson;

  /// No description provided for @response.
  ///
  /// In en, this message translates to:
  /// **'Response'**
  String get response;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @device.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get device;

  /// No description provided for @systemInfo.
  ///
  /// In en, this message translates to:
  /// **'System Info'**
  String get systemInfo;

  /// No description provided for @deviceVersion.
  ///
  /// In en, this message translates to:
  /// **'Device Version'**
  String get deviceVersion;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get dangerZone;

  /// No description provided for @rebootConfirm.
  ///
  /// In en, this message translates to:
  /// **'Send reboot command to the router?'**
  String get rebootConfirm;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Logout from router session?'**
  String get logoutConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @sessionSaved.
  ///
  /// In en, this message translates to:
  /// **'Session saved locally'**
  String get sessionSaved;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage your ZLT X28 router'**
  String get homeSubtitle;

  /// No description provided for @quickOverview.
  ///
  /// In en, this message translates to:
  /// **'Quick overview'**
  String get quickOverview;

  /// No description provided for @refreshData.
  ///
  /// In en, this message translates to:
  /// **'Refresh data'**
  String get refreshData;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get lastUpdated;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @rawJson.
  ///
  /// In en, this message translates to:
  /// **'Raw JSON'**
  String get rawJson;

  /// No description provided for @copyDone.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get copyDone;

  /// No description provided for @networkControl.
  ///
  /// In en, this message translates to:
  /// **'Network Control'**
  String get networkControl;

  /// No description provided for @wifiSettings.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Settings'**
  String get wifiSettings;

  /// No description provided for @mobileSettings.
  ///
  /// In en, this message translates to:
  /// **'Mobile Settings'**
  String get mobileSettings;

  /// No description provided for @smsTools.
  ///
  /// In en, this message translates to:
  /// **'SMS Tools'**
  String get smsTools;

  /// No description provided for @systemTools.
  ///
  /// In en, this message translates to:
  /// **'System Tools'**
  String get systemTools;

  /// No description provided for @developerTools.
  ///
  /// In en, this message translates to:
  /// **'Developer Tools'**
  String get developerTools;

  /// No description provided for @ipAddress.
  ///
  /// In en, this message translates to:
  /// **'IP Address'**
  String get ipAddress;

  /// No description provided for @macAddress.
  ///
  /// In en, this message translates to:
  /// **'MAC Address'**
  String get macAddress;

  /// No description provided for @gateway.
  ///
  /// In en, this message translates to:
  /// **'Gateway'**
  String get gateway;

  /// No description provided for @dns.
  ///
  /// In en, this message translates to:
  /// **'DNS'**
  String get dns;

  /// No description provided for @subnetMask.
  ///
  /// In en, this message translates to:
  /// **'Subnet Mask'**
  String get subnetMask;

  /// No description provided for @ssid.
  ///
  /// In en, this message translates to:
  /// **'SSID'**
  String get ssid;

  /// No description provided for @enabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get enabled;

  /// No description provided for @disabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @channel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get channel;

  /// No description provided for @mode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get mode;

  /// No description provided for @signalStrength.
  ///
  /// In en, this message translates to:
  /// **'Signal Strength'**
  String get signalStrength;

  /// No description provided for @simStatus.
  ///
  /// In en, this message translates to:
  /// **'SIM Status'**
  String get simStatus;

  /// No description provided for @loggedInAs.
  ///
  /// In en, this message translates to:
  /// **'Logged in as'**
  String get loggedInAs;

  /// No description provided for @host.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get host;

  /// No description provided for @radio.
  ///
  /// In en, this message translates to:
  /// **'Radio'**
  String get radio;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Customize app preferences'**
  String get settingsSubtitle;

  /// No description provided for @aboutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'App information and version'**
  String get aboutSubtitle;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'App name'**
  String get appName;

  /// No description provided for @packageId.
  ///
  /// In en, this message translates to:
  /// **'Package ID'**
  String get packageId;

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @websiteHost.
  ///
  /// In en, this message translates to:
  /// **'Default router host'**
  String get websiteHost;

  /// No description provided for @aboutDescription.
  ///
  /// In en, this message translates to:
  /// **'A Flutter app for managing ZLT X28 routers. View modem status, manage network and Wi-Fi settings, send SMS/USSD, run radio diagnostics, and use advanced router commands.'**
  String get aboutDescription;

  /// No description provided for @features.
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get features;

  /// No description provided for @featureLogin.
  ///
  /// In en, this message translates to:
  /// **'Secure login and session management'**
  String get featureLogin;

  /// No description provided for @featureStatus.
  ///
  /// In en, this message translates to:
  /// **'Modem status and device information'**
  String get featureStatus;

  /// No description provided for @featureNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network controls and APN/data settings'**
  String get featureNetwork;

  /// No description provided for @featureWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi information and configuration access'**
  String get featureWifi;

  /// No description provided for @featureSms.
  ///
  /// In en, this message translates to:
  /// **'SMS and USSD tools'**
  String get featureSms;

  /// No description provided for @featureRadio.
  ///
  /// In en, this message translates to:
  /// **'Radio, band, and cell diagnostics'**
  String get featureRadio;

  /// No description provided for @featureAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced/custom API commands'**
  String get featureAdvanced;

  /// No description provided for @openSourceNote.
  ///
  /// In en, this message translates to:
  /// **'Built for local router management on your network.'**
  String get openSourceNote;

  /// No description provided for @routerHost.
  ///
  /// In en, this message translates to:
  /// **'Router host'**
  String get routerHost;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @applySettings.
  ///
  /// In en, this message translates to:
  /// **'Apply Settings'**
  String get applySettings;

  /// No description provided for @currentSettings.
  ///
  /// In en, this message translates to:
  /// **'Current Settings'**
  String get currentSettings;

  /// No description provided for @authenticationType.
  ///
  /// In en, this message translates to:
  /// **'Authentication Type'**
  String get authenticationType;

  /// No description provided for @masterSwitch.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Master Switch'**
  String get masterSwitch;

  /// No description provided for @sameSsid.
  ///
  /// In en, this message translates to:
  /// **'Same SSID (2.4G/5G)'**
  String get sameSsid;

  /// No description provided for @wmm.
  ///
  /// In en, this message translates to:
  /// **'WMM'**
  String get wmm;

  /// No description provided for @wifiApplied.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi settings updated'**
  String get wifiApplied;

  /// No description provided for @wifiNotReady.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi is not ready'**
  String get wifiNotReady;

  /// No description provided for @ssidDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This SSID already exists'**
  String get ssidDuplicate;

  /// No description provided for @ssidRequired.
  ///
  /// In en, this message translates to:
  /// **'SSID is required'**
  String get ssidRequired;

  /// No description provided for @wifiKey.
  ///
  /// In en, this message translates to:
  /// **'Security Key'**
  String get wifiKey;

  /// No description provided for @mainSsidDisabled.
  ///
  /// In en, this message translates to:
  /// **'Enable the main SSID first'**
  String get mainSsidDisabled;

  /// No description provided for @connectNum.
  ///
  /// In en, this message translates to:
  /// **'Connect RSSI'**
  String get connectNum;

  /// No description provided for @connectNumTooLow.
  ///
  /// In en, this message translates to:
  /// **'Connect RSSI must not be lower than the eliminate threshold'**
  String get connectNumTooLow;

  /// No description provided for @saveTpc.
  ///
  /// In en, this message translates to:
  /// **'Save TPC'**
  String get saveTpc;

  /// No description provided for @wpsBandDisabled.
  ///
  /// In en, this message translates to:
  /// **'Enable this Wi-Fi band first'**
  String get wpsBandDisabled;

  /// No description provided for @wpsPbcDone.
  ///
  /// In en, this message translates to:
  /// **'WPS PBC started'**
  String get wpsPbcDone;

  /// No description provided for @simAbsent.
  ///
  /// In en, this message translates to:
  /// **'No SIM'**
  String get simAbsent;

  /// No description provided for @simPresent.
  ///
  /// In en, this message translates to:
  /// **'SIM inserted'**
  String get simPresent;

  /// No description provided for @esimCard.
  ///
  /// In en, this message translates to:
  /// **'eSIM'**
  String get esimCard;

  /// No description provided for @simCard.
  ///
  /// In en, this message translates to:
  /// **'SIM'**
  String get simCard;

  /// No description provided for @roamingActive.
  ///
  /// In en, this message translates to:
  /// **'Roaming'**
  String get roamingActive;

  /// No description provided for @notRoaming.
  ///
  /// In en, this message translates to:
  /// **'Not roaming'**
  String get notRoaming;

  /// No description provided for @sendData.
  ///
  /// In en, this message translates to:
  /// **'Sent Data'**
  String get sendData;

  /// No description provided for @receiveData.
  ///
  /// In en, this message translates to:
  /// **'Received Data'**
  String get receiveData;

  /// No description provided for @sentSpeed.
  ///
  /// In en, this message translates to:
  /// **'Sent Speed'**
  String get sentSpeed;

  /// No description provided for @receiveSpeed.
  ///
  /// In en, this message translates to:
  /// **'Receive Speed'**
  String get receiveSpeed;

  /// No description provided for @connections.
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get connections;

  /// No description provided for @rsrp.
  ///
  /// In en, this message translates to:
  /// **'RSRP'**
  String get rsrp;

  /// No description provided for @mobileWan.
  ///
  /// In en, this message translates to:
  /// **'Mobile WAN'**
  String get mobileWan;

  /// No description provided for @wiredWan.
  ///
  /// In en, this message translates to:
  /// **'Wired WAN'**
  String get wiredWan;

  /// No description provided for @wlanWan.
  ///
  /// In en, this message translates to:
  /// **'WLAN WAN'**
  String get wlanWan;

  /// No description provided for @wanMac.
  ///
  /// In en, this message translates to:
  /// **'WAN MAC'**
  String get wanMac;

  /// No description provided for @ipv6.
  ///
  /// In en, this message translates to:
  /// **'IPv6'**
  String get ipv6;

  /// No description provided for @dns2.
  ///
  /// In en, this message translates to:
  /// **'DNS2'**
  String get dns2;

  /// No description provided for @ipv6Dns.
  ///
  /// In en, this message translates to:
  /// **'IPv6 DNS'**
  String get ipv6Dns;

  /// No description provided for @ipv6Dns2.
  ///
  /// In en, this message translates to:
  /// **'IPv6 DNS2'**
  String get ipv6Dns2;

  /// No description provided for @imsi.
  ///
  /// In en, this message translates to:
  /// **'IMSI'**
  String get imsi;

  /// No description provided for @iccid.
  ///
  /// In en, this message translates to:
  /// **'ICCID'**
  String get iccid;

  /// No description provided for @msisdn.
  ///
  /// In en, this message translates to:
  /// **'MSISDN'**
  String get msisdn;

  /// No description provided for @moduleSn.
  ///
  /// In en, this message translates to:
  /// **'Module SN'**
  String get moduleSn;

  /// No description provided for @deviceSn.
  ///
  /// In en, this message translates to:
  /// **'Serial No.'**
  String get deviceSn;

  /// No description provided for @memory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get memory;

  /// No description provided for @flash.
  ///
  /// In en, this message translates to:
  /// **'Flash'**
  String get flash;

  /// No description provided for @signalNone.
  ///
  /// In en, this message translates to:
  /// **'No signal'**
  String get signalNone;

  /// No description provided for @signalVeryPoor.
  ///
  /// In en, this message translates to:
  /// **'Very poor'**
  String get signalVeryPoor;

  /// No description provided for @signalPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get signalPoor;

  /// No description provided for @signalFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get signalFair;

  /// No description provided for @signalGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get signalGood;

  /// No description provided for @signalVeryGood.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get signalVeryGood;

  /// No description provided for @wifiPartEnabled.
  ///
  /// In en, this message translates to:
  /// **'Partially enabled'**
  String get wifiPartEnabled;

  /// No description provided for @multiWanInfo.
  ///
  /// In en, this message translates to:
  /// **'Multi-WAN Info'**
  String get multiWanInfo;

  /// No description provided for @multiWiredWanInfo.
  ///
  /// In en, this message translates to:
  /// **'Multi-Wired WAN Info'**
  String get multiWiredWanInfo;

  /// No description provided for @dayUnit.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get dayUnit;

  /// No description provided for @deleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get deleteAll;

  /// No description provided for @confirmDeleteAllLeases.
  ///
  /// In en, this message translates to:
  /// **'Delete all static leases and their bindings?'**
  String get confirmDeleteAllLeases;

  /// No description provided for @vlanIdDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This VLAN ID already exists'**
  String get vlanIdDuplicate;

  /// No description provided for @arpAgingTime.
  ///
  /// In en, this message translates to:
  /// **'ARP Aging Time'**
  String get arpAgingTime;

  /// No description provided for @arpAgingUpdated.
  ///
  /// In en, this message translates to:
  /// **'ARP aging time updated'**
  String get arpAgingUpdated;

  /// No description provided for @arpTimeInvalid.
  ///
  /// In en, this message translates to:
  /// **'ARP aging time must be between 5 and 86400'**
  String get arpTimeInvalid;

  /// No description provided for @roamingUpdated.
  ///
  /// In en, this message translates to:
  /// **'Roaming settings updated'**
  String get roamingUpdated;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @netmask.
  ///
  /// In en, this message translates to:
  /// **'Netmask'**
  String get netmask;

  /// No description provided for @macDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This MAC address already exists'**
  String get macDuplicate;

  /// No description provided for @macListFull.
  ///
  /// In en, this message translates to:
  /// **'MAC list is full'**
  String get macListFull;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this item?'**
  String get confirmDelete;

  /// No description provided for @wifiEditLocked.
  ///
  /// In en, this message translates to:
  /// **'Editing is not available in client mode'**
  String get wifiEditLocked;

  /// No description provided for @authWpaWpa2Mixed.
  ///
  /// In en, this message translates to:
  /// **'WPA/WPA2-PSK'**
  String get authWpaWpa2Mixed;

  /// No description provided for @authWep.
  ///
  /// In en, this message translates to:
  /// **'WEP'**
  String get authWep;

  /// No description provided for @autoLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get autoLabel;

  /// No description provided for @clientLinkStatus.
  ///
  /// In en, this message translates to:
  /// **'Client Link Status'**
  String get clientLinkStatus;

  /// No description provided for @reconnectCount.
  ///
  /// In en, this message translates to:
  /// **'Reconnect Count'**
  String get reconnectCount;

  /// No description provided for @wpsPbc.
  ///
  /// In en, this message translates to:
  /// **'WPS PBC'**
  String get wpsPbc;

  /// No description provided for @wpsConnected.
  ///
  /// In en, this message translates to:
  /// **'WPS connected successfully'**
  String get wpsConnected;

  /// No description provided for @wpsWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for connection...'**
  String get wpsWaiting;

  /// No description provided for @wifiPowerTitle.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Power'**
  String get wifiPowerTitle;

  /// No description provided for @powerUpdated.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi power updated'**
  String get powerUpdated;

  /// No description provided for @syncToOtherBand.
  ///
  /// In en, this message translates to:
  /// **'Sync to other band'**
  String get syncToOtherBand;

  /// No description provided for @bandWidth20.
  ///
  /// In en, this message translates to:
  /// **'20 MHz'**
  String get bandWidth20;

  /// No description provided for @bandWidth40.
  ///
  /// In en, this message translates to:
  /// **'40 MHz'**
  String get bandWidth40;

  /// No description provided for @bandWidth2040.
  ///
  /// In en, this message translates to:
  /// **'20/40 MHz'**
  String get bandWidth2040;

  /// No description provided for @bandWidth80.
  ///
  /// In en, this message translates to:
  /// **'80 MHz'**
  String get bandWidth80;

  /// No description provided for @bandWidth160.
  ///
  /// In en, this message translates to:
  /// **'160 MHz'**
  String get bandWidth160;

  /// No description provided for @dataSwitchApplied.
  ///
  /// In en, this message translates to:
  /// **'Data switch updated'**
  String get dataSwitchApplied;

  /// No description provided for @roamingApplied.
  ///
  /// In en, this message translates to:
  /// **'Roaming updated'**
  String get roamingApplied;

  /// No description provided for @apnApplied.
  ///
  /// In en, this message translates to:
  /// **'APN updated'**
  String get apnApplied;

  /// No description provided for @radioSignal.
  ///
  /// In en, this message translates to:
  /// **'Radio Signal'**
  String get radioSignal;

  /// No description provided for @radioSignalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Live modem/radio details (cmd 205)'**
  String get radioSignalSubtitle;

  /// No description provided for @networkMode.
  ///
  /// In en, this message translates to:
  /// **'Network Mode'**
  String get networkMode;

  /// No description provided for @networkModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get/set mode (cmd 256). Example: 1C, 4, 40'**
  String get networkModeSubtitle;

  /// No description provided for @applyMode.
  ///
  /// In en, this message translates to:
  /// **'Apply Mode'**
  String get applyMode;

  /// No description provided for @bandLock.
  ///
  /// In en, this message translates to:
  /// **'Band Lock'**
  String get bandLock;

  /// No description provided for @bandLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'4G/5G band mask lock (cmd 161). Hex mask format used by router.'**
  String get bandLockSubtitle;

  /// No description provided for @applyBandLock.
  ///
  /// In en, this message translates to:
  /// **'Apply Band Lock'**
  String get applyBandLock;

  /// No description provided for @band4Enabled.
  ///
  /// In en, this message translates to:
  /// **'4G Band Lock Enabled'**
  String get band4Enabled;

  /// No description provided for @band5Enabled.
  ///
  /// In en, this message translates to:
  /// **'5G Band Lock Enabled'**
  String get band5Enabled;

  /// No description provided for @cellLockSection.
  ///
  /// In en, this message translates to:
  /// **'Cell Lock / Neighbor Cells'**
  String get cellLockSection;

  /// No description provided for @cellLockSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan neighbors (cmd 282/342) and lock LTE cell (cmd 160)'**
  String get cellLockSubtitle;

  /// No description provided for @scanNeighborCells.
  ///
  /// In en, this message translates to:
  /// **'Scan Neighbor Cells'**
  String get scanNeighborCells;

  /// No description provided for @cellLockEnabled.
  ///
  /// In en, this message translates to:
  /// **'LTE Cell Lock Enabled'**
  String get cellLockEnabled;

  /// No description provided for @applyCellLock.
  ///
  /// In en, this message translates to:
  /// **'Apply Cell Lock'**
  String get applyCellLock;

  /// No description provided for @neighborCells.
  ///
  /// In en, this message translates to:
  /// **'Neighbor Cells'**
  String get neighborCells;

  /// No description provided for @operatorAt.
  ///
  /// In en, this message translates to:
  /// **'Operator / AT'**
  String get operatorAt;

  /// No description provided for @operatorAtSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manual operator select (cmd 228) and AT command (cmd 270)'**
  String get operatorAtSubtitle;

  /// No description provided for @selectOperator.
  ///
  /// In en, this message translates to:
  /// **'Select Operator'**
  String get selectOperator;

  /// No description provided for @atCommand.
  ///
  /// In en, this message translates to:
  /// **'AT Command'**
  String get atCommand;

  /// No description provided for @runAtCommand.
  ///
  /// In en, this message translates to:
  /// **'Run AT Command'**
  String get runAtCommand;

  /// No description provided for @networkModeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Network mode updated'**
  String get networkModeUpdated;

  /// No description provided for @bandLockUpdated.
  ///
  /// In en, this message translates to:
  /// **'Band lock updated'**
  String get bandLockUpdated;

  /// No description provided for @cellLockUpdated.
  ///
  /// In en, this message translates to:
  /// **'Cell lock updated'**
  String get cellLockUpdated;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid number'**
  String get invalidNumber;

  /// No description provided for @deleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get deleteConfirm;

  /// No description provided for @lockedStatus4g.
  ///
  /// In en, this message translates to:
  /// **'4G Locked Cell'**
  String get lockedStatus4g;

  /// No description provided for @lockedStatus5g.
  ///
  /// In en, this message translates to:
  /// **'5G Locked Cell'**
  String get lockedStatus5g;

  /// No description provided for @lockedStatus.
  ///
  /// In en, this message translates to:
  /// **'Locked Status'**
  String get lockedStatus;

  /// No description provided for @cellLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get cellLocked;

  /// No description provided for @cellUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Unlocked'**
  String get cellUnlocked;

  /// No description provided for @cellLockFailed.
  ///
  /// In en, this message translates to:
  /// **'Lock Fail'**
  String get cellLockFailed;

  /// No description provided for @lockTh.
  ///
  /// In en, this message translates to:
  /// **'Lock Physical Cell'**
  String get lockTh;

  /// No description provided for @lockSpecific.
  ///
  /// In en, this message translates to:
  /// **'Lock Specific Physical Cell'**
  String get lockSpecific;

  /// No description provided for @phyCellUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get phyCellUnlock;

  /// No description provided for @phyCellList.
  ///
  /// In en, this message translates to:
  /// **'Physical Cell List'**
  String get phyCellList;

  /// No description provided for @freqPoint.
  ///
  /// In en, this message translates to:
  /// **'EARFCN'**
  String get freqPoint;

  /// No description provided for @phyCellId.
  ///
  /// In en, this message translates to:
  /// **'Physical Cell ID'**
  String get phyCellId;

  /// No description provided for @getCurrent.
  ///
  /// In en, this message translates to:
  /// **'Get'**
  String get getCurrent;

  /// No description provided for @scanNeighborhood.
  ///
  /// In en, this message translates to:
  /// **'Scan neighborhood cell'**
  String get scanNeighborhood;

  /// No description provided for @scanAllCells.
  ///
  /// In en, this message translates to:
  /// **'Disconnect network and scan all cells around'**
  String get scanAllCells;

  /// No description provided for @noCellData.
  ///
  /// In en, this message translates to:
  /// **'Currently unable to scan cell information'**
  String get noCellData;

  /// No description provided for @sameCellRecord.
  ///
  /// In en, this message translates to:
  /// **'Same record already exists in the list'**
  String get sameCellRecord;

  /// No description provided for @cellListFull.
  ///
  /// In en, this message translates to:
  /// **'Maximum 6 cells in the list'**
  String get cellListFull;

  /// No description provided for @band.
  ///
  /// In en, this message translates to:
  /// **'Band'**
  String get band;

  /// No description provided for @scan5gBandHint.
  ///
  /// In en, this message translates to:
  /// **'The band is not part of the scan result; edit the added entry to fill it in before applying.'**
  String get scan5gBandHint;

  /// No description provided for @cellScanRequested.
  ///
  /// In en, this message translates to:
  /// **'Cell scan requested'**
  String get cellScanRequested;

  /// No description provided for @operatorSelected.
  ///
  /// In en, this message translates to:
  /// **'Operator selection command sent'**
  String get operatorSelected;

  /// No description provided for @plmnRequired.
  ///
  /// In en, this message translates to:
  /// **'PLMN is required'**
  String get plmnRequired;

  /// No description provided for @atCommandRequired.
  ///
  /// In en, this message translates to:
  /// **'AT command is required'**
  String get atCommandRequired;

  /// No description provided for @scanResult.
  ///
  /// In en, this message translates to:
  /// **'Scan result'**
  String get scanResult;

  /// No description provided for @smsInbox.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get smsInbox;

  /// No description provided for @smsOutbox.
  ///
  /// In en, this message translates to:
  /// **'Outbox'**
  String get smsOutbox;

  /// No description provided for @sender.
  ///
  /// In en, this message translates to:
  /// **'Sender'**
  String get sender;

  /// No description provided for @smsTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get smsTime;

  /// No description provided for @smsUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get smsUnread;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllRead;

  /// No description provided for @deleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete message'**
  String get deleteMessage;

  /// No description provided for @deleteMessageConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this message?'**
  String get deleteMessageConfirm;

  /// No description provided for @replySms.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get replySms;

  /// No description provided for @forwardSms.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get forwardSms;

  /// No description provided for @smsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Message deleted'**
  String get smsDeleted;

  /// No description provided for @smsMarkedRead.
  ///
  /// In en, this message translates to:
  /// **'All messages marked as read'**
  String get smsMarkedRead;

  /// No description provided for @noSms.
  ///
  /// In en, this message translates to:
  /// **'No messages'**
  String get noSms;

  /// No description provided for @smsRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get smsRead;

  /// No description provided for @dhcpServer.
  ///
  /// In en, this message translates to:
  /// **'DHCP Server'**
  String get dhcpServer;

  /// No description provided for @lanIp.
  ///
  /// In en, this message translates to:
  /// **'LAN IP'**
  String get lanIp;

  /// No description provided for @ipBegin.
  ///
  /// In en, this message translates to:
  /// **'Start IP'**
  String get ipBegin;

  /// No description provided for @ipEnd.
  ///
  /// In en, this message translates to:
  /// **'End IP'**
  String get ipEnd;

  /// No description provided for @leaseTime.
  ///
  /// In en, this message translates to:
  /// **'Lease Time'**
  String get leaseTime;

  /// No description provided for @primaryDns.
  ///
  /// In en, this message translates to:
  /// **'Primary DNS'**
  String get primaryDns;

  /// No description provided for @secondaryDns.
  ///
  /// In en, this message translates to:
  /// **'Secondary DNS'**
  String get secondaryDns;

  /// No description provided for @mtu.
  ///
  /// In en, this message translates to:
  /// **'MTU'**
  String get mtu;

  /// No description provided for @relayServer.
  ///
  /// In en, this message translates to:
  /// **'DHCP Relay'**
  String get relayServer;

  /// No description provided for @relayIp1.
  ///
  /// In en, this message translates to:
  /// **'Relay Server 1'**
  String get relayIp1;

  /// No description provided for @relayIp2.
  ///
  /// In en, this message translates to:
  /// **'Relay Server 2'**
  String get relayIp2;

  /// No description provided for @domainSuffix.
  ///
  /// In en, this message translates to:
  /// **'Domain Suffix'**
  String get domainSuffix;

  /// No description provided for @ipv6Mode.
  ///
  /// In en, this message translates to:
  /// **'IPv6 Mode'**
  String get ipv6Mode;

  /// No description provided for @statelessIpv6.
  ///
  /// In en, this message translates to:
  /// **'Stateless'**
  String get statelessIpv6;

  /// No description provided for @statefulIpv6.
  ///
  /// In en, this message translates to:
  /// **'Stateful'**
  String get statefulIpv6;

  /// No description provided for @slaacIpv6.
  ///
  /// In en, this message translates to:
  /// **'SLAAC'**
  String get slaacIpv6;

  /// No description provided for @staticLease.
  ///
  /// In en, this message translates to:
  /// **'Static Lease (IP Reservation)'**
  String get staticLease;

  /// No description provided for @addLease.
  ///
  /// In en, this message translates to:
  /// **'Add Reservation'**
  String get addLease;

  /// No description provided for @multiDhcp.
  ///
  /// In en, this message translates to:
  /// **'Multi DHCP'**
  String get multiDhcp;

  /// No description provided for @vlanSettings.
  ///
  /// In en, this message translates to:
  /// **'VLAN Settings'**
  String get vlanSettings;

  /// No description provided for @vlanId.
  ///
  /// In en, this message translates to:
  /// **'VLAN ID'**
  String get vlanId;

  /// No description provided for @staticRoutes.
  ///
  /// In en, this message translates to:
  /// **'Static Routes'**
  String get staticRoutes;

  /// No description provided for @destination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get destination;

  /// No description provided for @sourceAddress.
  ///
  /// In en, this message translates to:
  /// **'Source Address'**
  String get sourceAddress;

  /// No description provided for @addRoute.
  ///
  /// In en, this message translates to:
  /// **'Add Route'**
  String get addRoute;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @boundPorts.
  ///
  /// In en, this message translates to:
  /// **'Bound Ports'**
  String get boundPorts;

  /// No description provided for @invalidMac.
  ///
  /// In en, this message translates to:
  /// **'Invalid MAC address'**
  String get invalidMac;

  /// No description provided for @dhcpUpdated.
  ///
  /// In en, this message translates to:
  /// **'DHCP settings updated'**
  String get dhcpUpdated;

  /// No description provided for @multiDhcpUpdated.
  ///
  /// In en, this message translates to:
  /// **'Multi DHCP updated'**
  String get multiDhcpUpdated;

  /// No description provided for @vlanUpdated.
  ///
  /// In en, this message translates to:
  /// **'VLAN settings updated'**
  String get vlanUpdated;

  /// No description provided for @routesUpdated.
  ///
  /// In en, this message translates to:
  /// **'Static routes updated'**
  String get routesUpdated;

  /// No description provided for @leaseUpdated.
  ///
  /// In en, this message translates to:
  /// **'IP reservations updated'**
  String get leaseUpdated;

  /// No description provided for @mobileNetworkSettings.
  ///
  /// In en, this message translates to:
  /// **'Mobile Network Settings'**
  String get mobileNetworkSettings;

  /// No description provided for @autoDial.
  ///
  /// In en, this message translates to:
  /// **'Auto Dial'**
  String get autoDial;

  /// No description provided for @flightMode.
  ///
  /// In en, this message translates to:
  /// **'Flight Mode'**
  String get flightMode;

  /// No description provided for @lteCarrierAggregation.
  ///
  /// In en, this message translates to:
  /// **'LTE Carrier Aggregation'**
  String get lteCarrierAggregation;

  /// No description provided for @nrCarrierAggregation.
  ///
  /// In en, this message translates to:
  /// **'NR Carrier Aggregation'**
  String get nrCarrierAggregation;

  /// No description provided for @trafficLimit.
  ///
  /// In en, this message translates to:
  /// **'Traffic Limit'**
  String get trafficLimit;

  /// No description provided for @resetFlow.
  ///
  /// In en, this message translates to:
  /// **'Reset Used Flow'**
  String get resetFlow;

  /// No description provided for @broadbandWan.
  ///
  /// In en, this message translates to:
  /// **'Broadband WAN (PPPoE)'**
  String get broadbandWan;

  /// No description provided for @multiWanSettings.
  ///
  /// In en, this message translates to:
  /// **'Multi-WAN Settings'**
  String get multiWanSettings;

  /// No description provided for @wanPriority.
  ///
  /// In en, this message translates to:
  /// **'WAN Mode / Priority'**
  String get wanPriority;

  /// No description provided for @wanLinkDetect.
  ///
  /// In en, this message translates to:
  /// **'WAN Link Detection'**
  String get wanLinkDetect;

  /// No description provided for @mobileMode.
  ///
  /// In en, this message translates to:
  /// **'Mobile Mode'**
  String get mobileMode;

  /// No description provided for @wiredMode.
  ///
  /// In en, this message translates to:
  /// **'Wired Mode'**
  String get wiredMode;

  /// No description provided for @wlan2gMode.
  ///
  /// In en, this message translates to:
  /// **'WLAN 2.4G'**
  String get wlan2gMode;

  /// No description provided for @wlan5gMode.
  ///
  /// In en, this message translates to:
  /// **'WLAN 5G'**
  String get wlan5gMode;

  /// No description provided for @multiWanMode.
  ///
  /// In en, this message translates to:
  /// **'Multi-WAN Mode'**
  String get multiWanMode;

  /// No description provided for @mobileBridgeMode.
  ///
  /// In en, this message translates to:
  /// **'Mobile Bridge'**
  String get mobileBridgeMode;

  /// No description provided for @mobileNetworkUpdated.
  ///
  /// In en, this message translates to:
  /// **'Mobile network settings updated'**
  String get mobileNetworkUpdated;

  /// No description provided for @trafficUpdated.
  ///
  /// In en, this message translates to:
  /// **'Traffic limit updated'**
  String get trafficUpdated;

  /// No description provided for @trafficResetDone.
  ///
  /// In en, this message translates to:
  /// **'Used flow reset'**
  String get trafficResetDone;

  /// No description provided for @broadbandUpdated.
  ///
  /// In en, this message translates to:
  /// **'Broadband WAN updated'**
  String get broadbandUpdated;

  /// No description provided for @multiWanUpdated.
  ///
  /// In en, this message translates to:
  /// **'Multi-WAN updated'**
  String get multiWanUpdated;

  /// No description provided for @netModeUpdated.
  ///
  /// In en, this message translates to:
  /// **'WAN mode updated'**
  String get netModeUpdated;

  /// No description provided for @netMode2g.
  ///
  /// In en, this message translates to:
  /// **'2G Only'**
  String get netMode2g;

  /// No description provided for @netMode3g.
  ///
  /// In en, this message translates to:
  /// **'3G Only'**
  String get netMode3g;

  /// No description provided for @netMode3g2g.
  ///
  /// In en, this message translates to:
  /// **'3G/2G'**
  String get netMode3g2g;

  /// No description provided for @netMode4g.
  ///
  /// In en, this message translates to:
  /// **'4G Only'**
  String get netMode4g;

  /// No description provided for @netMode4gTdd.
  ///
  /// In en, this message translates to:
  /// **'4G TDD Only'**
  String get netMode4gTdd;

  /// No description provided for @netMode4gFdd.
  ///
  /// In en, this message translates to:
  /// **'4G FDD Only'**
  String get netMode4gFdd;

  /// No description provided for @netMode4g3g.
  ///
  /// In en, this message translates to:
  /// **'4G/3G'**
  String get netMode4g3g;

  /// No description provided for @netMode4g3g2g.
  ///
  /// In en, this message translates to:
  /// **'4G/3G/2G'**
  String get netMode4g3g2g;

  /// No description provided for @netMode5gNsa.
  ///
  /// In en, this message translates to:
  /// **'5G NSA Only'**
  String get netMode5gNsa;

  /// No description provided for @netMode5gSa.
  ///
  /// In en, this message translates to:
  /// **'5G SA Only'**
  String get netMode5gSa;

  /// No description provided for @netMode5gSaNsa4g.
  ///
  /// In en, this message translates to:
  /// **'5G (SA+NSA)/4G'**
  String get netMode5gSaNsa4g;

  /// No description provided for @netMode5gNsa4g3g.
  ///
  /// In en, this message translates to:
  /// **'5G NSA/4G/3G'**
  String get netMode5gNsa4g3g;

  /// No description provided for @netMode5gNsa4g3g2g.
  ///
  /// In en, this message translates to:
  /// **'5G NSA/4G/3G/2G'**
  String get netMode5gNsa4g3g2g;

  /// No description provided for @netMode5gSaNsa4g3g.
  ///
  /// In en, this message translates to:
  /// **'5G SA+NSA/4G/3G'**
  String get netMode5gSaNsa4g3g;

  /// No description provided for @netMode5gSaNsa4g3g2g.
  ///
  /// In en, this message translates to:
  /// **'5G SA+NSA/4G/3G/2G'**
  String get netMode5gSaNsa4g3g2g;

  /// No description provided for @autoMode.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get autoMode;

  /// No description provided for @pinInvalid.
  ///
  /// In en, this message translates to:
  /// **'PIN must be 4-8 digits'**
  String get pinInvalid;

  /// No description provided for @pukInvalid.
  ///
  /// In en, this message translates to:
  /// **'PUK must be 8 digits'**
  String get pukInvalid;

  /// No description provided for @simCardType.
  ///
  /// In en, this message translates to:
  /// **'SIM / eSIM'**
  String get simCardType;

  /// No description provided for @cardTypeUpdated.
  ///
  /// In en, this message translates to:
  /// **'Card type updated'**
  String get cardTypeUpdated;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @plmnListEmpty.
  ///
  /// In en, this message translates to:
  /// **'Lock list is empty'**
  String get plmnListEmpty;

  /// No description provided for @plmnInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid PLMN (5-6 digits)'**
  String get plmnInvalid;

  /// No description provided for @plmnDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This PLMN is already in the list'**
  String get plmnDuplicate;

  /// No description provided for @plmnListFull.
  ///
  /// In en, this message translates to:
  /// **'Maximum 64 entries'**
  String get plmnListFull;

  /// No description provided for @plmnSearchConfirm.
  ///
  /// In en, this message translates to:
  /// **'Search for networks?'**
  String get plmnSearchConfirm;

  /// No description provided for @signalLevel.
  ///
  /// In en, this message translates to:
  /// **'Signal Level'**
  String get signalLevel;

  /// No description provided for @wanLinkUpdated.
  ///
  /// In en, this message translates to:
  /// **'WAN link detection updated'**
  String get wanLinkUpdated;

  /// No description provided for @usedFlow.
  ///
  /// In en, this message translates to:
  /// **'Used Flow'**
  String get usedFlow;

  /// No description provided for @monthDownloadFlow.
  ///
  /// In en, this message translates to:
  /// **'Month Download Flow'**
  String get monthDownloadFlow;

  /// No description provided for @monthUploadFlow.
  ///
  /// In en, this message translates to:
  /// **'Month Upload Flow'**
  String get monthUploadFlow;

  /// No description provided for @warnPercentage.
  ///
  /// In en, this message translates to:
  /// **'Warn Percentage'**
  String get warnPercentage;

  /// No description provided for @limitSize.
  ///
  /// In en, this message translates to:
  /// **'Limit Size'**
  String get limitSize;

  /// No description provided for @authOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get authOpen;

  /// No description provided for @authShared.
  ///
  /// In en, this message translates to:
  /// **'Shared Key (WEP)'**
  String get authShared;

  /// No description provided for @authWpaPsk.
  ///
  /// In en, this message translates to:
  /// **'WPA-PSK'**
  String get authWpaPsk;

  /// No description provided for @authWpa2Psk.
  ///
  /// In en, this message translates to:
  /// **'WPA2-PSK'**
  String get authWpa2Psk;

  /// No description provided for @authWpa3Sae.
  ///
  /// In en, this message translates to:
  /// **'WPA3-SAE'**
  String get authWpa3Sae;

  /// No description provided for @authWpa23Mixed.
  ///
  /// In en, this message translates to:
  /// **'WPA2/WPA3 Mixed'**
  String get authWpa23Mixed;

  /// No description provided for @wifiPassword.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Password'**
  String get wifiPassword;

  /// No description provided for @cipherSuite.
  ///
  /// In en, this message translates to:
  /// **'Cipher Suite'**
  String get cipherSuite;

  /// No description provided for @wirelessAdvance.
  ///
  /// In en, this message translates to:
  /// **'Wireless Advance'**
  String get wirelessAdvance;

  /// No description provided for @additionalSsids.
  ///
  /// In en, this message translates to:
  /// **'Additional SSIDs'**
  String get additionalSsids;

  /// No description provided for @connectedClients.
  ///
  /// In en, this message translates to:
  /// **'Connected Clients'**
  String get connectedClients;

  /// No description provided for @wpsSettings.
  ///
  /// In en, this message translates to:
  /// **'WPS Settings'**
  String get wpsSettings;

  /// No description provided for @wpsPin.
  ///
  /// In en, this message translates to:
  /// **'WPS PIN'**
  String get wpsPin;

  /// No description provided for @generatePin.
  ///
  /// In en, this message translates to:
  /// **'Generate PIN'**
  String get generatePin;

  /// No description provided for @cancelPin.
  ///
  /// In en, this message translates to:
  /// **'Cancel PIN'**
  String get cancelPin;

  /// No description provided for @applyPin.
  ///
  /// In en, this message translates to:
  /// **'Apply PIN'**
  String get applyPin;

  /// No description provided for @wpsUpdated.
  ///
  /// In en, this message translates to:
  /// **'WPS updated'**
  String get wpsUpdated;

  /// No description provided for @wpsPinSent.
  ///
  /// In en, this message translates to:
  /// **'WPS PIN sent'**
  String get wpsPinSent;

  /// No description provided for @wpsPinGenerated.
  ///
  /// In en, this message translates to:
  /// **'Generated PIN'**
  String get wpsPinGenerated;

  /// No description provided for @wpsPinCancelled.
  ///
  /// In en, this message translates to:
  /// **'PIN cancelled'**
  String get wpsPinCancelled;

  /// No description provided for @invalidWpsPin.
  ///
  /// In en, this message translates to:
  /// **'Invalid WPS PIN'**
  String get invalidWpsPin;

  /// No description provided for @macFilter.
  ///
  /// In en, this message translates to:
  /// **'MAC Filter'**
  String get macFilter;

  /// No description provided for @macFilterClose.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get macFilterClose;

  /// No description provided for @macFilterAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get macFilterAllow;

  /// No description provided for @macFilterDeny.
  ///
  /// In en, this message translates to:
  /// **'Deny'**
  String get macFilterDeny;

  /// No description provided for @remarks.
  ///
  /// In en, this message translates to:
  /// **'Remarks'**
  String get remarks;

  /// No description provided for @macFilterUpdated.
  ///
  /// In en, this message translates to:
  /// **'MAC filter updated'**
  String get macFilterUpdated;

  /// No description provided for @wifi5gUpdated.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi 5G settings updated'**
  String get wifi5gUpdated;

  /// No description provided for @slotUpdated.
  ///
  /// In en, this message translates to:
  /// **'SSID slot updated'**
  String get slotUpdated;

  /// No description provided for @advanceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Wireless advance updated'**
  String get advanceUpdated;

  /// No description provided for @txPower.
  ///
  /// In en, this message translates to:
  /// **'TX Power'**
  String get txPower;

  /// No description provided for @countryCode.
  ///
  /// In en, this message translates to:
  /// **'Country Code'**
  String get countryCode;

  /// No description provided for @bandWidth.
  ///
  /// In en, this message translates to:
  /// **'Band Width'**
  String get bandWidth;

  /// No description provided for @workMode.
  ///
  /// In en, this message translates to:
  /// **'Work Mode'**
  String get workMode;

  /// No description provided for @maxClients.
  ///
  /// In en, this message translates to:
  /// **'Max Clients'**
  String get maxClients;

  /// No description provided for @signalThreshold.
  ///
  /// In en, this message translates to:
  /// **'Signal Threshold'**
  String get signalThreshold;

  /// No description provided for @tpcSwitch.
  ///
  /// In en, this message translates to:
  /// **'TPC (Transmit Power Control)'**
  String get tpcSwitch;

  /// No description provided for @dfsSwitch.
  ///
  /// In en, this message translates to:
  /// **'DFS'**
  String get dfsSwitch;

  /// No description provided for @performanceMode.
  ///
  /// In en, this message translates to:
  /// **'Performance Mode'**
  String get performanceMode;

  /// No description provided for @wifiPmf.
  ///
  /// In en, this message translates to:
  /// **'802.11w (PMF)'**
  String get wifiPmf;

  /// No description provided for @apIsolate.
  ///
  /// In en, this message translates to:
  /// **'AP Isolation'**
  String get apIsolate;

  /// No description provided for @broadcastLabel.
  ///
  /// In en, this message translates to:
  /// **'Broadcast SSID'**
  String get broadcastLabel;

  /// No description provided for @firewall.
  ///
  /// In en, this message translates to:
  /// **'Firewall'**
  String get firewall;

  /// No description provided for @fwMasterSwitch.
  ///
  /// In en, this message translates to:
  /// **'Firewall Master Switch'**
  String get fwMasterSwitch;

  /// No description provided for @fwLevel.
  ///
  /// In en, this message translates to:
  /// **'Firewall Level'**
  String get fwLevel;

  /// No description provided for @fwLevelLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get fwLevelLow;

  /// No description provided for @fwLevelMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get fwLevelMedium;

  /// No description provided for @fwLevelHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get fwLevelHigh;

  /// No description provided for @acceptRule.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptRule;

  /// No description provided for @batchAddMacs.
  ///
  /// In en, this message translates to:
  /// **'Batch Add'**
  String get batchAddMacs;

  /// No description provided for @ruleListFull.
  ///
  /// In en, this message translates to:
  /// **'Maximum 32 rules'**
  String get ruleListFull;

  /// No description provided for @maxNumReached.
  ///
  /// In en, this message translates to:
  /// **'Maximum number of entries reached'**
  String get maxNumReached;

  /// No description provided for @connectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get connectedLabel;

  /// No description provided for @disconnectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get disconnectedLabel;

  /// No description provided for @parentalUrl.
  ///
  /// In en, this message translates to:
  /// **'URL Control'**
  String get parentalUrl;

  /// No description provided for @parentalTime.
  ///
  /// In en, this message translates to:
  /// **'Time Control'**
  String get parentalTime;

  /// No description provided for @parentalSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed Control'**
  String get parentalSpeed;

  /// No description provided for @aclFilter.
  ///
  /// In en, this message translates to:
  /// **'ACL Filter'**
  String get aclFilter;

  /// No description provided for @staticArp.
  ///
  /// In en, this message translates to:
  /// **'Static ARP Binding'**
  String get staticArp;

  /// No description provided for @selectDevice.
  ///
  /// In en, this message translates to:
  /// **'Select Device'**
  String get selectDevice;

  /// No description provided for @thisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get thisDevice;

  /// No description provided for @scheduleDays.
  ///
  /// In en, this message translates to:
  /// **'Schedule Days'**
  String get scheduleDays;

  /// No description provided for @weekdayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get weekdayMon;

  /// No description provided for @weekdayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get weekdayTue;

  /// No description provided for @weekdayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get weekdayWed;

  /// No description provided for @weekdayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get weekdayThu;

  /// No description provided for @weekdayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get weekdayFri;

  /// No description provided for @weekdaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get weekdaySat;

  /// No description provided for @weekdaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get weekdaySun;

  /// No description provided for @maxSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Max Speed (KB/s)'**
  String get maxSpeedLabel;

  /// No description provided for @confirmPortChange.
  ///
  /// In en, this message translates to:
  /// **'Apply this port change?'**
  String get confirmPortChange;

  /// No description provided for @httpProtocol.
  ///
  /// In en, this message translates to:
  /// **'Protocol'**
  String get httpProtocol;

  /// No description provided for @deviceLocked.
  ///
  /// In en, this message translates to:
  /// **'Reserved by DHCP'**
  String get deviceLocked;

  /// No description provided for @clearAllRules.
  ///
  /// In en, this message translates to:
  /// **'Clear All Rules'**
  String get clearAllRules;

  /// No description provided for @dmzSettings.
  ///
  /// In en, this message translates to:
  /// **'DMZ Settings'**
  String get dmzSettings;

  /// No description provided for @remoteWebPort.
  ///
  /// In en, this message translates to:
  /// **'Remote Web Port'**
  String get remoteWebPort;

  /// No description provided for @upnpSettings.
  ///
  /// In en, this message translates to:
  /// **'UPnP Settings'**
  String get upnpSettings;

  /// No description provided for @ddosProtection.
  ///
  /// In en, this message translates to:
  /// **'DDoS Protection'**
  String get ddosProtection;

  /// No description provided for @simpleAccess.
  ///
  /// In en, this message translates to:
  /// **'Simple Access Control'**
  String get simpleAccess;

  /// No description provided for @parentControl.
  ///
  /// In en, this message translates to:
  /// **'Parental Control'**
  String get parentControl;

  /// No description provided for @portForwarding.
  ///
  /// In en, this message translates to:
  /// **'Port Forwarding'**
  String get portForwarding;

  /// No description provided for @ipPortFilter.
  ///
  /// In en, this message translates to:
  /// **'IP/Port Filter'**
  String get ipPortFilter;

  /// No description provided for @portFilter.
  ///
  /// In en, this message translates to:
  /// **'Port Filter'**
  String get portFilter;

  /// No description provided for @urlFilter.
  ///
  /// In en, this message translates to:
  /// **'URL Filter'**
  String get urlFilter;

  /// No description provided for @ipMacBindingFw.
  ///
  /// In en, this message translates to:
  /// **'IP-MAC Binding'**
  String get ipMacBindingFw;

  /// No description provided for @speedLimitSettings.
  ///
  /// In en, this message translates to:
  /// **'Speed Limit'**
  String get speedLimitSettings;

  /// No description provided for @gameTrafficSettings.
  ///
  /// In en, this message translates to:
  /// **'Game Traffic Acceleration'**
  String get gameTrafficSettings;

  /// No description provided for @defaultPolicy.
  ///
  /// In en, this message translates to:
  /// **'Default Policy'**
  String get defaultPolicy;

  /// No description provided for @acceptAllLabel.
  ///
  /// In en, this message translates to:
  /// **'Allow All (Default Accept)'**
  String get acceptAllLabel;

  /// No description provided for @denyAllLabel.
  ///
  /// In en, this message translates to:
  /// **'Deny All (Default Deny)'**
  String get denyAllLabel;

  /// No description provided for @systemPortConflict.
  ///
  /// In en, this message translates to:
  /// **'Port is used by system services'**
  String get systemPortConflict;

  /// No description provided for @mappingIp.
  ///
  /// In en, this message translates to:
  /// **'Mapping IP'**
  String get mappingIp;

  /// No description provided for @mappingPort.
  ///
  /// In en, this message translates to:
  /// **'Mapping Port'**
  String get mappingPort;

  /// No description provided for @smsSettings.
  ///
  /// In en, this message translates to:
  /// **'SMS Settings'**
  String get smsSettings;

  /// No description provided for @smsFunctionSwitch.
  ///
  /// In en, this message translates to:
  /// **'SMS Function'**
  String get smsFunctionSwitch;

  /// No description provided for @smsCenterNumber.
  ///
  /// In en, this message translates to:
  /// **'SMS Center Number'**
  String get smsCenterNumber;

  /// No description provided for @smsMaxSize.
  ///
  /// In en, this message translates to:
  /// **'Max Size'**
  String get smsMaxSize;

  /// No description provided for @redirectPhone.
  ///
  /// In en, this message translates to:
  /// **'Redirect Phone'**
  String get redirectPhone;

  /// No description provided for @phoneBook.
  ///
  /// In en, this message translates to:
  /// **'Phone Book'**
  String get phoneBook;

  /// No description provided for @addContact.
  ///
  /// In en, this message translates to:
  /// **'Add Contact'**
  String get addContact;

  /// No description provided for @contactName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get contactName;

  /// No description provided for @groupCommon.
  ///
  /// In en, this message translates to:
  /// **'Common'**
  String get groupCommon;

  /// No description provided for @groupFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get groupFamily;

  /// No description provided for @groupFriend.
  ///
  /// In en, this message translates to:
  /// **'Friend'**
  String get groupFriend;

  /// No description provided for @groupColleague.
  ///
  /// In en, this message translates to:
  /// **'Colleague'**
  String get groupColleague;

  /// No description provided for @storageDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get storageDevice;

  /// No description provided for @storageSim.
  ///
  /// In en, this message translates to:
  /// **'SIM Card'**
  String get storageSim;

  /// No description provided for @smsSettingUpdated.
  ///
  /// In en, this message translates to:
  /// **'SMS settings updated'**
  String get smsSettingUpdated;

  /// No description provided for @phoneBookUpdated.
  ///
  /// In en, this message translates to:
  /// **'Phone book updated'**
  String get phoneBookUpdated;

  /// No description provided for @contactDeleted.
  ///
  /// In en, this message translates to:
  /// **'Contact deleted'**
  String get contactDeleted;

  /// No description provided for @homeNumber.
  ///
  /// In en, this message translates to:
  /// **'Home Number'**
  String get homeNumber;

  /// No description provided for @officeNumber.
  ///
  /// In en, this message translates to:
  /// **'Office Number'**
  String get officeNumber;

  /// No description provided for @mobileNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumberLabel;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @simPinSettings.
  ///
  /// In en, this message translates to:
  /// **'SIM PIN Settings'**
  String get simPinSettings;

  /// No description provided for @pinLockedLabel.
  ///
  /// In en, this message translates to:
  /// **'PIN Locked'**
  String get pinLockedLabel;

  /// No description provided for @pukLockedLabel.
  ///
  /// In en, this message translates to:
  /// **'PUK Locked'**
  String get pukLockedLabel;

  /// No description provided for @pinAttemptsLeft.
  ///
  /// In en, this message translates to:
  /// **'PIN Attempts Left'**
  String get pinAttemptsLeft;

  /// No description provided for @pukAttemptsLeft.
  ///
  /// In en, this message translates to:
  /// **'PUK Attempts Left'**
  String get pukAttemptsLeft;

  /// No description provided for @disablePin.
  ///
  /// In en, this message translates to:
  /// **'Disable PIN'**
  String get disablePin;

  /// No description provided for @enablePin.
  ///
  /// In en, this message translates to:
  /// **'Enable PIN'**
  String get enablePin;

  /// No description provided for @changePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get changePin;

  /// No description provided for @currentPin.
  ///
  /// In en, this message translates to:
  /// **'Current PIN'**
  String get currentPin;

  /// No description provided for @newPinLabel.
  ///
  /// In en, this message translates to:
  /// **'New PIN'**
  String get newPinLabel;

  /// No description provided for @confirmNewPin.
  ///
  /// In en, this message translates to:
  /// **'Confirm New PIN'**
  String get confirmNewPin;

  /// No description provided for @pukCode.
  ///
  /// In en, this message translates to:
  /// **'PUK Code'**
  String get pukCode;

  /// No description provided for @pukUnlock.
  ///
  /// In en, this message translates to:
  /// **'PUK Unlock'**
  String get pukUnlock;

  /// No description provided for @networkUnlock.
  ///
  /// In en, this message translates to:
  /// **'Network Unlock (NCK)'**
  String get networkUnlock;

  /// No description provided for @unlockCode.
  ///
  /// In en, this message translates to:
  /// **'Unlock Code'**
  String get unlockCode;

  /// No description provided for @remainAttempts.
  ///
  /// In en, this message translates to:
  /// **'Remaining Attempts'**
  String get remainAttempts;

  /// No description provided for @featureEnabled.
  ///
  /// In en, this message translates to:
  /// **'Feature Enabled'**
  String get featureEnabled;

  /// No description provided for @plmnScan.
  ///
  /// In en, this message translates to:
  /// **'PLMN Scan'**
  String get plmnScan;

  /// No description provided for @scanNetworks.
  ///
  /// In en, this message translates to:
  /// **'Scan Networks'**
  String get scanNetworks;

  /// No description provided for @selectNetwork.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectNetwork;

  /// No description provided for @plmnAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get plmnAvailable;

  /// No description provided for @plmnCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get plmnCurrent;

  /// No description provided for @plmnUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get plmnUnavailable;

  /// No description provided for @plmnLock.
  ///
  /// In en, this message translates to:
  /// **'PLMN Lock'**
  String get plmnLock;

  /// No description provided for @addPlmn.
  ///
  /// In en, this message translates to:
  /// **'Add PLMN'**
  String get addPlmn;

  /// No description provided for @rescanNetwork.
  ///
  /// In en, this message translates to:
  /// **'Rescan Network'**
  String get rescanNetwork;

  /// No description provided for @remainingFlow.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remainingFlow;

  /// No description provided for @startDateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Billing day must be between 1 and 28'**
  String get startDateInvalid;

  /// No description provided for @priorityMobile.
  ///
  /// In en, this message translates to:
  /// **'Priority: Mobile'**
  String get priorityMobile;

  /// No description provided for @priorityWAN.
  ///
  /// In en, this message translates to:
  /// **'Priority: Wired WAN'**
  String get priorityWAN;

  /// No description provided for @routerBinding.
  ///
  /// In en, this message translates to:
  /// **'Router Binding'**
  String get routerBinding;

  /// No description provided for @wlanWanMode.
  ///
  /// In en, this message translates to:
  /// **'WLAN WAN Settings'**
  String get wlanWanMode;

  /// No description provided for @encryption.
  ///
  /// In en, this message translates to:
  /// **'Encryption'**
  String get encryption;

  /// No description provided for @priorityStrategy.
  ///
  /// In en, this message translates to:
  /// **'Priority Strategy'**
  String get priorityStrategy;

  /// No description provided for @interface.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get interface;

  /// No description provided for @rssi.
  ///
  /// In en, this message translates to:
  /// **'RSSI'**
  String get rssi;

  /// No description provided for @rsrq.
  ///
  /// In en, this message translates to:
  /// **'RSRQ'**
  String get rsrq;

  /// No description provided for @sinr.
  ///
  /// In en, this message translates to:
  /// **'SINR'**
  String get sinr;

  /// No description provided for @pci.
  ///
  /// In en, this message translates to:
  /// **'PCI'**
  String get pci;

  /// No description provided for @freq.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get freq;

  /// No description provided for @cellId.
  ///
  /// In en, this message translates to:
  /// **'Cell ID'**
  String get cellId;

  /// No description provided for @dhcpClients.
  ///
  /// In en, this message translates to:
  /// **'DHCP Clients'**
  String get dhcpClients;

  /// No description provided for @normal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get normal;

  /// No description provided for @abnormal.
  ///
  /// In en, this message translates to:
  /// **'Abnormal'**
  String get abnormal;

  /// No description provided for @mountInfo.
  ///
  /// In en, this message translates to:
  /// **'Mount Info'**
  String get mountInfo;

  /// No description provided for @linkDetectIntervalInvalid.
  ///
  /// In en, this message translates to:
  /// **'Detection interval must be between 1 and 1800 seconds'**
  String get linkDetectIntervalInvalid;

  /// No description provided for @apnName.
  ///
  /// In en, this message translates to:
  /// **'APN Name'**
  String get apnName;

  /// No description provided for @apnMTU.
  ///
  /// In en, this message translates to:
  /// **'MTU'**
  String get apnMTU;

  /// No description provided for @apnNat.
  ///
  /// In en, this message translates to:
  /// **'NAT'**
  String get apnNat;

  /// No description provided for @apnNatName.
  ///
  /// In en, this message translates to:
  /// **'NAT Name'**
  String get apnNatName;

  /// No description provided for @selectType.
  ///
  /// In en, this message translates to:
  /// **'Select Type'**
  String get selectType;

  /// No description provided for @authType.
  ///
  /// In en, this message translates to:
  /// **'Auth Type'**
  String get authType;

  /// No description provided for @pppType.
  ///
  /// In en, this message translates to:
  /// **'PPP Type'**
  String get pppType;

  /// No description provided for @plmnScanned.
  ///
  /// In en, this message translates to:
  /// **'Networks scanned'**
  String get plmnScanned;

  /// No description provided for @plmnLockUpdated.
  ///
  /// In en, this message translates to:
  /// **'PLMN lock updated'**
  String get plmnLockUpdated;

  /// No description provided for @simPinDone.
  ///
  /// In en, this message translates to:
  /// **'SIM PIN operation done'**
  String get simPinDone;

  /// No description provided for @unlockDone.
  ///
  /// In en, this message translates to:
  /// **'Unlock code sent'**
  String get unlockDone;

  /// No description provided for @rescanDone.
  ///
  /// In en, this message translates to:
  /// **'Network rescan started'**
  String get rescanDone;

  /// No description provided for @pinWarning.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN attempts may lock the SIM card.'**
  String get pinWarning;

  /// No description provided for @enterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN'**
  String get enterPin;

  /// No description provided for @advanceSettings.
  ///
  /// In en, this message translates to:
  /// **'Advance Settings'**
  String get advanceSettings;

  /// No description provided for @displaySolution.
  ///
  /// In en, this message translates to:
  /// **'Display Solution'**
  String get displaySolution;

  /// No description provided for @ueConfig.
  ///
  /// In en, this message translates to:
  /// **'UE Config'**
  String get ueConfig;

  /// No description provided for @rsrpThreshold.
  ///
  /// In en, this message translates to:
  /// **'NR RSRP Threshold'**
  String get rsrpThreshold;

  /// No description provided for @warmControl.
  ///
  /// In en, this message translates to:
  /// **'Warm Control'**
  String get warmControl;

  /// No description provided for @warmOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get warmOff;

  /// No description provided for @warmManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get warmManual;

  /// No description provided for @warmAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get warmAuto;

  /// No description provided for @warmThreshold.
  ///
  /// In en, this message translates to:
  /// **'Temperature Threshold (50-90)'**
  String get warmThreshold;

  /// No description provided for @sliceSettings.
  ///
  /// In en, this message translates to:
  /// **'Network Slicing'**
  String get sliceSettings;

  /// No description provided for @portLabel.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get portLabel;

  /// No description provided for @protocolIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Protocol ID'**
  String get protocolIdLabel;

  /// No description provided for @sliceDnn.
  ///
  /// In en, this message translates to:
  /// **'DNN'**
  String get sliceDnn;

  /// No description provided for @sliceAppId.
  ///
  /// In en, this message translates to:
  /// **'App ID'**
  String get sliceAppId;

  /// No description provided for @sliceFqdn.
  ///
  /// In en, this message translates to:
  /// **'FQDN'**
  String get sliceFqdn;

  /// No description provided for @sliceOneRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter at least one of DNN, App ID or FQDN'**
  String get sliceOneRequired;

  /// No description provided for @meshSettings.
  ///
  /// In en, this message translates to:
  /// **'Mesh'**
  String get meshSettings;

  /// No description provided for @meshRole.
  ///
  /// In en, this message translates to:
  /// **'Mesh Role'**
  String get meshRole;

  /// No description provided for @meshAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get meshAuto;

  /// No description provided for @meshController.
  ///
  /// In en, this message translates to:
  /// **'Controller'**
  String get meshController;

  /// No description provided for @meshAgent.
  ///
  /// In en, this message translates to:
  /// **'Agent'**
  String get meshAgent;

  /// No description provided for @meshCurMode.
  ///
  /// In en, this message translates to:
  /// **'Current Mode'**
  String get meshCurMode;

  /// No description provided for @meshInit.
  ///
  /// In en, this message translates to:
  /// **'Initializing'**
  String get meshInit;

  /// No description provided for @meshControllerMode.
  ///
  /// In en, this message translates to:
  /// **'Controller'**
  String get meshControllerMode;

  /// No description provided for @meshAgentMode.
  ///
  /// In en, this message translates to:
  /// **'Agent'**
  String get meshAgentMode;

  /// No description provided for @esimTitle.
  ///
  /// In en, this message translates to:
  /// **'eSIM Management'**
  String get esimTitle;

  /// No description provided for @esimDone.
  ///
  /// In en, this message translates to:
  /// **'eSIM operation completed'**
  String get esimDone;

  /// No description provided for @esimStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'eSIM Status'**
  String get esimStatusLabel;

  /// No description provided for @esimProfileYes.
  ///
  /// In en, this message translates to:
  /// **'Profile Active'**
  String get esimProfileYes;

  /// No description provided for @esimProfileNo.
  ///
  /// In en, this message translates to:
  /// **'Profile Inactive'**
  String get esimProfileNo;

  /// No description provided for @esimEmpty.
  ///
  /// In en, this message translates to:
  /// **'No eSIM Profile'**
  String get esimEmpty;

  /// No description provided for @resetEsim.
  ///
  /// In en, this message translates to:
  /// **'Reset eSIM'**
  String get resetEsim;

  /// No description provided for @downloadEsim.
  ///
  /// In en, this message translates to:
  /// **'Download eSIM'**
  String get downloadEsim;

  /// No description provided for @esimUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'eSIM URL'**
  String get esimUrlLabel;

  /// No description provided for @esimIccid.
  ///
  /// In en, this message translates to:
  /// **'ICCID'**
  String get esimIccid;

  /// No description provided for @esimEidLabel.
  ///
  /// In en, this message translates to:
  /// **'EID'**
  String get esimEidLabel;

  /// No description provided for @esimSdk.
  ///
  /// In en, this message translates to:
  /// **'SDK Version'**
  String get esimSdk;

  /// No description provided for @antennaDirection.
  ///
  /// In en, this message translates to:
  /// **'Antenna Direction'**
  String get antennaDirection;

  /// No description provided for @antennaAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get antennaAuto;

  /// No description provided for @antennaAll.
  ///
  /// In en, this message translates to:
  /// **'All Directions'**
  String get antennaAll;

  /// No description provided for @antennaFront.
  ///
  /// In en, this message translates to:
  /// **'Front'**
  String get antennaFront;

  /// No description provided for @antennaBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get antennaBack;

  /// No description provided for @antennaCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get antennaCurrent;

  /// No description provided for @pciLockMode.
  ///
  /// In en, this message translates to:
  /// **'Lock Mode'**
  String get pciLockMode;

  /// No description provided for @pciModeEcgi.
  ///
  /// In en, this message translates to:
  /// **'ECGI Lock'**
  String get pciModeEcgi;

  /// No description provided for @pciModeEci.
  ///
  /// In en, this message translates to:
  /// **'ECI Lock'**
  String get pciModeEci;

  /// No description provided for @pciAutoLock.
  ///
  /// In en, this message translates to:
  /// **'Auto Lock'**
  String get pciAutoLock;

  /// No description provided for @pciManualLock.
  ///
  /// In en, this message translates to:
  /// **'Manual Lockout'**
  String get pciManualLock;

  /// No description provided for @pciOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get pciOff;

  /// No description provided for @whiteListTitle.
  ///
  /// In en, this message translates to:
  /// **'White List'**
  String get whiteListTitle;

  /// No description provided for @whiteListEntry.
  ///
  /// In en, this message translates to:
  /// **'White list entry'**
  String get whiteListEntry;

  /// No description provided for @vpnOnlyOneActive.
  ///
  /// In en, this message translates to:
  /// **'Another VPN tunnel is already active'**
  String get vpnOnlyOneActive;

  /// No description provided for @sleepSettings.
  ///
  /// In en, this message translates to:
  /// **'Sleep Settings'**
  String get sleepSettings;

  /// No description provided for @snmpSettings.
  ///
  /// In en, this message translates to:
  /// **'SNMP Settings'**
  String get snmpSettings;

  /// No description provided for @tr069Settings.
  ///
  /// In en, this message translates to:
  /// **'TR-069 Settings'**
  String get tr069Settings;

  /// No description provided for @tr369Settings.
  ///
  /// In en, this message translates to:
  /// **'TR-369 Settings'**
  String get tr369Settings;

  /// No description provided for @portalSettings.
  ///
  /// In en, this message translates to:
  /// **'Portal Settings'**
  String get portalSettings;

  /// No description provided for @onenetSettings.
  ///
  /// In en, this message translates to:
  /// **'OneNET Settings'**
  String get onenetSettings;

  /// No description provided for @dmPlatformSettings.
  ///
  /// In en, this message translates to:
  /// **'DM Platform'**
  String get dmPlatformSettings;

  /// No description provided for @telecomDmSettings.
  ///
  /// In en, this message translates to:
  /// **'Telecom DM'**
  String get telecomDmSettings;

  /// No description provided for @linkDmSettings.
  ///
  /// In en, this message translates to:
  /// **'Link DM'**
  String get linkDmSettings;

  /// No description provided for @mqttSettings.
  ///
  /// In en, this message translates to:
  /// **'MQTT Settings'**
  String get mqttSettings;

  /// No description provided for @ipPassthroughSettings.
  ///
  /// In en, this message translates to:
  /// **'IP Passthrough'**
  String get ipPassthroughSettings;

  /// No description provided for @multiIpPassthroughSettings.
  ///
  /// In en, this message translates to:
  /// **'Multi IP Passthrough'**
  String get multiIpPassthroughSettings;

  /// No description provided for @ddnsSettings.
  ///
  /// In en, this message translates to:
  /// **'DDNS Settings'**
  String get ddnsSettings;

  /// No description provided for @sipAlgSettings.
  ///
  /// In en, this message translates to:
  /// **'SIP ALG Settings'**
  String get sipAlgSettings;

  /// No description provided for @pciLockSettings.
  ///
  /// In en, this message translates to:
  /// **'PCI / ECGI Lock'**
  String get pciLockSettings;

  /// No description provided for @antennaStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Antenna Status'**
  String get antennaStatusTitle;

  /// No description provided for @vpnGenericSettings.
  ///
  /// In en, this message translates to:
  /// **'VPN Settings'**
  String get vpnGenericSettings;

  /// No description provided for @l2tpv3Settings.
  ///
  /// In en, this message translates to:
  /// **'L2TPv3 Settings'**
  String get l2tpv3Settings;

  /// No description provided for @greSettings.
  ///
  /// In en, this message translates to:
  /// **'GRE Settings'**
  String get greSettings;

  /// No description provided for @ipsecSettings.
  ///
  /// In en, this message translates to:
  /// **'IPSec Settings'**
  String get ipsecSettings;

  /// No description provided for @ipsecStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'IPSec Status'**
  String get ipsecStatusTitle;

  /// No description provided for @vxlanSettings.
  ///
  /// In en, this message translates to:
  /// **'VXLAN Settings'**
  String get vxlanSettings;

  /// No description provided for @voiceBasicSettings.
  ///
  /// In en, this message translates to:
  /// **'Voice Basic Settings'**
  String get voiceBasicSettings;

  /// No description provided for @voiceAdvanceSettings.
  ///
  /// In en, this message translates to:
  /// **'Voice Advance Settings'**
  String get voiceAdvanceSettings;

  /// No description provided for @voipAdvanceSettings.
  ///
  /// In en, this message translates to:
  /// **'VoIP Advance Settings'**
  String get voipAdvanceSettings;

  /// No description provided for @pciScanTitle.
  ///
  /// In en, this message translates to:
  /// **'PCI Scan'**
  String get pciScanTitle;

  /// No description provided for @scanPci.
  ///
  /// In en, this message translates to:
  /// **'Scan PCI'**
  String get scanPci;

  /// No description provided for @addToLockList.
  ///
  /// In en, this message translates to:
  /// **'Add to Lock List'**
  String get addToLockList;

  /// No description provided for @sleepNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get sleepNever;

  /// No description provided for @minutesUnit.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesUnit;

  /// No description provided for @hoursUnit.
  ///
  /// In en, this message translates to:
  /// **'hour'**
  String get hoursUnit;

  /// No description provided for @customLabel.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get customLabel;

  /// No description provided for @ipPassWarning.
  ///
  /// In en, this message translates to:
  /// **'Enabling IP passthrough changes WAN behavior and may disconnect internet access.'**
  String get ipPassWarning;

  /// No description provided for @pciScanned.
  ///
  /// In en, this message translates to:
  /// **'PCI scan done'**
  String get pciScanned;

  /// No description provided for @securitySettings.
  ///
  /// In en, this message translates to:
  /// **'Security Settings'**
  String get securitySettings;

  /// No description provided for @changePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordTitle;

  /// No description provided for @changeUsernameTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Username'**
  String get changeUsernameTitle;

  /// No description provided for @oldPassword.
  ///
  /// In en, this message translates to:
  /// **'Old Password'**
  String get oldPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @oldUsername.
  ///
  /// In en, this message translates to:
  /// **'Old Username'**
  String get oldUsername;

  /// No description provided for @newUsername.
  ///
  /// In en, this message translates to:
  /// **'New Username'**
  String get newUsername;

  /// No description provided for @confirmUsername.
  ///
  /// In en, this message translates to:
  /// **'Confirm Username'**
  String get confirmUsername;

  /// No description provided for @dateTimeSettings.
  ///
  /// In en, this message translates to:
  /// **'Date & Time'**
  String get dateTimeSettings;

  /// No description provided for @syncClientTime.
  ///
  /// In en, this message translates to:
  /// **'Sync with This Device'**
  String get syncClientTime;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @timezone.
  ///
  /// In en, this message translates to:
  /// **'Timezone'**
  String get timezone;

  /// No description provided for @ntpSwitch.
  ///
  /// In en, this message translates to:
  /// **'NTP Switch'**
  String get ntpSwitch;

  /// No description provided for @ntpServer.
  ///
  /// In en, this message translates to:
  /// **'NTP Server'**
  String get ntpServer;

  /// No description provided for @systemTime.
  ///
  /// In en, this message translates to:
  /// **'System Time'**
  String get systemTime;

  /// No description provided for @dstSettings.
  ///
  /// In en, this message translates to:
  /// **'Daylight Saving Time'**
  String get dstSettings;

  /// No description provided for @systemServices.
  ///
  /// In en, this message translates to:
  /// **'System Services'**
  String get systemServices;

  /// No description provided for @adbSwitch.
  ///
  /// In en, this message translates to:
  /// **'ADB'**
  String get adbSwitch;

  /// No description provided for @modemLogSwitch.
  ///
  /// In en, this message translates to:
  /// **'Modem Log'**
  String get modemLogSwitch;

  /// No description provided for @telnetService.
  ///
  /// In en, this message translates to:
  /// **'Telnet Service'**
  String get telnetService;

  /// No description provided for @sshService.
  ///
  /// In en, this message translates to:
  /// **'SSH'**
  String get sshService;

  /// No description provided for @commLogBackup.
  ///
  /// In en, this message translates to:
  /// **'Comm Log Backup'**
  String get commLogBackup;

  /// No description provided for @unormalReboot.
  ///
  /// In en, this message translates to:
  /// **'Unexpected Reboot Protection'**
  String get unormalReboot;

  /// No description provided for @tr069LogSwitch.
  ///
  /// In en, this message translates to:
  /// **'TR-069 Log'**
  String get tr069LogSwitch;

  /// No description provided for @sfpIpa.
  ///
  /// In en, this message translates to:
  /// **'SFP IPA Mode'**
  String get sfpIpa;

  /// No description provided for @lightsOut.
  ///
  /// In en, this message translates to:
  /// **'LED Lights-Out Schedule'**
  String get lightsOut;

  /// No description provided for @wifiSchedule.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Schedule'**
  String get wifiSchedule;

  /// No description provided for @scheduledRestart.
  ///
  /// In en, this message translates to:
  /// **'Scheduled Restart'**
  String get scheduledRestart;

  /// No description provided for @systemLog.
  ///
  /// In en, this message translates to:
  /// **'System Log'**
  String get systemLog;

  /// No description provided for @refreshLog.
  ///
  /// In en, this message translates to:
  /// **'Refresh Log'**
  String get refreshLog;

  /// No description provided for @logSettings.
  ///
  /// In en, this message translates to:
  /// **'Log Settings'**
  String get logSettings;

  /// No description provided for @logGradeDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get logGradeDefault;

  /// No description provided for @logGradeError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get logGradeError;

  /// No description provided for @logGradeWarn.
  ///
  /// In en, this message translates to:
  /// **'Warn'**
  String get logGradeWarn;

  /// No description provided for @logGradeDebug.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get logGradeDebug;

  /// No description provided for @logGradeInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get logGradeInfo;

  /// No description provided for @clearLog.
  ///
  /// In en, this message translates to:
  /// **'Clear Log'**
  String get clearLog;

  /// No description provided for @exportLogFile.
  ///
  /// In en, this message translates to:
  /// **'Export Log File'**
  String get exportLogFile;

  /// No description provided for @exportHwLog.
  ///
  /// In en, this message translates to:
  /// **'Export HW Security Log'**
  String get exportHwLog;

  /// No description provided for @exportedTo.
  ///
  /// In en, this message translates to:
  /// **'Exported to'**
  String get exportedTo;

  /// No description provided for @pingCycle.
  ///
  /// In en, this message translates to:
  /// **'Continuous (cycle)'**
  String get pingCycle;

  /// No description provided for @clearResult.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearResult;

  /// No description provided for @detectUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get detectUpgrade;

  /// No description provided for @upgradeNow.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Now'**
  String get upgradeNow;

  /// No description provided for @detectionDone.
  ///
  /// In en, this message translates to:
  /// **'Detection done'**
  String get detectionDone;

  /// No description provided for @upgradeDone.
  ///
  /// In en, this message translates to:
  /// **'Upgrade completed'**
  String get upgradeDone;

  /// No description provided for @downloadingLabel.
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get downloadingLabel;

  /// No description provided for @upgradingLabel.
  ///
  /// In en, this message translates to:
  /// **'Upgrading...'**
  String get upgradingLabel;

  /// No description provided for @firmwareUpload.
  ///
  /// In en, this message translates to:
  /// **'Local Firmware Update'**
  String get firmwareUpload;

  /// No description provided for @uploadLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get uploadLabel;

  /// No description provided for @selectFile.
  ///
  /// In en, this message translates to:
  /// **'Select File'**
  String get selectFile;

  /// No description provided for @configUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Config File Update'**
  String get configUpdateTitle;

  /// No description provided for @configExportImport.
  ///
  /// In en, this message translates to:
  /// **'Config Export / Import'**
  String get configExportImport;

  /// No description provided for @exportConfig.
  ///
  /// In en, this message translates to:
  /// **'Export Config'**
  String get exportConfig;

  /// No description provided for @importConfig.
  ///
  /// In en, this message translates to:
  /// **'Import Config'**
  String get importConfig;

  /// No description provided for @sfpClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get sfpClose;

  /// No description provided for @sfpOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get sfpOpen;

  /// No description provided for @sfpIpaOpen.
  ///
  /// In en, this message translates to:
  /// **'IPA Mode'**
  String get sfpIpaOpen;

  /// No description provided for @outputUsb.
  ///
  /// In en, this message translates to:
  /// **'USB'**
  String get outputUsb;

  /// No description provided for @outputEthernet.
  ///
  /// In en, this message translates to:
  /// **'Ethernet'**
  String get outputEthernet;

  /// No description provided for @daylightSavingTime.
  ///
  /// In en, this message translates to:
  /// **'Daylight Saving Time'**
  String get daylightSavingTime;

  /// No description provided for @dstSwitchLabel.
  ///
  /// In en, this message translates to:
  /// **'DST Switch'**
  String get dstSwitchLabel;

  /// No description provided for @dstStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get dstStartLabel;

  /// No description provided for @dstEndLabel.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get dstEndLabel;

  /// No description provided for @restoreRebootConfirm.
  ///
  /// In en, this message translates to:
  /// **'Device will reboot now to apply factory settings. Reboot?'**
  String get restoreRebootConfirm;

  /// No description provided for @logGrade.
  ///
  /// In en, this message translates to:
  /// **'Log Grade'**
  String get logGrade;

  /// No description provided for @logSizeKb.
  ///
  /// In en, this message translates to:
  /// **'Log Size (KB)'**
  String get logSizeKb;

  /// No description provided for @networkTools.
  ///
  /// In en, this message translates to:
  /// **'Network Tools'**
  String get networkTools;

  /// No description provided for @pingTool.
  ///
  /// In en, this message translates to:
  /// **'Ping'**
  String get pingTool;

  /// No description provided for @traceTool.
  ///
  /// In en, this message translates to:
  /// **'Traceroute'**
  String get traceTool;

  /// No description provided for @tcpdumpTool.
  ///
  /// In en, this message translates to:
  /// **'Tcpdump'**
  String get tcpdumpTool;

  /// No description provided for @remoteCapture.
  ///
  /// In en, this message translates to:
  /// **'Remote Packet Capture'**
  String get remoteCapture;

  /// No description provided for @pingHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get pingHost;

  /// No description provided for @pingTimes.
  ///
  /// In en, this message translates to:
  /// **'Ping Count'**
  String get pingTimes;

  /// No description provided for @runTool.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get runTool;

  /// No description provided for @stopTool.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopTool;

  /// No description provided for @getStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get getStatus;

  /// No description provided for @selfCheck.
  ///
  /// In en, this message translates to:
  /// **'Device Self-Check'**
  String get selfCheck;

  /// No description provided for @runSelfCheck.
  ///
  /// In en, this message translates to:
  /// **'Run Self-Check'**
  String get runSelfCheck;

  /// No description provided for @upgradeSettings.
  ///
  /// In en, this message translates to:
  /// **'Upgrade Settings'**
  String get upgradeSettings;

  /// No description provided for @autoUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Auto Upgrade'**
  String get autoUpgrade;

  /// No description provided for @latestVersion.
  ///
  /// In en, this message translates to:
  /// **'Latest Version'**
  String get latestVersion;

  /// No description provided for @fotaSettings.
  ///
  /// In en, this message translates to:
  /// **'FOTA Settings'**
  String get fotaSettings;

  /// No description provided for @calibration.
  ///
  /// In en, this message translates to:
  /// **'Calibration'**
  String get calibration;

  /// No description provided for @restoreFactory.
  ///
  /// In en, this message translates to:
  /// **'Restore Factory Settings'**
  String get restoreFactory;

  /// No description provided for @restoreWarning.
  ///
  /// In en, this message translates to:
  /// **'This will erase all settings and reboot the device. Continue?'**
  String get restoreWarning;

  /// No description provided for @passwordChangedMsg.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Please log in again.'**
  String get passwordChangedMsg;

  /// No description provided for @factoryResetMsg.
  ///
  /// In en, this message translates to:
  /// **'Factory reset started. Please log in again.'**
  String get factoryResetMsg;

  /// No description provided for @restartWeek.
  ///
  /// In en, this message translates to:
  /// **'Restart Week (CSV)'**
  String get restartWeek;

  /// No description provided for @startTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Time'**
  String get startTimeLabel;

  /// No description provided for @endTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'End Time'**
  String get endTimeLabel;

  /// No description provided for @restartTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Restart Time'**
  String get restartTimeLabel;

  /// No description provided for @multiApn.
  ///
  /// In en, this message translates to:
  /// **'Multi-APN'**
  String get multiApn;

  /// No description provided for @apnProfileName.
  ///
  /// In en, this message translates to:
  /// **'Profile Name'**
  String get apnProfileName;

  /// No description provided for @moveToMulti.
  ///
  /// In en, this message translates to:
  /// **'Move to Multi-APN'**
  String get moveToMulti;

  /// No description provided for @pppUsername.
  ///
  /// In en, this message translates to:
  /// **'PPP Username'**
  String get pppUsername;

  /// No description provided for @pppPassword.
  ///
  /// In en, this message translates to:
  /// **'PPP Password'**
  String get pppPassword;

  /// No description provided for @viewPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get viewPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @uptime.
  ///
  /// In en, this message translates to:
  /// **'Uptime'**
  String get uptime;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @statusScreen.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusScreen;

  /// No description provided for @dhcpSettings.
  ///
  /// In en, this message translates to:
  /// **'DHCP Settings'**
  String get dhcpSettings;

  /// No description provided for @generalSettings.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get generalSettings;

  /// No description provided for @protectionSettings.
  ///
  /// In en, this message translates to:
  /// **'Protection'**
  String get protectionSettings;

  /// No description provided for @filtersSettings.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filtersSettings;

  /// No description provided for @bindingSpeedSettings.
  ///
  /// In en, this message translates to:
  /// **'Binding & Speed'**
  String get bindingSpeedSettings;

  /// No description provided for @managementSettings.
  ///
  /// In en, this message translates to:
  /// **'Management'**
  String get managementSettings;

  /// No description provided for @platformSettings.
  ///
  /// In en, this message translates to:
  /// **'Platforms'**
  String get platformSettings;

  /// No description provided for @ddnsAlgLock.
  ///
  /// In en, this message translates to:
  /// **'DDNS, ALG & PCI Lock'**
  String get ddnsAlgLock;

  /// No description provided for @vpnGroup.
  ///
  /// In en, this message translates to:
  /// **'VPN'**
  String get vpnGroup;

  /// No description provided for @voiceGroup.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get voiceGroup;

  /// No description provided for @intelligentSettings.
  ///
  /// In en, this message translates to:
  /// **'Intelligent'**
  String get intelligentSettings;

  /// No description provided for @logsGroup.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get logsGroup;

  /// No description provided for @mobileApnSettings.
  ///
  /// In en, this message translates to:
  /// **'Mobile & APN'**
  String get mobileApnSettings;

  /// No description provided for @selectBandRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select at least one band'**
  String get selectBandRequired;

  /// No description provided for @draftReady.
  ///
  /// In en, this message translates to:
  /// **'Draft ready in the Send screen'**
  String get draftReady;

  /// No description provided for @smsInboxFull.
  ///
  /// In en, this message translates to:
  /// **'SMS inbox is full. Please delete some messages.'**
  String get smsInboxFull;

  /// No description provided for @smsOutboxFull.
  ///
  /// In en, this message translates to:
  /// **'SMS outbox is full. Please delete some messages.'**
  String get smsOutboxFull;

  /// No description provided for @deleteAllSms.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get deleteAllSms;

  /// No description provided for @deleteAllSmsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all messages?'**
  String get deleteAllSmsConfirm;

  /// No description provided for @deleteSelectedSms.
  ///
  /// In en, this message translates to:
  /// **'Delete Selected'**
  String get deleteSelectedSms;

  /// No description provided for @markSelectedRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as Read'**
  String get markSelectedRead;

  /// No description provided for @selectMessages.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectMessages;

  /// No description provided for @smsPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get smsPhoneInvalid;

  /// No description provided for @smsTooLong.
  ///
  /// In en, this message translates to:
  /// **'Message is too long'**
  String get smsTooLong;

  /// No description provided for @smsEmojiNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Emoji cannot be sent in SMS'**
  String get smsEmojiNotAllowed;

  /// No description provided for @ussdCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get ussdCancel;

  /// No description provided for @ussdEmptyNotice.
  ///
  /// In en, this message translates to:
  /// **'No USSD result received'**
  String get ussdEmptyNotice;

  /// No description provided for @ussdTimeout.
  ///
  /// In en, this message translates to:
  /// **'USSD timeout, please try again later'**
  String get ussdTimeout;

  /// No description provided for @ussdError.
  ///
  /// In en, this message translates to:
  /// **'USSD error'**
  String get ussdError;

  /// No description provided for @ussdContentInvalid.
  ///
  /// In en, this message translates to:
  /// **'USSD code may only contain digits, * and #'**
  String get ussdContentInvalid;

  /// No description provided for @ussdReplyLabel.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get ussdReplyLabel;

  /// No description provided for @smsSentOk.
  ///
  /// In en, this message translates to:
  /// **'Message sent'**
  String get smsSentOk;

  /// No description provided for @smsSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Send failed'**
  String get smsSendFailed;

  /// No description provided for @editSms.
  ///
  /// In en, this message translates to:
  /// **'Edit Message'**
  String get editSms;

  /// No description provided for @searchContacts.
  ///
  /// In en, this message translates to:
  /// **'Search contacts'**
  String get searchContacts;

  /// No description provided for @groupAll.
  ///
  /// In en, this message translates to:
  /// **'All Groups'**
  String get groupAll;

  /// No description provided for @group.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get group;

  /// No description provided for @deleteAllContactsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all contacts in this view?'**
  String get deleteAllContactsConfirm;

  /// No description provided for @inboxUnreadNum.
  ///
  /// In en, this message translates to:
  /// **'Inbox Unread'**
  String get inboxUnreadNum;

  /// No description provided for @inboxCount.
  ///
  /// In en, this message translates to:
  /// **'Inbox Count'**
  String get inboxCount;

  /// No description provided for @outboxCount.
  ///
  /// In en, this message translates to:
  /// **'Outbox Count'**
  String get outboxCount;

  /// No description provided for @draftsCount.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get draftsCount;

  /// No description provided for @storageDeviceShort.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get storageDeviceShort;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fa'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fa':
      return AppLocalizationsFa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
