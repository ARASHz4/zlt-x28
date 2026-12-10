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
                      label: 'IMEI',
                      value: _txt(state.deviceInfo.moduleImei),
                    ),
                    InfoRow(
                      label: 'FW Version',
                      value: _txt(state.deviceInfo.realFwversion),
                    ),
                    InfoRow(
                      label: 'HW Version',
                      value: _txt(state.deviceInfo.moduleHwversion),
                    ),
                    InfoRow(
                      label: 'MAC',
                      value: _txt(state.deviceInfo.macAddress),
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
