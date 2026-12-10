import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class NetworkStatusScreen extends StatelessWidget {
  const NetworkStatusScreen({super.key});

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

  String _onOff(AppLocalizations t, dynamic value) {
    final text = value?.toString().trim().toLowerCase() ?? '';
    final on = value == true || value == 1 || text == '1' || text == 'true';
    return on ? t.on : t.off;
  }

  String _paired(dynamic first, dynamic second) {
    final a = _txt(first);
    final b = _txt(second);
    if (b == '-') {
      return a;
    }
    return '$a / $b';
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<NetworkBloc, NetworkState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'connect') {
          context.showSnackBar(message: '\${t.connect}: OK');
        }
        if (state.successMessage == 'disconnect') {
          context.showSnackBar(message: '\${t.disconnect}: OK');
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }
        final busy = state.actionLoading;

        return RefreshIndicator(
          onRefresh: () async {
            context.read<NetworkBloc>().add(const NetworkRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.networkControl,
                subtitle: t.actions,
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<NetworkBloc>().add(
                                const NetworkConnectRequested(),
                              );
                            },
                      icon: const Icon(Icons.link),
                      label: Text(t.connect),
                    ),
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<NetworkBloc>().add(
                                const NetworkDisconnectRequested(),
                              );
                            },
                      icon: const Icon(Icons.link_off),
                      label: Text(t.disconnect),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.wanInfo,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.wanInfo,
                      data: state.wan.toJson(),
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(label: t.ipAddress, value: _txt(state.wan.wanIp)),
                    InfoRow(
                      label: t.gateway,
                      value: _txt(state.wan.wanGateway),
                    ),
                    InfoRow(label: t.dns, value: _txt(state.wan.wanDns1)),
                    InfoRow(
                      label: t.subnetMask,
                      value: _txt(state.wan.wanNetmask),
                    ),
                    InfoRow(label: t.status, value: _txt(state.wan.wanStatus)),
                  ],
                ),
              ),
              SectionCard(
                title: t.lanInfo,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.lanInfo,
                      data: state.lan.toJson(),
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(label: t.ipAddress, value: _txt(state.lan.lanIp)),
                    InfoRow(
                      label: t.subnetMask,
                      value: _txt(state.lan.lanNetmask),
                    ),
                    InfoRow(label: t.macAddress, value: _txt(state.lan.lanMac)),
                    InfoRow(
                      label: 'DHCP',
                      value: _onOff(t, state.lan.lanDhcpEnable),
                    ),
                    InfoRow(
                      label: t.ipBegin,
                      value: _txt(state.lan.dhcpStartIp),
                    ),
                    InfoRow(label: t.ipEnd, value: _txt(state.lan.dhcpEndIp)),
                    InfoRow(
                      label: t.interface,
                      value: _txt(state.lan.lanRealIface),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.lteStatus,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.lteStatus,
                      data: state.signal.toJson(),
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: t.networkType,
                      value: _txt(state.signal.networkTypeStr),
                    ),
                    InfoRow(
                      label: t.rsrp,
                      value:
                          '${_paired(state.signal.rsrp, state.signal.rsrp5g)} dBm',
                    ),
                    InfoRow(
                      label: t.rssi,
                      value:
                          '${_paired(state.signal.rssi, state.signal.rssi5g)} dBm',
                    ),
                    InfoRow(
                      label: t.rsrq,
                      value:
                          '${_paired(state.signal.rsrq, state.signal.rsrq5g)} dB',
                    ),
                    InfoRow(
                      label: t.sinr,
                      value:
                          '${_paired(state.signal.sinr, state.signal.sinr5g)} dB',
                    ),
                    InfoRow(
                      label: t.pci,
                      value: _paired(state.signal.pci, state.signal.pci5g),
                    ),
                    InfoRow(
                      label: t.freq,
                      value: _paired(state.signal.freq, state.signal.freq5g),
                    ),
                    InfoRow(
                      label: t.band,
                      value: _paired(
                        state.signal.currentband,
                        state.signal.currentband5g,
                      ),
                    ),
                    InfoRow(
                      label: t.cellId,
                      value: _paired(
                        state.signal.cellId,
                        state.signal.cellId5g,
                      ),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.dhcpClients,
                child: state.dhcpClients.isEmpty
                    ? Text(t.noData)
                    : Column(
                        children: [
                          for (final client in state.dhcpClients)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(Icons.devices_outlined),
                              title: Text(_txt(client.hostname)),
                              subtitle: Text(
                                '${_txt(client.ip)} - ${_txt(client.mac)}',
                              ),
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
