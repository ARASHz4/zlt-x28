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
    if (text.isEmpty) {
      return '-';
    }
    return text;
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
                      data: state.wan,
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: t.ipAddress,
                      value: _txt(state.wan['wan_ip']),
                    ),
                    InfoRow(
                      label: t.gateway,
                      value: _txt(state.wan['wan_gateway']),
                    ),
                    InfoRow(label: t.dns, value: _txt(state.wan['wan_dns1'])),
                    InfoRow(
                      label: t.subnetMask,
                      value: _txt(state.wan['wan_netmask']),
                    ),
                    InfoRow(
                      label: t.status,
                      value: _txt(state.wan['wan_status']),
                    ),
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
                      data: state.lan,
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: t.ipAddress,
                      value: _txt(state.lan['lan_ip']),
                    ),
                    InfoRow(
                      label: t.subnetMask,
                      value: _txt(state.lan['lan_netmask']),
                    ),
                    InfoRow(
                      label: t.macAddress,
                      value: _txt(state.lan['lan_mac']),
                    ),
                    InfoRow(
                      label: 'DHCP',
                      value: _txt(state.lan['lan_dhcp_enable']),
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
                      data: state.lte,
                    );
                  },
                ),
                child: state.lte.isEmpty
                    ? Text(t.noData)
                    : Column(
                        children: state.lte.entries.take(12).map((e) {
                          return InfoRow(label: e.key, value: _txt(e.value));
                        }).toList(),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
