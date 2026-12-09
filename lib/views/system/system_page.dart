import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/system_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class SystemPage extends StatelessWidget {
  const SystemPage({super.key, required this.client});

  final BaseHttpClient client;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SystemBloc>(
      create: (context) {
        return SystemBloc(
          deviceApi: DeviceApi(client),
          networkApi: NetworkApi(client),
          systemApi: SystemApi(client),
        )..add(const SystemStarted());
      },
      child: const _SystemView(),
    );
  }
}

class _SystemView extends StatefulWidget {
  const _SystemView();

  @override
  State<_SystemView> createState() {
    return _SystemViewState();
  }
}

class _SystemViewState extends State<_SystemView> {
  bool _dataEnabled = false;
  bool _roamingEnabled = false;
  bool _seeded = false;
  final Map<String, TextEditingController> _apnControllers =
      <String, TextEditingController>{};

  @override
  void dispose() {
    for (final controller in _apnControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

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

  String _txtRaw(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  bool _isOn(dynamic value) {
    if (value == true) {
      return true;
    }
    final text = _txtRaw(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  String _onOff(AppLocalizations t, dynamic value) {
    if (_isOn(value)) {
      return t.on;
    }
    return t.off;
  }

  bool _isMetaKey(String key) {
    return key == 'success' || key == 'cmd' || key == 'message';
  }

  Map<String, dynamic> _withoutMeta(Map<String, dynamic> data) {
    final result = <String, dynamic>{};
    for (final entry in data.entries) {
      if (_isMetaKey(entry.key)) {
        continue;
      }
      result[entry.key] = entry.value;
    }
    return result;
  }

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }
    _dataEnabled = _isOn(state.dataSwitch['data_switch']);
    _roamingEnabled = _isOn(state.roaming['roamingEnable']);

    for (final controller in _apnControllers.values) {
      controller.dispose();
    }
    _apnControllers.clear();
    for (final entry in state.apn.entries) {
      if (_isMetaKey(entry.key)) {
        continue;
      }
      _apnControllers[entry.key] = TextEditingController(
        text: _txtRaw(entry.value),
      );
    }
    _seeded = true;
  }

  dynamic _convertApnValue(dynamic original, String text) {
    if (original is int) {
      final parsed = int.tryParse(text.trim());
      if (parsed != null) {
        return parsed;
      }
      return text.trim();
    }
    if (original is bool) {
      final lowered = text.trim().toLowerCase();
      return lowered == '1' ||
          lowered == 'true' ||
          lowered == 'on' ||
          lowered == 'yes';
    }
    return text.trim();
  }

  Future<void> _confirmReboot(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.rebootDevice),
          content: Text(t.rebootConfirm),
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
      context.read<SystemBloc>().add(const SystemRebootRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<SystemBloc, SystemState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'reboot') {
          context.showSnackBar(message: 'Reboot command sent');
        }
        if (state.successMessage == 'data_switch') {
          context.showSnackBar(message: t.dataSwitchApplied);
          _seeded = false;
        }
        if (state.successMessage == 'roaming') {
          context.showSnackBar(message: t.roamingApplied);
          _seeded = false;
        }
        if (state.successMessage == 'apn') {
          context.showSnackBar(message: t.apnApplied);
          _seeded = false;
        }
        if (!state.loading) {
          _seedFromState(state);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }

        final busy = state.actionLoading;
        final currentDataSwitch = _onOff(t, state.dataSwitch['data_switch']);

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<SystemBloc>().add(const SystemRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.systemInfo,
                trailing: IconButton(
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.systemInfo,
                      data: state.sysInfo,
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: 'Device Name',
                      value: _txt(state.sysInfo['device_name']),
                    ),
                    InfoRow(
                      label: 'Model',
                      value: _txt(state.sysInfo['model_name']),
                    ),
                    InfoRow(
                      label: 'Language',
                      value: _txt(state.sysInfo['Language']),
                    ),
                    InfoRow(
                      label: 'Uptime',
                      value: _txt(state.sysInfo['realtime_time']),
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
                      data: state.deviceInfo,
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: 'IMEI',
                      value: _txt(state.deviceInfo['module_imei']),
                    ),
                    InfoRow(
                      label: 'FW Version',
                      value: _txt(state.deviceInfo['real_fwversion']),
                    ),
                    InfoRow(
                      label: 'HW Version',
                      value: _txt(state.deviceInfo['module_hwversion']),
                    ),
                    InfoRow(
                      label: 'MAC',
                      value: _txt(state.deviceInfo['mac_address']),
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
                      data: state.versionInfo,
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: 'Web Version',
                      value: _txt(state.versionInfo['WEBUI_VERSION']),
                    ),
                    InfoRow(
                      label: 'UI Version',
                      value: _txt(state.versionInfo['UI_VERSION']),
                    ),
                    InfoRow(
                      label: 'Software',
                      value: _txt(state.versionInfo['SOFTWARE_VERSION']),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.mobileSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: '${t.dataSwitch} (${t.currentSettings})',
                      value: currentDataSwitch,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.dataSwitch),
                      value: _dataEnabled,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _dataEnabled = value;
                              });
                            },
                    ),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(state.dataSwitch);
                              data['data_switch'] = _dataEnabled ? '1' : '0';
                              context.read<SystemBloc>().add(
                                DataSwitchApplied(data),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 1),
                    const SizedBox(height: 8),
                    InfoRow(
                      label: '${t.roaming} (${t.currentSettings})',
                      value: _onOff(t, state.roaming['roamingEnable']),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.roaming),
                      value: _roamingEnabled,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _roamingEnabled = value;
                              });
                            },
                    ),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(state.roaming);
                              data['roamingEnable'] = _roamingEnabled
                                  ? '1'
                                  : '0';
                              context.read<SystemBloc>().add(
                                RoamingApplied(data),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.apnConfig,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.apnConfig,
                      data: state.apn,
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: _apnControllers.isEmpty
                    ? Text(t.noData)
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final entry in _apnControllers.entries) ...[
                            TextField(
                              controller: entry.value,
                              enabled: !busy,
                              decoration: InputDecoration(
                                labelText: entry.key,
                                border: const OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                          FilledButton.icon(
                            onPressed: busy
                                ? null
                                : () {
                                    final data = _withoutMeta(state.apn);
                                    for (final entry
                                        in _apnControllers.entries) {
                                      data[entry.key] = _convertApnValue(
                                        state.apn[entry.key],
                                        entry.value.text,
                                      );
                                    }
                                    context.read<SystemBloc>().add(
                                      ApnApplied(data),
                                    );
                                  },
                            icon: const Icon(Icons.save_outlined),
                            label: Text(busy ? t.loading : t.applySettings),
                          ),
                        ],
                      ),
              ),
              SectionCard(
                title: t.dangerZone,
                subtitle: t.systemTools,
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.error,
                      foregroundColor: Theme.of(context).colorScheme.onError,
                    ),
                    onPressed: state.actionLoading
                        ? null
                        : () {
                            _confirmReboot(context);
                          },
                    icon: const Icon(Icons.restart_alt),
                    label: Text(
                      state.actionLoading ? t.loading : t.rebootDevice,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
