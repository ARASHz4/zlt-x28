import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/session_user.dart';
import 'package:zlt_x28/views/about/about_page.dart';
import 'package:zlt_x28/views/advanced/advanced_page.dart';
import 'package:zlt_x28/views/home/bloc/home_bloc.dart';
import 'package:zlt_x28/views/advance/advance_page.dart';
import 'package:zlt_x28/views/firewall/firewall_page.dart';
import 'package:zlt_x28/views/login/login_page.dart';
import 'package:zlt_x28/views/network/network_page.dart';
import 'package:zlt_x28/views/overview/overview_page.dart';
import 'package:zlt_x28/views/radio/radio_page.dart';
import 'package:zlt_x28/views/settings/settings_page.dart';
import 'package:zlt_x28/views/sms/sms_page.dart';
import 'package:zlt_x28/views/system/system_page.dart';
import 'package:zlt_x28/views/wifi/wifi_page.dart';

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

class _HomeShellView extends StatelessWidget {
  const _HomeShellView({this.onLocaleChanged, this.onThemeModeChanged});

  final ValueChanged<Locale>? onLocaleChanged;
  final ValueChanged<ThemeMode>? onThemeModeChanged;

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
    required int index,
    required IconData icon,
    required IconData selectedIcon,
    required String label,
  }) {
    final selected = state.index == index;
    return ListTile(
      leading: Icon(selected ? selectedIcon : icon),
      title: Text(label),
      selected: selected,
      onTap: () {
        context.read<HomeBloc>().add(HomeTabChanged(index));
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
              onLocaleChanged: onLocaleChanged,
              onThemeModeChanged: onThemeModeChanged,
            ),
          );
        }
      },
      builder: (context, state) {
        final client = context.read<HomeBloc>().client;
        final pages = <Widget>[
          OverviewPage(client: client, session: state.session),
          NetworkPage(client: client),
          WifiPage(client: client),
          RadioPage(client: client),
          SmsPage(client: client),
          FirewallPage(client: client),
          AdvancePage(client: client),
          SystemPage(client: client),
          AdvancedPage(client: client),
          const SettingsPage(),
          const AboutPage(),
        ];

        final titles = <String>[
          t.overview,
          t.network,
          t.wifi,
          t.radio,
          t.sms,
          t.firewall,
          t.advanceSettings,
          t.system,
          t.advanced,
          t.settings,
          t.about,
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
                children: [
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
                          color: Theme.of(context)
                              .colorScheme
                              .onPrimaryContainer,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          t.appTitle,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${state.session.host} • ${state.session.username}',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimaryContainer,
                              ),
                        ),
                      ],
                    ),
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 0,
                    icon: Icons.dashboard_outlined,
                    selectedIcon: Icons.dashboard,
                    label: t.overview,
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 1,
                    icon: Icons.cell_tower_outlined,
                    selectedIcon: Icons.cell_tower,
                    label: t.network,
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 2,
                    icon: Icons.wifi_outlined,
                    selectedIcon: Icons.wifi,
                    label: t.wifi,
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 3,
                    icon: Icons.settings_input_antenna_outlined,
                    selectedIcon: Icons.settings_input_antenna,
                    label: t.radio,
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 4,
                    icon: Icons.sms_outlined,
                    selectedIcon: Icons.sms,
                    label: t.sms,
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 5,
                    icon: Icons.shield_outlined,
                    selectedIcon: Icons.shield,
                    label: t.firewall,
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 6,
                    icon: Icons.build_outlined,
                    selectedIcon: Icons.build,
                    label: t.advanceSettings,
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 7,
                    icon: Icons.router_outlined,
                    selectedIcon: Icons.router,
                    label: t.system,
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 8,
                    icon: Icons.tune_outlined,
                    selectedIcon: Icons.tune,
                    label: t.advanced,
                  ),
                  const Divider(height: 20),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 9,
                    icon: Icons.settings_outlined,
                    selectedIcon: Icons.settings,
                    label: t.settings,
                  ),
                  _buildDrawerItem(
                    context: context,
                    state: state,
                    index: 10,
                    icon: Icons.info_outline,
                    selectedIcon: Icons.info,
                    label: t.about,
                  ),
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
                ],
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
