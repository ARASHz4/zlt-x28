import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/system_api.dart';
import 'package:zlt_x28/http/radio_api.dart';
import 'package:zlt_x28/http/advance_api.dart';
import 'package:zlt_x28/http/firewall_api.dart';
import 'package:zlt_x28/http/sms_api.dart';
import 'package:zlt_x28/http/wifi_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/session_user.dart';
import 'package:zlt_x28/views/about/about_page.dart';
import 'package:zlt_x28/views/advanced/advanced_page.dart';
import 'package:zlt_x28/views/advance/bloc/advance_bloc.dart';
import 'package:zlt_x28/views/advance/advance_page.dart';
import 'package:zlt_x28/views/firewall/bloc/firewall_bloc.dart';
import 'package:zlt_x28/views/firewall/firewall_page.dart';
import 'package:zlt_x28/views/home/bloc/home_bloc.dart';
import 'package:zlt_x28/views/login/login_page.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/views/network/network_page.dart';
import 'package:zlt_x28/views/overview/overview_page.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/views/radio/radio_page.dart';
import 'package:zlt_x28/views/settings/settings_page.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/views/sms/sms_page.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/views/system/system_page.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/views/wifi/wifi_page.dart';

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

  SystemBloc _ensureSystemBloc(BaseHttpClient client) {
    return _systemBloc ??= SystemBloc(
      deviceApi: DeviceApi(client),
      networkApi: NetworkApi(client),
      systemApi: SystemApi(client),
    )..add(const SystemStarted());
  }

  AdvanceBloc _ensureAdvanceBloc(BaseHttpClient client) {
    return _advanceBloc ??= AdvanceBloc(advanceApi: AdvanceApi(client))
      ..add(const AdvanceStarted());
  }

  FirewallBloc _ensureFirewallBloc(BaseHttpClient client) {
    return _firewallBloc ??= FirewallBloc(
      firewallApi: FirewallApi(client),
      networkApi: NetworkApi(client),
    )..add(const FirewallStarted());
  }

  SmsBloc _ensureSmsBloc(BaseHttpClient client) {
    return _smsBloc ??= SmsBloc(smsApi: SmsApi(client))
      ..add(const SmsStarted());
  }

  RadioBloc _ensureRadioBloc(BaseHttpClient client) {
    return _radioBloc ??= RadioBloc(radioApi: RadioApi(client))
      ..add(const RadioStarted());
  }

  WifiBloc _ensureWifiBloc(BaseHttpClient client) {
    return _wifiBloc ??= WifiBloc(wifiApi: WifiApi(client))
      ..add(const WifiStarted());
  }

  NetworkBloc _ensureNetworkBloc(BaseHttpClient client) {
    return _networkBloc ??= NetworkBloc(networkApi: NetworkApi(client))
      ..add(const NetworkStarted());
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
        _ScreenDef def(IconData icon, IconData selectedIcon, String label) {
          final def = _ScreenDef(
            index: nextIndex,
            icon: icon,
            selectedIcon: selectedIcon,
            label: label,
          );
          nextIndex++;
          return def;
        }

        final overviewDef = def(
          Icons.dashboard_outlined,
          Icons.dashboard,
          t.overview,
        );
        final networkItems = <_ScreenDef>[
          def(Icons.cell_tower_outlined, Icons.cell_tower, t.statusScreen),
          def(Icons.lan_outlined, Icons.lan, t.dhcpSettings),
          def(Icons.route_outlined, Icons.route, t.staticRoutes),
          def(
            Icons.phone_android_outlined,
            Icons.phone_android,
            t.mobileNetworkSettings,
          ),
          def(Icons.speed_outlined, Icons.speed, t.trafficLimit),
          def(Icons.public_outlined, Icons.public, t.broadbandWan),
          def(Icons.hub_outlined, Icons.hub, t.multiWanSettings),
          def(Icons.swap_horiz_outlined, Icons.swap_horiz, t.wanPriority),
          def(Icons.link_outlined, Icons.link, t.wanLinkDetect),
        ];
        const networkScreenIds = <String>[
          'status',
          'dhcp',
          'routes',
          'mobile',
          'traffic',
          'broadband',
          'multiwan',
          'wanmode',
          'wanlink',
        ];
        final wifiItems = <_ScreenDef>[
          def(
            Icons.wifi_tethering_outlined,
            Icons.wifi_tethering,
            t.statusScreen,
          ),
          def(Icons.wifi_outlined, Icons.wifi, t.wirelessConfig),
          def(Icons.wifi_2_bar_outlined, Icons.wifi_2_bar, t.wifi5g),
          def(
            Icons.settings_ethernet_outlined,
            Icons.settings_ethernet,
            t.additionalSsids,
          ),
          def(Icons.tune_outlined, Icons.tune, t.wirelessAdvance),
          def(Icons.cast_outlined, Icons.cast, t.wpsSettings),
          def(Icons.filter_alt_outlined, Icons.filter_alt, t.macFilter),
        ];
        const wifiScreenIds = <String>[
          'status',
          'wireless',
          'wireless5g',
          'ssids',
          'advance',
          'wps',
          'macfilter',
        ];
        final radioItems = <_ScreenDef>[
          def(Icons.cell_tower_outlined, Icons.cell_tower, t.radioSignal),
          def(
            Icons.settings_input_antenna_outlined,
            Icons.settings_input_antenna,
            t.networkMode,
          ),
          def(Icons.lock_outlined, Icons.lock, t.bandCellLock),
          def(Icons.swap_horiz_outlined, Icons.swap_horiz, t.operatorAt),
          def(Icons.pin_outlined, Icons.pin, t.simPinSettings),
          def(Icons.radar_outlined, Icons.radar, t.plmnScan),
        ];
        const radioScreenIds = <String>[
          'signal',
          'mode',
          'lock',
          'operator',
          'sim',
          'plmn',
        ];
        final smsItems = <_ScreenDef>[
          def(Icons.inbox_outlined, Icons.inbox, t.smsInbox),
          def(Icons.outbox_outlined, Icons.outbox, t.smsOutbox),
          def(Icons.send_outlined, Icons.send, t.sendSmsTitle),
          def(Icons.contacts_outlined, Icons.contacts, t.phoneBook),
          def(Icons.settings_outlined, Icons.settings, t.smsSettings),
        ];
        const smsScreenIds = <String>[
          'inbox',
          'outbox',
          'send',
          'phonebook',
          'settings',
        ];
        final firewallItems = <_ScreenDef>[
          def(Icons.shield_outlined, Icons.shield, t.generalSettings),
          def(Icons.security_outlined, Icons.security, t.protectionSettings),
          def(Icons.swap_horiz_outlined, Icons.swap_horiz, t.portForwarding),
          def(Icons.filter_alt_outlined, Icons.filter_alt, t.filtersSettings),
          def(Icons.speed_outlined, Icons.speed, t.bindingSpeedSettings),
        ];
        const firewallScreenIds = <String>[
          'general',
          'protection',
          'portForwarding',
          'filters',
          'bindingSpeed',
        ];
        final advanceItems = <_ScreenDef>[
          def(Icons.tune_outlined, Icons.tune, t.generalSettings),
          def(
            Icons.manage_accounts_outlined,
            Icons.manage_accounts,
            t.managementSettings,
          ),
          def(Icons.cloud_outlined, Icons.cloud, t.platformSettings),
          def(
            Icons.swap_horiz_outlined,
            Icons.swap_horiz,
            t.ipPassthroughSettings,
          ),
          def(Icons.lock_outlined, Icons.lock, t.ddnsAlgLock),
          def(Icons.vpn_key_outlined, Icons.vpn_key, t.vpnGroup),
          def(Icons.phone_outlined, Icons.phone, t.voiceGroup),
        ];
        const advanceScreenIds = <String>[
          'general',
          'management',
          'platforms',
          'passthrough',
          'ddnsLock',
          'vpn',
          'voice',
        ];
        final systemItems = <_ScreenDef>[
          def(Icons.router_outlined, Icons.router, t.deviceInfo),
          def(
            Icons.phone_android_outlined,
            Icons.phone_android,
            t.mobileApnSettings,
          ),
          def(Icons.lock_outlined, Icons.lock, t.securitySettings),
          def(
            Icons.access_time_outlined,
            Icons.access_time,
            t.dateTimeSettings,
          ),
          def(
            Icons.miscellaneous_services_outlined,
            Icons.miscellaneous_services,
            t.systemServices,
          ),
          def(Icons.lightbulb_outlined, Icons.lightbulb, t.intelligentSettings),
          def(Icons.article_outlined, Icons.article, t.logsGroup),
          def(Icons.construction_outlined, Icons.construction, t.networkTools),
          def(
            Icons.system_update_outlined,
            Icons.system_update,
            t.upgradeSettings,
          ),
          def(Icons.warning_amber_outlined, Icons.warning_amber, t.dangerZone),
        ];
        const systemScreenIds = <String>[
          'device',
          'mobileApn',
          'security',
          'datetime',
          'services',
          'intelligent',
          'logs',
          'tools',
          'upgrade',
          'danger',
        ];
        final advancedDef = def(Icons.tune_outlined, Icons.tune, t.advanced);
        final settingsDef = def(
          Icons.settings_outlined,
          Icons.settings,
          t.settings,
        );
        final aboutDef = def(Icons.info_outline, Icons.info, t.about);

        final pages = <Widget>[
          OverviewPage(client: client, session: state.session),
          for (final screenId in networkScreenIds)
            BlocProvider<NetworkBloc>.value(
              value: networkBloc,
              child: NetworkPage(screenId: screenId),
            ),
          for (final screenId in wifiScreenIds)
            BlocProvider<WifiBloc>.value(
              value: wifiBloc,
              child: WifiPage(screenId: screenId),
            ),
          for (final screenId in radioScreenIds)
            BlocProvider<RadioBloc>.value(
              value: radioBloc,
              child: RadioPage(screenId: screenId),
            ),
          for (final screenId in smsScreenIds)
            BlocProvider<SmsBloc>.value(
              value: smsBloc,
              child: SmsPage(screenId: screenId),
            ),
          for (final screenId in firewallScreenIds)
            BlocProvider<FirewallBloc>.value(
              value: firewallBloc,
              child: FirewallPage(screenId: screenId),
            ),
          for (final screenId in advanceScreenIds)
            BlocProvider<AdvanceBloc>.value(
              value: advanceBloc,
              child: AdvancePage(screenId: screenId),
            ),
          for (final screenId in systemScreenIds)
            BlocProvider<SystemBloc>.value(
              value: systemBloc,
              child: SystemPage(screenId: screenId),
            ),
          AdvancedPage(client: client),
          const SettingsPage(),
          const AboutPage(),
        ];

        final titles = <String>[
          overviewDef.label,
          for (final item in networkItems) item.label,
          for (final item in wifiItems) item.label,
          for (final item in radioItems) item.label,
          for (final item in smsItems) item.label,
          for (final item in firewallItems) item.label,
          for (final item in advanceItems) item.label,
          for (final item in systemItems) item.label,
          advancedDef.label,
          settingsDef.label,
          aboutDef.label,
        ];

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
          _buildDrawerItem(context: context, state: state, def: overviewDef),
          ExpansionTile(
            initiallyExpanded: networkItems.any((item) {
              return item.index == state.index;
            }),
            leading: const Icon(Icons.cell_tower_outlined),
            title: Text(t.network),
            children: [
              for (final item in networkItems)
                _buildDrawerItem(context: context, state: state, def: item),
            ],
          ),
          ExpansionTile(
            initiallyExpanded: wifiItems.any((item) {
              return item.index == state.index;
            }),
            leading: const Icon(Icons.wifi_outlined),
            title: Text(t.wifi),
            children: [
              for (final item in wifiItems)
                _buildDrawerItem(context: context, state: state, def: item),
            ],
          ),
          ExpansionTile(
            initiallyExpanded: radioItems.any((item) {
              return item.index == state.index;
            }),
            leading: const Icon(Icons.settings_input_antenna_outlined),
            title: Text(t.radio),
            children: [
              for (final item in radioItems)
                _buildDrawerItem(context: context, state: state, def: item),
            ],
          ),
          ExpansionTile(
            initiallyExpanded: smsItems.any((item) {
              return item.index == state.index;
            }),
            leading: const Icon(Icons.sms_outlined),
            title: Text(t.sms),
            children: [
              for (final item in smsItems)
                _buildDrawerItem(context: context, state: state, def: item),
            ],
          ),
          ExpansionTile(
            initiallyExpanded: firewallItems.any((item) {
              return item.index == state.index;
            }),
            leading: const Icon(Icons.shield_outlined),
            title: Text(t.firewall),
            children: [
              for (final item in firewallItems)
                _buildDrawerItem(context: context, state: state, def: item),
            ],
          ),
          ExpansionTile(
            initiallyExpanded: advanceItems.any((item) {
              return item.index == state.index;
            }),
            leading: const Icon(Icons.build_outlined),
            title: Text(t.advanceSettings),
            children: [
              for (final item in advanceItems)
                _buildDrawerItem(context: context, state: state, def: item),
            ],
          ),
          ExpansionTile(
            initiallyExpanded: systemItems.any((item) {
              return item.index == state.index;
            }),
            leading: const Icon(Icons.router_outlined),
            title: Text(t.system),
            children: [
              for (final item in systemItems)
                _buildDrawerItem(context: context, state: state, def: item),
            ],
          ),
          _buildDrawerItem(context: context, state: state, def: advancedDef),
          const Divider(height: 20),
          _buildDrawerItem(context: context, state: state, def: settingsDef),
          _buildDrawerItem(context: context, state: state, def: aboutDef),
          const Divider(height: 20),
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
        ];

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
