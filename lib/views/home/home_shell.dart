import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/advance_api.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/firewall_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/radio_api.dart';
import 'package:zlt_x28/http/sms_api.dart';
import 'package:zlt_x28/http/system_api.dart';
import 'package:zlt_x28/http/wifi_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/session_user.dart';
import 'package:zlt_x28/views/about/about_page.dart';
import 'package:zlt_x28/views/advanced/advanced_page.dart';
import 'package:zlt_x28/views/advance/screens/advance_ddnslock_screen.dart';
import 'package:zlt_x28/views/advance/screens/advance_general_screen.dart';
import 'package:zlt_x28/views/advance/screens/advance_management_screen.dart';
import 'package:zlt_x28/views/advance/screens/advance_passthrough_screen.dart';
import 'package:zlt_x28/views/advance/screens/advance_platforms_screen.dart';
import 'package:zlt_x28/views/advance/screens/advance_voice_screen.dart';
import 'package:zlt_x28/views/advance/screens/advance_vpn_screen.dart';
import 'package:zlt_x28/views/advance/bloc/advance_bloc.dart';
import 'package:zlt_x28/views/firewall/bloc/firewall_bloc.dart';
import 'package:zlt_x28/views/firewall/screens/firewall_bindingspeed_screen.dart';
import 'package:zlt_x28/views/firewall/screens/firewall_filters_screen.dart';
import 'package:zlt_x28/views/firewall/screens/firewall_general_screen.dart';
import 'package:zlt_x28/views/firewall/screens/firewall_portforwarding_screen.dart';
import 'package:zlt_x28/views/firewall/screens/firewall_protection_screen.dart';
import 'package:zlt_x28/views/home/bloc/home_bloc.dart';
import 'package:zlt_x28/views/login/login_page.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/views/network/screens/network_broadband_screen.dart';
import 'package:zlt_x28/views/network/screens/network_dhcp_screen.dart';
import 'package:zlt_x28/views/network/screens/network_mobile_screen.dart';
import 'package:zlt_x28/views/network/screens/network_multiwan_screen.dart';
import 'package:zlt_x28/views/network/screens/network_routes_screen.dart';
import 'package:zlt_x28/views/network/screens/network_status_screen.dart';
import 'package:zlt_x28/views/network/screens/network_traffic_screen.dart';
import 'package:zlt_x28/views/network/screens/network_wanlink_screen.dart';
import 'package:zlt_x28/views/network/screens/network_wanmode_screen.dart';
import 'package:zlt_x28/views/overview/overview_page.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/views/radio/screens/radio_band_lock_screen.dart';
import 'package:zlt_x28/views/radio/screens/radio_cell_lock_screen.dart';
import 'package:zlt_x28/views/radio/screens/radio_mode_screen.dart';
import 'package:zlt_x28/views/radio/screens/radio_operator_screen.dart';
import 'package:zlt_x28/views/radio/screens/radio_plmn_screen.dart';
import 'package:zlt_x28/views/radio/screens/radio_signal_screen.dart';
import 'package:zlt_x28/views/radio/screens/radio_sim_screen.dart';
import 'package:zlt_x28/views/settings/settings_page.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/views/sms/screens/sms_inbox_screen.dart';
import 'package:zlt_x28/views/sms/screens/sms_outbox_screen.dart';
import 'package:zlt_x28/views/sms/screens/sms_phonebook_screen.dart';
import 'package:zlt_x28/views/sms/screens/sms_send_screen.dart';
import 'package:zlt_x28/views/sms/screens/sms_settings_screen.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/views/system/screens/system_danger_screen.dart';
import 'package:zlt_x28/views/system/screens/system_datetime_screen.dart';
import 'package:zlt_x28/views/system/screens/system_device_screen.dart';
import 'package:zlt_x28/views/system/screens/system_intelligent_screen.dart';
import 'package:zlt_x28/views/system/screens/system_logs_screen.dart';
import 'package:zlt_x28/views/system/screens/system_mobileapn_screen.dart';
import 'package:zlt_x28/views/system/screens/system_security_screen.dart';
import 'package:zlt_x28/views/system/screens/system_services_screen.dart';
import 'package:zlt_x28/views/system/screens/system_tools_screen.dart';
import 'package:zlt_x28/views/system/screens/system_upgrade_screen.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/views/wifi/screens/wifi_advance_screen.dart';
import 'package:zlt_x28/views/wifi/screens/wifi_macfilter_screen.dart';
import 'package:zlt_x28/views/wifi/screens/wifi_power_screen.dart';
import 'package:zlt_x28/views/wifi/screens/wifi_ssids_screen.dart';
import 'package:zlt_x28/views/wifi/screens/wifi_status_screen.dart';
import 'package:zlt_x28/views/wifi/screens/wifi_wireless5g_screen.dart';
import 'package:zlt_x28/views/wifi/screens/wifi_wireless_screen.dart';
import 'package:zlt_x28/views/wifi/screens/wifi_wps_screen.dart';

class _ScreenDef {
  const _ScreenDef({
    required this.index,
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final int index;
  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

class HomeShell extends StatelessWidget {
  const HomeShell({
    super.key,
    required this.sessionUser,
    this.onLocaleChanged,
    this.onThemeModeChanged,
  });

  final SessionUser sessionUser;
  final ValueChanged<Locale>? onLocaleChanged;
  final ValueChanged<ThemeMode>? onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeBloc>(
      create: (context) {
        return HomeBloc(session: sessionUser, sessionStorage: SessionStorage());
      },
      child: _HomeShellView(
        onLocaleChanged: onLocaleChanged,
        onThemeModeChanged: onThemeModeChanged,
      ),
    );
  }
}

class _HomeShellView extends StatefulWidget {
  const _HomeShellView({this.onLocaleChanged, this.onThemeModeChanged});

  final ValueChanged<Locale>? onLocaleChanged;
  final ValueChanged<ThemeMode>? onThemeModeChanged;

  @override
  State<_HomeShellView> createState() {
    return _HomeShellViewState();
  }
}

class _HomeShellViewState extends State<_HomeShellView> {
  NetworkBloc? _networkBloc;
  WifiBloc? _wifiBloc;
  RadioBloc? _radioBloc;
  SmsBloc? _smsBloc;
  FirewallBloc? _firewallBloc;
  AdvanceBloc? _advanceBloc;
  SystemBloc? _systemBloc;

  @override
  void dispose() {
    _networkBloc?.close();
    _wifiBloc?.close();
    _radioBloc?.close();
    _smsBloc?.close();
    _firewallBloc?.close();
    _advanceBloc?.close();
    _systemBloc?.close();
    super.dispose();
  }

  NetworkBloc _ensureNetworkBloc(BaseHttpClient client) {
    return _networkBloc ??= NetworkBloc(networkApi: NetworkApi(client))
      ..add(const NetworkStarted());
  }

  WifiBloc _ensureWifiBloc(BaseHttpClient client) {
    return _wifiBloc ??= WifiBloc(wifiApi: WifiApi(client))
      ..add(const WifiStarted());
  }

  RadioBloc _ensureRadioBloc(BaseHttpClient client) {
    return _radioBloc ??= RadioBloc(radioApi: RadioApi(client))
      ..add(const RadioStarted());
  }

  SmsBloc _ensureSmsBloc(BaseHttpClient client) {
    return _smsBloc ??= SmsBloc(smsApi: SmsApi(client))
      ..add(const SmsStarted());
  }

  FirewallBloc _ensureFirewallBloc(BaseHttpClient client) {
    return _firewallBloc ??= FirewallBloc(
      firewallApi: FirewallApi(client),
      networkApi: NetworkApi(client),
    )..add(const FirewallStarted());
  }

  AdvanceBloc _ensureAdvanceBloc(BaseHttpClient client) {
    return _advanceBloc ??= AdvanceBloc(advanceApi: AdvanceApi(client))
      ..add(const AdvanceStarted());
  }

  SystemBloc _ensureSystemBloc(BaseHttpClient client) {
    return _systemBloc ??= SystemBloc(
      deviceApi: DeviceApi(client),
      networkApi: NetworkApi(client),
      systemApi: SystemApi(client),
    )..add(const SystemStarted());
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.logoutDevice),
          content: Text(t.logoutConfirm),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop(false);
              },
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () {
                dialogContext.navigatorPop(true);
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    if (confirm == true && context.mounted) {
      context.read<HomeBloc>().add(const HomeLogoutRequested());
    }
  }

  Widget _buildDrawerItem({
    required BuildContext context,
    required HomeState state,
    required _ScreenDef def,
  }) {
    final selected = state.index == def.index;
    return ListTile(
      leading: Icon(selected ? def.selectedIcon : def.icon, size: 22),
      title: Text(def.label),
      selected: selected,
      onTap: () {
        context.read<HomeBloc>().add(HomeTabChanged(def.index));
        context.navigatorPop();
      },
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<HomeBloc, HomeState>(
      listener: (context, state) {
        if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
          context.showError(message: state.errorMessage!);
        }
        if (state.loggedOut) {
          context.navigatorPushAndRemoveUntil(
            screen: LoginPage(
              onLocaleChanged: widget.onLocaleChanged,
              onThemeModeChanged: widget.onThemeModeChanged,
            ),
          );
        }
      },
      builder: (context, state) {
        final client = context.read<HomeBloc>().client;
        final networkBloc = _ensureNetworkBloc(client);
        final wifiBloc = _ensureWifiBloc(client);
        final radioBloc = _ensureRadioBloc(client);
        final smsBloc = _ensureSmsBloc(client);
        final firewallBloc = _ensureFirewallBloc(client);
        final advanceBloc = _ensureAdvanceBloc(client);
        final systemBloc = _ensureSystemBloc(client);

        var nextIndex = 0;
        final pages = <Widget>[];
        final titles = <String>[];
        final drawerChildren = <Widget>[
          DrawerHeader(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.router,
                  size: 36,
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
                const SizedBox(height: 12),
                Text(
                  t.appTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${state.session.host} • ${state.session.username}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ];

        _ScreenDef register(
          IconData icon,
          IconData selectedIcon,
          String label,
          Widget page,
        ) {
          final def = _ScreenDef(
            index: nextIndex,
            icon: icon,
            selectedIcon: selectedIcon,
            label: label,
          );
          nextIndex++;
          pages.add(page);
          titles.add(label);
          return def;
        }

        void addSingle(
          IconData icon,
          IconData selectedIcon,
          String label,
          Widget page,
        ) {
          final def = register(icon, selectedIcon, label, page);
          drawerChildren.add(
            _buildDrawerItem(context: context, state: state, def: def),
          );
        }

        void addGroup(
          String title,
          IconData groupIcon,
          List<(IconData, IconData, String, Widget)> items,
        ) {
          final defs = <_ScreenDef>[];
          for (final item in items) {
            defs.add(register(item.$1, item.$2, item.$3, item.$4));
          }
          drawerChildren.add(
            ExpansionTile(
              initiallyExpanded: defs.any((item) {
                return item.index == state.index;
              }),
              leading: Icon(groupIcon),
              title: Text(title),
              children: [
                for (final def in defs)
                  _buildDrawerItem(context: context, state: state, def: def),
              ],
            ),
          );
        }

        Widget networkScreen(String screenId) {
          final Widget child;
          if (screenId == 'status') {
            child = const NetworkStatusScreen();
          } else if (screenId == 'dhcp') {
            child = const NetworkDhcpScreen();
          } else if (screenId == 'routes') {
            child = const NetworkRoutesScreen();
          } else if (screenId == 'mobile') {
            child = const NetworkMobileScreen();
          } else if (screenId == 'traffic') {
            child = const NetworkTrafficScreen();
          } else if (screenId == 'broadband') {
            child = const NetworkBroadbandScreen();
          } else if (screenId == 'multiwan') {
            child = const NetworkMultiWanScreen();
          } else if (screenId == 'wanmode') {
            child = const NetworkWanModeScreen();
          } else {
            child = const NetworkWanLinkScreen();
          }
          return BlocProvider<NetworkBloc>.value(
            value: networkBloc,
            child: child,
          );
        }

        Widget wifiScreen(String screenId) {
          final Widget child;
          if (screenId == 'status') {
            child = const WifiStatusScreen();
          } else if (screenId == 'wireless') {
            child = const WifiWirelessScreen();
          } else if (screenId == 'wireless5g') {
            child = const WifiWireless5gScreen();
          } else if (screenId == 'ssids') {
            child = const WifiSsidsScreen();
          } else if (screenId == 'advance') {
            child = const WifiAdvanceScreen();
          } else if (screenId == 'wps') {
            child = const WifiWpsScreen();
          } else if (screenId == 'power') {
            child = const WifiPowerScreen();
          } else {
            child = const WifiMacFilterScreen();
          }
          return BlocProvider<WifiBloc>.value(value: wifiBloc, child: child);
        }

        Widget radioScreen(String screenId) {
          final Widget child;
          if (screenId == 'signal') {
            child = const RadioSignalScreen();
          } else if (screenId == 'mode') {
            child = const RadioModeScreen();
          } else if (screenId == 'bandLock') {
            child = const RadioBandLockScreen();
          } else if (screenId == 'cellLock') {
            child = const RadioCellLockScreen();
          } else if (screenId == 'operator') {
            child = const RadioOperatorScreen();
          } else if (screenId == 'sim') {
            child = const RadioSimScreen();
          } else {
            child = const RadioPlmnScreen();
          }
          return BlocProvider<RadioBloc>.value(value: radioBloc, child: child);
        }

        Widget smsScreen(String screenId) {
          final Widget child;
          if (screenId == 'inbox') {
            child = const SmsInboxScreen();
          } else if (screenId == 'outbox') {
            child = const SmsOutboxScreen();
          } else if (screenId == 'settings') {
            child = const SmsSettingsScreen();
          } else if (screenId == 'phonebook') {
            child = const SmsPhonebookScreen();
          } else {
            child = const SmsSendScreen();
          }
          return BlocProvider<SmsBloc>.value(value: smsBloc, child: child);
        }

        Widget firewallScreen(String screenId) {
          final Widget child;
          if (screenId == 'general') {
            child = const FirewallGeneralScreen();
          } else if (screenId == 'protection') {
            child = const FirewallProtectionScreen();
          } else if (screenId == 'portForwarding') {
            child = const FirewallPortForwardingScreen();
          } else if (screenId == 'filters') {
            child = const FirewallFiltersScreen();
          } else {
            child = const FirewallBindingSpeedScreen();
          }
          return BlocProvider<FirewallBloc>.value(
            value: firewallBloc,
            child: child,
          );
        }

        Widget advanceScreen(String screenId) {
          final Widget child;
          if (screenId == 'general') {
            child = const AdvanceGeneralScreen();
          } else if (screenId == 'management') {
            child = const AdvanceManagementScreen();
          } else if (screenId == 'platforms') {
            child = const AdvancePlatformsScreen();
          } else if (screenId == 'passthrough') {
            child = const AdvancePassthroughScreen();
          } else if (screenId == 'ddnsLock') {
            child = const AdvanceDdnsLockScreen();
          } else if (screenId == 'vpn') {
            child = const AdvanceVpnScreen();
          } else {
            child = const AdvanceVoiceScreen();
          }
          return BlocProvider<AdvanceBloc>.value(
            value: advanceBloc,
            child: child,
          );
        }

        Widget systemScreen(String screenId) {
          final Widget child;
          if (screenId == 'device') {
            child = const SystemDeviceScreen();
          } else if (screenId == 'mobileApn') {
            child = const SystemMobileApnScreen();
          } else if (screenId == 'security') {
            child = const SystemSecurityScreen();
          } else if (screenId == 'datetime') {
            child = const SystemDatetimeScreen();
          } else if (screenId == 'services') {
            child = const SystemServicesScreen();
          } else if (screenId == 'intelligent') {
            child = const SystemIntelligentScreen();
          } else if (screenId == 'logs') {
            child = const SystemLogsScreen();
          } else if (screenId == 'tools') {
            child = const SystemToolsScreen();
          } else if (screenId == 'upgrade') {
            child = const SystemUpgradeScreen();
          } else {
            child = const SystemDangerScreen();
          }
          return BlocProvider<SystemBloc>.value(
            value: systemBloc,
            child: child,
          );
        }

        // Order mirrors the modem panel: info, WAN, Wi-Fi, device/advance,
        // radio features, SMS, firewall, system/manage, then app screens.
        addSingle(
          Icons.dashboard_outlined,
          Icons.dashboard,
          t.overview,
          OverviewPage(client: client, session: state.session),
        );
        addGroup(
          t.network,
          Icons.cell_tower_outlined,
          <(IconData, IconData, String, Widget)>[
            (
              Icons.cell_tower_outlined,
              Icons.cell_tower,
              t.statusScreen,
              networkScreen('status'),
            ),
            (
              Icons.phone_android_outlined,
              Icons.phone_android,
              t.mobileNetworkSettings,
              networkScreen('mobile'),
            ),
            (
              Icons.public_outlined,
              Icons.public,
              t.broadbandWan,
              networkScreen('broadband'),
            ),
            (
              Icons.hub_outlined,
              Icons.hub,
              t.multiWanSettings,
              networkScreen('multiwan'),
            ),
            (
              Icons.swap_horiz_outlined,
              Icons.swap_horiz,
              t.wanPriority,
              networkScreen('wanmode'),
            ),
            (
              Icons.link_outlined,
              Icons.link,
              t.wanLinkDetect,
              networkScreen('wanlink'),
            ),
            (
              Icons.speed_outlined,
              Icons.speed,
              t.trafficLimit,
              networkScreen('traffic'),
            ),
          ],
        );
        addGroup(
          t.wifi,
          Icons.wifi_outlined,
          <(IconData, IconData, String, Widget)>[
            (
              Icons.wifi_tethering_outlined,
              Icons.wifi_tethering,
              t.statusScreen,
              wifiScreen('status'),
            ),
            (
              Icons.wifi_outlined,
              Icons.wifi,
              t.wirelessConfig,
              wifiScreen('wireless'),
            ),
            (
              Icons.wifi_2_bar_outlined,
              Icons.wifi_2_bar,
              t.wifi5g,
              wifiScreen('wireless5g'),
            ),
            (
              Icons.settings_ethernet_outlined,
              Icons.settings_ethernet,
              t.additionalSsids,
              wifiScreen('ssids'),
            ),
            (
              Icons.tune_outlined,
              Icons.tune,
              t.wirelessAdvance,
              wifiScreen('advance'),
            ),
            (Icons.cast_outlined, Icons.cast, t.wpsSettings, wifiScreen('wps')),
            (
              Icons.filter_alt_outlined,
              Icons.filter_alt,
              t.macFilter,
              wifiScreen('macfilter'),
            ),
            (
              Icons.battery_charging_full_outlined,
              Icons.battery_charging_full,
              t.wifiPowerTitle,
              wifiScreen('power'),
            ),
          ],
        );
        addGroup(
          t.advanceSettings,
          Icons.build_outlined,
          <(IconData, IconData, String, Widget)>[
            (
              Icons.lan_outlined,
              Icons.lan,
              t.dhcpSettings,
              networkScreen('dhcp'),
            ),
            (
              Icons.route_outlined,
              Icons.route,
              t.staticRoutes,
              networkScreen('routes'),
            ),
            (
              Icons.tune_outlined,
              Icons.tune,
              t.generalSettings,
              advanceScreen('general'),
            ),
            (
              Icons.vpn_key_outlined,
              Icons.vpn_key,
              t.vpnGroup,
              advanceScreen('vpn'),
            ),
            (
              Icons.phone_outlined,
              Icons.phone,
              t.voiceGroup,
              advanceScreen('voice'),
            ),
            (
              Icons.manage_accounts_outlined,
              Icons.manage_accounts,
              t.managementSettings,
              advanceScreen('management'),
            ),
            (
              Icons.cloud_outlined,
              Icons.cloud,
              t.platformSettings,
              advanceScreen('platforms'),
            ),
            (
              Icons.swap_horiz_outlined,
              Icons.swap_horiz,
              t.ipPassthroughSettings,
              advanceScreen('passthrough'),
            ),
            (
              Icons.lock_outlined,
              Icons.lock,
              t.ddnsAlgLock,
              advanceScreen('ddnsLock'),
            ),
          ],
        );
        addGroup(t.radio, Icons.settings_input_antenna_outlined, <
          (IconData, IconData, String, Widget)
        >[
          (
            Icons.cell_tower_outlined,
            Icons.cell_tower,
            t.radioSignal,
            radioScreen('signal'),
          ),
          (
            Icons.settings_input_antenna_outlined,
            Icons.settings_input_antenna,
            t.networkMode,
            radioScreen('mode'),
          ),
          (
            Icons.tune_outlined,
            Icons.tune,
            t.bandLock,
            radioScreen('bandLock'),
          ),
          (
            Icons.lock_outlined,
            Icons.lock,
            t.cellLockSection,
            radioScreen('cellLock'),
          ),
          (
            Icons.swap_horiz_outlined,
            Icons.swap_horiz,
            t.operatorAt,
            radioScreen('operator'),
          ),
          (Icons.pin_outlined, Icons.pin, t.simPinSettings, radioScreen('sim')),
          (Icons.radar_outlined, Icons.radar, t.plmnScan, radioScreen('plmn')),
        ]);
        addGroup(
          t.sms,
          Icons.sms_outlined,
          <(IconData, IconData, String, Widget)>[
            (Icons.inbox_outlined, Icons.inbox, t.smsInbox, smsScreen('inbox')),
            (
              Icons.outbox_outlined,
              Icons.outbox,
              t.smsOutbox,
              smsScreen('outbox'),
            ),
            (
              Icons.settings_outlined,
              Icons.settings,
              t.smsSettings,
              smsScreen('settings'),
            ),
            (
              Icons.contacts_outlined,
              Icons.contacts,
              t.phoneBook,
              smsScreen('phonebook'),
            ),
            (
              Icons.send_outlined,
              Icons.send,
              t.sendSmsTitle,
              smsScreen('send'),
            ),
          ],
        );
        addGroup(
          t.firewall,
          Icons.shield_outlined,
          <(IconData, IconData, String, Widget)>[
            (
              Icons.shield_outlined,
              Icons.shield,
              t.generalSettings,
              firewallScreen('general'),
            ),
            (
              Icons.security_outlined,
              Icons.security,
              t.protectionSettings,
              firewallScreen('protection'),
            ),
            (
              Icons.swap_horiz_outlined,
              Icons.swap_horiz,
              t.portForwarding,
              firewallScreen('portForwarding'),
            ),
            (
              Icons.filter_alt_outlined,
              Icons.filter_alt,
              t.filtersSettings,
              firewallScreen('filters'),
            ),
            (
              Icons.speed_outlined,
              Icons.speed,
              t.bindingSpeedSettings,
              firewallScreen('bindingSpeed'),
            ),
          ],
        );
        addGroup(
          t.system,
          Icons.router_outlined,
          <(IconData, IconData, String, Widget)>[
            (
              Icons.router_outlined,
              Icons.router,
              t.deviceInfo,
              systemScreen('device'),
            ),
            (
              Icons.phone_android_outlined,
              Icons.phone_android,
              t.mobileApnSettings,
              systemScreen('mobileApn'),
            ),
            (
              Icons.lock_outlined,
              Icons.lock,
              t.securitySettings,
              systemScreen('security'),
            ),
            (
              Icons.access_time_outlined,
              Icons.access_time,
              t.dateTimeSettings,
              systemScreen('datetime'),
            ),
            (
              Icons.miscellaneous_services_outlined,
              Icons.miscellaneous_services,
              t.systemServices,
              systemScreen('services'),
            ),
            (
              Icons.lightbulb_outlined,
              Icons.lightbulb,
              t.intelligentSettings,
              systemScreen('intelligent'),
            ),
            (
              Icons.article_outlined,
              Icons.article,
              t.logsGroup,
              systemScreen('logs'),
            ),
            (
              Icons.system_update_outlined,
              Icons.system_update,
              t.upgradeSettings,
              systemScreen('upgrade'),
            ),
            (
              Icons.construction_outlined,
              Icons.construction,
              t.networkTools,
              systemScreen('tools'),
            ),
            (
              Icons.warning_amber_outlined,
              Icons.warning_amber,
              t.dangerZone,
              systemScreen('danger'),
            ),
          ],
        );
        addSingle(
          Icons.tune_outlined,
          Icons.tune,
          t.advanced,
          AdvancedPage(client: client),
        );
        drawerChildren.add(const Divider(height: 20));
        addSingle(
          Icons.settings_outlined,
          Icons.settings,
          t.settings,
          const SettingsPage(),
        );
        addSingle(Icons.info_outline, Icons.info, t.about, const AboutPage());
        drawerChildren.add(const Divider(height: 20));
        drawerChildren.add(
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(t.logout),
            enabled: !state.loggingOut,
            onTap: () {
              context.navigatorPop();
              _confirmLogout(context);
            },
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );

        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titles[state.index]),
                Text(
                  '${state.session.host} • ${state.session.username}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          drawer: Drawer(
            child: SafeArea(
              child: ListView(
                addAutomaticKeepAlives: false,
                padding: const EdgeInsets.all(12),
                children: drawerChildren,
              ),
            ),
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: IndexedStack(index: state.index, children: pages),
              ),
            ),
          ),
        );
      },
    );
  }
}
