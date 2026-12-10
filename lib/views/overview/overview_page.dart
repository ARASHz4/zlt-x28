import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/wifi_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/session_user.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/utils/base64_text.dart';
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
    if (text.isEmpty || text == 'NULL') {
      return '-';
    }
    return text;
  }

  String? _clean(dynamic value) {
    if (value == null) {
      return null;
    }
    final text = value.toString().trim();
    if (text.isEmpty || text == 'NULL') {
      return null;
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

  String _formatUptime(AppLocalizations t, dynamic value) {
    final seconds = int.tryParse(value?.toString().trim() ?? '');
    if (seconds == null || seconds <= 0) {
      return '-';
    }
    final days = seconds ~/ 86400;
    final rest = seconds % 86400;
    final hours = rest ~/ 3600;
    final minutes = (rest % 3600) ~/ 60;
    final secs = rest % 60;
    String two(int n) {
      return n.toString().padLeft(2, '0');
    }

    final clock = '${two(hours)}:${two(minutes)}:${two(secs)}';
    if (days > 0) {
      return '$days ${t.dayUnit}, $clock';
    }
    return clock;
  }

  // Panel ConvertUtil.parseSingalLevel thresholds.
  int _signalLevelFromRsrp(double rsrp) {
    const thresholds = <double>[-94, -80, -75, -70, -65];
    if (rsrp >= thresholds[thresholds.length - 1]) {
      return thresholds.length;
    }
    for (var i = 0; i < thresholds.length; i++) {
      if (rsrp < thresholds[i]) {
        return i;
      }
    }
    return thresholds.length;
  }

  int _signalLevel(OverviewState state) {
    final lvl = int.tryParse((state.sysStatus.signalLvl ?? '').trim());
    if (lvl != null && lvl >= 0 && lvl <= 5) {
      return lvl;
    }
    final rsrp = double.tryParse((state.dashboard.rsrp ?? '').trim());
    if (rsrp != null) {
      return _signalLevelFromRsrp(rsrp);
    }
    return 0;
  }

  String _signalDesc(AppLocalizations t, int level) {
    if (level <= 0) {
      return t.signalNone;
    }
    if (level == 1) {
      return t.signalVeryPoor;
    }
    if (level == 2) {
      return t.signalPoor;
    }
    if (level == 3) {
      return t.signalFair;
    }
    if (level == 4) {
      return t.signalGood;
    }
    return t.signalVeryGood;
  }

  Widget _signalTile(BuildContext context, OverviewState state) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final level = _signalLevel(state);
    final rsrp = _clean(state.dashboard.rsrp);
    final color = theme.colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.signal_cellular_alt, color: color),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              for (var i = 1; i <= 5; i++)
                Container(
                  width: 6,
                  height: 4 + i * 3,
                  margin: const EdgeInsets.only(right: 3),
                  decoration: BoxDecoration(
                    color: i <= level ? color : color.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  rsrp != null ? '$rsrp dBm' : _signalDesc(t, level),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(t.signal, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }

  String _simLabel(AppLocalizations t, OverviewState state) {
    final present = (state.sysStatus.simStatus ?? '').trim() == '1';
    if (!present) {
      return t.simAbsent;
    }
    final isEsim = (state.sysStatus.currentCardType ?? '').trim() == '1';
    return isEsim ? t.esimCard : t.simCard;
  }

  String _roamingLabel(AppLocalizations t, OverviewState state) {
    return (state.sysStatus.roamStatus ?? '').trim() == '1'
        ? t.roamingActive
        : t.notRoaming;
  }

  String _dataSwitchLabel(AppLocalizations t, OverviewState state) {
    return (state.sysStatus.dataSwitch ?? '').trim() == '1' ? t.on : t.off;
  }

  String _bandStatusLabel(
    AppLocalizations t,
    OverviewState state, {
    required bool is5g,
  }) {
    final switchMain = is5g
        ? (state.sysStatus.wlan5gSwitch ?? '').trim()
        : (state.sysStatus.wlan2gSwitch ?? '').trim();
    final switch0 = is5g
        ? (state.sysStatus.wlan5gSwitch0 ?? '').trim()
        : (state.sysStatus.wlan2gSwitch0 ?? '').trim();
    final wifiDown = (state.sysStatus.wifiDown ?? '').trim();
    if (switch0 == '1' && wifiDown != '1') {
      return switchMain == '1' ? t.enabled : t.wifiPartEnabled;
    }
    if (switchMain.isEmpty && switch0.isEmpty) {
      final open = is5g
          ? (state.wireless5g.wifiOpen ?? '').trim()
          : (state.wireless24.wifiOpen ?? '').trim();
      return open == '1' ? t.enabled : t.disabled;
    }
    return t.disabled;
  }

  String _authLabel(AppLocalizations t, String code) {
    if (code == '0') {
      return t.authOpen;
    }
    if (code == '1') {
      return t.authWpaPsk;
    }
    if (code == '2') {
      return t.authWpa2Psk;
    }
    if (code == '3') {
      return t.authWpaWpa2Mixed;
    }
    if (code == '4') {
      return t.authWpa3Sae;
    }
    if (code == '5') {
      return t.authWpa23Mixed;
    }
    if (code == '6') {
      return t.authWep;
    }
    return _txt(code);
  }

  String _bandWidthLabel(AppLocalizations t, String code, bool is5g) {
    if (is5g) {
      if (code == '3') {
        return t.bandWidth80;
      }
      if (code == '4') {
        return t.bandWidth160;
      }
    } else if (code == '2') {
      return t.bandWidth2040;
    }
    if (code == '1') {
      return t.bandWidth40;
    }
    if (code == '0') {
      return t.bandWidth20;
    }
    return _txt(code);
  }

  String _channelText(String? channel, String? actualChannel) {
    final raw = (channel ?? '').trim();
    if (raw == 'auto') {
      final actual = (actualChannel ?? '').trim();
      return actual.isEmpty ? 'Auto' : 'Auto ($actual)';
    }
    return _txt(raw);
  }

  List<Widget> _bandWifiRows(
    AppLocalizations t,
    OverviewState state, {
    required bool is5g,
  }) {
    final String ssidText;
    final String broadcast;
    final String auth;
    final String channelText;
    final String bandWidth;
    final int clients;
    if (is5g) {
      final Wireless5gConfig main = state.wireless5g;
      ssidText = _txt(Base64Text.decode(main.ssid));
      broadcast = (main.broadcast ?? '').trim() == '1' ? t.on : t.off;
      auth = _authLabel(t, (main.authenticationType ?? '').trim());
      channelText = _channelText(main.channel, main.wifi5Channel);
      bandWidth = _bandWidthLabel(t, (main.bandWidth ?? '').trim(), true);
      clients = state.clients5gCount;
    } else {
      final WirelessConfig main = state.wireless24;
      ssidText = _txt(Base64Text.decode(main.ssid));
      broadcast = (main.broadcast ?? '').trim() == '1' ? t.on : t.off;
      auth = _authLabel(t, (main.authenticationType ?? '').trim());
      channelText = _channelText(main.channel, main.wifi24Channel);
      bandWidth = _bandWidthLabel(t, (main.bandWidth ?? '').trim(), false);
      clients = state.clients24Count;
    }
    return <Widget>[
      InfoRow(label: t.ssid, value: ssidText),
      InfoRow(
        label: t.status,
        value: _bandStatusLabel(t, state, is5g: is5g),
      ),
      InfoRow(label: t.broadcastLabel, value: broadcast),
      InfoRow(label: t.channel, value: channelText),
      InfoRow(label: t.bandWidth, value: bandWidth),
      InfoRow(label: t.authenticationType, value: auth),
      InfoRow(label: t.connectedClients, value: '$clients'),
    ];
  }

  Widget _groupHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 6),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall
            ?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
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
        if (state.successMessage == 'dial_connected') {
          context.showSnackBar(message: t.connected);
        }
        if (state.successMessage == 'dial_disconnected') {
          context.showSnackBar(message: t.disconnected);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }
        final connected = (state.sysStatus.networkStatus ?? '').trim() == '1';
        final dashboard = state.dashboard;
        final hasDashboard =
            dashboard.sentData != null ||
            dashboard.receiveData != null ||
            dashboard.sentSpeed != null ||
            dashboard.receiveSpeed != null ||
            dashboard.connections != null ||
            dashboard.rsrp != null;
        final wan = state.wanInfo;
        final hasMobileWan =
            _clean(wan.wanIp) != null ||
            _clean(wan.wanMac) != null ||
            _clean(wan.wanDns1) != null ||
            _clean(wan.wanDns2) != null ||
            _clean(wan.wanIpv6Ip) != null;
        final hasWiredWan =
            _clean(wan.wiredWanIp) != null ||
            _clean(wan.wiredWanGateway) != null;
        final hasWlanWan = _clean(wan.wlanWanIp) != null;
        final firmware =
            _clean(state.deviceInfo.fakeVersion) ??
            _txt(state.deviceInfo.realFwversion);

        return RefreshIndicator(
          onRefresh: () async {
            context.read<OverviewBloc>().add(const OverviewRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: <Color>[
                      theme.colorScheme.primaryContainer,
                      theme.colorScheme.secondaryContainer,
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      t.quickOverview,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('${t.loggedInAs}: ${session.username}'),
                    Text('${t.host}: ${session.host}'),
                    if (state.lastUpdated != null) ...<Widget>[
                      const SizedBox(height: 6),
                      Text('${t.lastUpdated}: ${state.lastUpdated!.toLocal()}'),
                    ],
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: <Widget>[
                        FilledButton.icon(
                          onPressed: state.actionLoading
                              ? null
                              : () {
                                  context.read<OverviewBloc>().add(
                                    const OverviewRefreshed(),
                                  );
                                },
                          icon: const Icon(Icons.refresh),
                          label: Text(t.refreshData),
                        ),
                        OutlinedButton.icon(
                          onPressed: state.actionLoading
                              ? null
                              : () {
                                  context.read<OverviewBloc>().add(
                                    OverviewDialToggled(!connected),
                                  );
                                },
                          icon: Icon(
                            connected ? Icons.cloud_off : Icons.cloud_done,
                          ),
                          label: Text(connected ? t.disconnect : t.connect),
                        ),
                      ],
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
                    children: <Widget>[
                      _signalTile(context, state),
                      MetricTile(
                        label: t.networkType,
                        value: _txt(state.sysStatus.networkTypeStr),
                        icon: Icons.cell_tower,
                      ),
                      MetricTile(
                        label: t.uptime,
                        value: _formatUptime(t, state.sysStatus.uptime),
                        icon: Icons.timer_outlined,
                      ),
                      MetricTile(
                        label: t.temperature,
                        value: _formatTemperature(
                          state.deviceInfo.deviceTemperature,
                        ),
                        icon: Icons.thermostat_outlined,
                        color: _temperatureColor(
                          state.deviceInfo.deviceTemperature,
                        ),
                      ),
                      MetricTile(
                        label: t.connection,
                        value: connected ? t.connected : t.disconnected,
                        icon: Icons.wifi_tethering,
                      ),
                      MetricTile(
                        label: t.connectedClients,
                        value: '${state.clients24Count + state.clients5gCount}',
                        icon: Icons.devices_outlined,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              if (hasDashboard)
                SectionCard(
                  title: t.dashboard,
                  trailing: IconButton(
                    icon: const Icon(Icons.code),
                    onPressed: () {
                      UiHelpers.showJsonDialog(
                        context,
                        title: t.dashboard,
                        data: dashboard.toJson(),
                      );
                    },
                  ),
                  child: Column(
                    children: <Widget>[
                      if (dashboard.sentData != null)
                        InfoRow(
                          label: t.sendData,
                          value: _txt(dashboard.sentData),
                        ),
                      if (dashboard.receiveData != null)
                        InfoRow(
                          label: t.receiveData,
                          value: _txt(dashboard.receiveData),
                        ),
                      if (dashboard.sentSpeed != null)
                        InfoRow(
                          label: t.sentSpeed,
                          value: _txt(dashboard.sentSpeed),
                        ),
                      if (dashboard.receiveSpeed != null)
                        InfoRow(
                          label: t.receiveSpeed,
                          value: _txt(dashboard.receiveSpeed),
                        ),
                      if (dashboard.connections != null)
                        InfoRow(
                          label: t.connections,
                          value: _txt(dashboard.connections),
                        ),
                      if (dashboard.rsrp != null)
                        InfoRow(label: t.rsrp, value: _txt(dashboard.rsrp)),
                    ],
                  ),
                ),
              SectionCard(
                title: t.deviceInfo,
                subtitle: t.details,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.deviceInfo,
                      data: state.deviceInfo.toJson(),
                    );
                  },
                ),
                child: Column(
                  children: <Widget>[
                    InfoRow(
                      label: 'Model',
                      value: _txt(state.deviceInfo.iduDevType).isNotEmpty
                          ? _txt(state.deviceInfo.iduDevType)
                          : _txt(state.sysStatus.iduDevType),
                    ),
                    InfoRow(
                      label: 'IMEI',
                      value: _txt(state.deviceInfo.moduleImei),
                    ),
                    InfoRow(label: 'Firmware', value: firmware),
                    InfoRow(label: t.imsi, value: _txt(state.deviceInfo.imsi)),
                    InfoRow(
                      label: t.iccid,
                      value: _txt(state.deviceInfo.iccid),
                    ),
                    InfoRow(
                      label: t.msisdn,
                      value: _txt(state.deviceInfo.deviceMsisdn),
                    ),
                    InfoRow(
                      label: t.deviceSn,
                      value: _txt(state.deviceInfo.deviceSn),
                    ),
                    InfoRow(
                      label: t.moduleSn,
                      value: _txt(state.deviceInfo.moduleSn),
                    ),
                    InfoRow(
                      label: t.memory,
                      value: _txt(state.deviceInfo.memory),
                    ),
                    InfoRow(
                      label: t.flash,
                      value: _txt(state.deviceInfo.flashTotal),
                    ),
                    InfoRow(label: t.simCard, value: _simLabel(t, state)),
                    InfoRow(
                      label: t.operator,
                      value: _txt(state.sysStatus.networkOperator),
                    ),
                    InfoRow(label: t.roaming, value: _roamingLabel(t, state)),
                    InfoRow(
                      label: t.dataSwitch,
                      value: _dataSwitchLabel(t, state),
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
                      data: state.wanInfo.toJson(),
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    if (hasMobileWan) ...<Widget>[
                      _groupHeader(context, t.mobileWan),
                      InfoRow(label: 'WAN IP', value: _txt(wan.wanIp)),
                      InfoRow(label: t.wanMac, value: _txt(wan.wanMac)),
                      InfoRow(label: t.gateway, value: _txt(wan.wanGateway)),
                      InfoRow(label: t.dns, value: _txt(wan.wanDns1)),
                      InfoRow(label: t.dns2, value: _txt(wan.wanDns2)),
                      InfoRow(label: t.ipv6, value: _txt(wan.wanIpv6Ip)),
                      InfoRow(label: t.ipv6Dns, value: _txt(wan.wanIpv6Dns)),
                      InfoRow(label: t.ipv6Dns2, value: _txt(wan.wanIpv6Dns2)),
                    ],
                    if (hasWiredWan) ...<Widget>[
                      _groupHeader(context, t.wiredWan),
                      InfoRow(label: 'WAN IP', value: _txt(wan.wiredWanIp)),
                      InfoRow(
                        label: t.netmask,
                        value: _txt(wan.wiredWanNetmask),
                      ),
                      InfoRow(
                        label: t.gateway,
                        value: _txt(wan.wiredWanGateway),
                      ),
                      InfoRow(label: t.wanMac, value: _txt(wan.wiredWanMac)),
                      InfoRow(label: t.dns, value: _txt(wan.wiredWanDns)),
                      InfoRow(label: t.dns2, value: _txt(wan.wiredWanDns2)),
                    ],
                    if (hasWlanWan) ...<Widget>[
                      _groupHeader(context, t.wlanWan),
                      InfoRow(label: 'WAN IP', value: _txt(wan.wlanWanIp)),
                      InfoRow(
                        label: t.netmask,
                        value: _txt(wan.wlanWanNetmask),
                      ),
                      InfoRow(
                        label: t.gateway,
                        value: _txt(wan.wlanWanGateway),
                      ),
                      InfoRow(label: t.wanMac, value: _txt(wan.wlanWanMac)),
                      InfoRow(label: t.dns, value: _txt(wan.wlanWanDns)),
                      InfoRow(label: t.dns2, value: _txt(wan.wlanWanDns2)),
                    ],
                    if (!hasMobileWan && !hasWiredWan && !hasWlanWan)
                      InfoRow(label: 'WAN IP', value: _txt(wan.wanIp)),
                  ],
                ),
              ),
              if (state.multiWan.isNotEmpty)
                SectionCard(
                  title: t.multiWanInfo,
                  child: Column(
                    children: <Widget>[
                      for (final entry in state.multiWan)
                        InfoRow(
                          label: _txt(entry.name ?? entry.apn),
                          value: '${_txt(entry.ip)} • ${_txt(entry.status)}',
                        ),
                    ],
                  ),
                ),
              if (state.multiWired.isNotEmpty)
                SectionCard(
                  title: t.multiWiredWanInfo,
                  child: Column(
                    children: <Widget>[
                      for (final entry in state.multiWired)
                        InfoRow(
                          label: _txt(entry.name),
                          value: '${_txt(entry.ip)} • ${_txt(entry.status)}',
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
                        'wifi24': state.wireless24.toJson(),
                        'wifi5': state.wireless5g.toJson(),
                      },
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _groupHeader(context, t.wifi24g),
                    ..._bandWifiRows(t, state, is5g: false),
                    _groupHeader(context, t.wifi5g),
                    ..._bandWifiRows(t, state, is5g: true),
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
