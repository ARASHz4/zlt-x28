import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class SystemDeviceScreen extends StatelessWidget {
  const SystemDeviceScreen({super.key});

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

  List<String> _negotiationRates(String? raw) {
    final text = (raw ?? '').trim();
    if (text.isEmpty) {
      return const <String>[];
    }
    return text
        .split(',')
        .map((part) {
          return part.trim();
        })
        .where((part) {
          return part.isNotEmpty;
        })
        .toList();
  }

  String _memoryText(String? raw) {
    final text = (raw ?? '').trim();
    if (text.isEmpty) {
      return '-';
    }
    final parts = text.split(',');
    if (parts.length >= 2) {
      return '${parts[1].trim()} / ${parts[0].trim()}';
    }
    return text;
  }

  String _flashText(dynamic info) {
    final total = _txtRaw(info.flashTotal);
    final available = _txtRaw(info.flashAvaileble);
    if (total.isEmpty && available.isEmpty) {
      return '-';
    }
    return '$available / $total';
  }

  String _txtRaw(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<SystemBloc, SystemState>(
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
            context.read<SystemBloc>().add(const SystemRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.systemInfo,
                trailing: IconButton(
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.systemInfo,
                      data: state.sysInfo.toJson(),
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: 'Device Name',
                      value: _txt(state.sysInfo.deviceName),
                    ),
                    InfoRow(
                      label: 'Model',
                      value: _txt(state.sysInfo.modelName),
                    ),
                    InfoRow(
                      label: 'Language',
                      value: _txt(state.sysInfo.language),
                    ),
                    InfoRow(
                      label: 'Uptime',
                      value: _txt(state.sysInfo.realtimeTime),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.device,
                trailing: IconButton(
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.device,
                      data: state.deviceInfo.toJson(),
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: 'Model',
                      value: _txt(
                        state.deviceInfo.boardType ??
                            state.deviceInfo.iduDevType,
                      ),
                    ),
                    InfoRow(
                      label: 'Firmware',
                      value: _txt(state.deviceInfo.fakeVersion),
                    ),
                    InfoRow(
                      label: 'Real Version',
                      value: _txt(state.deviceInfo.realFwversion),
                    ),
                    InfoRow(
                      label: 'HW Version',
                      value: _txt(state.deviceInfo.hwversion),
                    ),
                    InfoRow(
                      label: 'Config Version',
                      value: _txt(state.deviceInfo.configVersion),
                    ),
                    InfoRow(
                      label: 'Build Date',
                      value: _txt(state.deviceInfo.buildDate),
                    ),
                    InfoRow(
                      label: 'Git Branch',
                      value: _txt(state.deviceInfo.gitBranch),
                    ),
                    InfoRow(
                      label: 'Git Commit',
                      value: _txt(state.deviceInfo.gitSha),
                    ),
                    InfoRow(
                      label: 'Device SN',
                      value: _txt(state.deviceInfo.deviceSn),
                    ),
                    InfoRow(
                      label: 'SIM Slot',
                      value: _txt(state.deviceInfo.simSlot),
                    ),
                    InfoRow(
                      label: 'IMEI',
                      value: _txt(state.deviceInfo.moduleImei),
                    ),
                    InfoRow(label: 'IMSI', value: _txt(state.deviceInfo.imsi)),
                    InfoRow(
                      label: 'ICCID',
                      value: _txt(state.deviceInfo.iccid),
                    ),
                    InfoRow(
                      label: 'MSISDN',
                      value: _txt(state.deviceInfo.deviceMsisdn),
                    ),
                    InfoRow(
                      label: 'Module SN',
                      value: _txt(state.deviceInfo.moduleSn),
                    ),
                    InfoRow(
                      label: 'MAC',
                      value: _txt(state.deviceInfo.macAddress),
                    ),
                    InfoRow(
                      label: 'Temperature',
                      value:
                          '${_txt(state.deviceInfo.deviceTemperature)}'
                          '${state.deviceInfo.deviceTemperature == null ? '' : ' °C'}',
                    ),
                    InfoRow(
                      label: 'CPU',
                      value: _txt(state.deviceInfo.cpuUsage),
                    ),
                    InfoRow(
                      label: 'Memory',
                      value: _memoryText(state.deviceInfo.memory),
                    ),
                    InfoRow(
                      label: 'Flash',
                      value: _flashText(state.deviceInfo),
                    ),
                    for (
                      var i = 0;
                      i <
                          _negotiationRates(state.deviceInfo.negotiattonRate)
                              .length;
                      i++
                    )
                      InfoRow(
                        label: 'Negotiation Rate ${i + 1}',
                        value:
                            '${_negotiationRates(state.deviceInfo.negotiattonRate)[i]} Mbps',
                      ),
                  ],
                ),
              ),
              SectionCard(
                title: t.deviceVersion,
                trailing: IconButton(
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.deviceVersion,
                      data: state.versionInfo.toJson(),
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: 'Web Version',
                      value: _txt(state.versionInfo.webuiVersion),
                    ),
                    InfoRow(
                      label: 'UI Version',
                      value: _txt(state.versionInfo.uiVersion),
                    ),
                    InfoRow(
                      label: 'Software',
                      value: _txt(state.versionInfo.softwareVersion),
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
