import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/wifi_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/session_user.dart';
import 'package:zlt_x28/views/overview/bloc/overview_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key, required this.client, required this.session});

  final BaseHttpClient client;
  final SessionUser session;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OverviewBloc>(
      create: (context) {
        return OverviewBloc(
          deviceApi: DeviceApi(client),
          networkApi: NetworkApi(client),
          wifiApi: WifiApi(client),
        )..add(const OverviewStarted());
      },
      child: _OverviewView(session: session),
    );
  }
}

class _OverviewView extends StatelessWidget {
  const _OverviewView({required this.session});

  final SessionUser session;

  String _txt(dynamic value) {
    if (value == null) {
      return '-';
    }
    final text = value.toString().trim();
    if (text.isEmpty) {
      return '-';
    }
    return text;
  }

  String _formatTemperature(dynamic value) {
    final temp = int.tryParse(value?.toString().trim() ?? '');
    if (temp == null) {
      return '-';
    }
    return '$temp\u00B0C';
  }

  Color? _temperatureColor(dynamic value) {
    final temp = int.tryParse(value?.toString().trim() ?? '');
    if (temp == null) {
      return null;
    }
    if (temp >= 75) {
      return Colors.red;
    }
    if (temp >= 60) {
      return Colors.orange;
    }
    return null;
  }

  String _formatUptime(dynamic value) {
    final seconds = int.tryParse(value?.toString().trim() ?? '');
    if (seconds == null || seconds <= 0) {
      return '-';
    }
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    }
    return '${minutes}m';
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocConsumer<OverviewBloc, OverviewState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<OverviewBloc>().add(const OverviewRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.primaryContainer,
                      theme.colorScheme.secondaryContainer,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.quickOverview,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('${t.loggedInAs}: ${session.username}'),
                    Text('${t.host}: ${session.host}'),
                    if (state.lastUpdated != null) ...[
                      const SizedBox(height: 6),
                      Text('${t.lastUpdated}: ${state.lastUpdated!.toLocal()}'),
                    ],
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () {
                        context.read<OverviewBloc>().add(
                          const OverviewRefreshed(),
                        );
                      },
                      icon: const Icon(Icons.refresh),
                      label: Text(t.refreshData),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth > 700;
                  final crossAxisCount = wide ? 4 : 2;
                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: wide ? 1.4 : 1.2,
                    children: [
                      MetricTile(
                        label: t.signal,
                        value: _txt(state.sysStatus['signal_lvl']),
                        icon: Icons.signal_cellular_alt,
                      ),
                      MetricTile(
                        label: t.networkType,
                        value: _txt(state.sysStatus['network_type_str']),
                        icon: Icons.cell_tower,
                      ),
                      MetricTile(
                        label: t.uptime,
                        value: _formatUptime(state.sysStatus['uptime']),
                        icon: Icons.timer_outlined,
                      ),
                      MetricTile(
                        label: t.temperature,
                        value: _formatTemperature(
                          state.deviceInfo['device_temperature'],
                        ),
                        icon: Icons.thermostat_outlined,
                        color: _temperatureColor(
                          state.deviceInfo['device_temperature'],
                        ),
                      ),
                      MetricTile(
                        label: t.connection,
                        value: _txt(state.sysStatus['network_status']) == '1'
                            ? t.connected
                            : _txt(state.sysStatus['network_status']),
                        icon: Icons.wifi_tethering,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              SectionCard(
                title: t.deviceInfo,
                subtitle: t.details,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.deviceInfo,
                      data: state.deviceInfo,
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: 'Model',
                      value: _txt(state.deviceInfo['idu_dev_type']).isNotEmpty
                          ? _txt(state.deviceInfo['idu_dev_type'])
                          : _txt(state.sysStatus['idu_dev_type']),
                    ),
                    InfoRow(
                      label: 'IMEI',
                      value: _txt(state.deviceInfo['module_imei']),
                    ),
                    InfoRow(
                      label: 'Firmware',
                      value: _txt(state.deviceInfo['real_fwversion']),
                    ),
                    InfoRow(
                      label: 'SIM',
                      value: _txt(state.sysStatus['sim_status']),
                    ),
                    InfoRow(
                      label: t.operator,
                      value: _txt(state.sysStatus['network_operator']),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.network,
                subtitle: t.wanInfo,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.network,
                      data: state.wanInfo,
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: 'WAN IP',
                      value: _txt(state.wanInfo['wan_ip']),
                    ),
                    InfoRow(
                      label: t.gateway,
                      value: _txt(state.wanInfo['wan_gateway']),
                    ),
                    InfoRow(
                      label: t.dns,
                      value: _txt(state.wanInfo['wan_dns1']),
                    ),
                    InfoRow(
                      label: t.roaming,
                      value: _txt(state.sysStatus['roam_status']),
                    ),
                    InfoRow(
                      label: t.dataSwitch,
                      value: _txt(state.sysStatus['data_switch']),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.wifi,
                subtitle: t.wifiSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.wifi,
                      data: <String, dynamic>{
                        'wifi24': state.wifi24,
                        'wifi5': state.wifi5,
                      },
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: '${t.wifi24g} ${t.ssid}',
                      value: _txt(state.wifi24['wifi_ssid']),
                    ),
                    InfoRow(
                      label: '${t.wifi24g} ${t.status}',
                      value: _txt(state.wifi24['wifi_enable']),
                    ),
                    InfoRow(
                      label: '${t.wifi5g} ${t.ssid}',
                      value: _txt(state.wifi5['wifi_ssid']),
                    ),
                    InfoRow(
                      label: '${t.wifi5g} ${t.status}',
                      value: _txt(state.wifi5['wifi_enable']),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
