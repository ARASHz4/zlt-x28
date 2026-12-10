import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/auto_upgrade.dart';
import 'package:zlt_x28/models/fota.dart';

class SystemUpgradeScreen extends StatefulWidget {
  const SystemUpgradeScreen({super.key});

  @override
  State<SystemUpgradeScreen> createState() {
    return _SystemUpgradeScreenState();
  }
}

class _SystemUpgradeScreenState extends State<SystemUpgradeScreen> {
  final Map<String, Map<String, TextEditingController>> _genControllers =
      <String, Map<String, TextEditingController>>{};
  final Map<String, bool> _genSwitches = <String, bool>{};
  String _firmwareName = '';
  String _firmwarePath = '';
  String _configName = '';
  String _configPath = '';
  bool _seeded = false;

  @override
  void dispose() {
    _disposeGenControllers();
    super.dispose();
  }

  void _disposeGenControllers() {
    for (final section in _genControllers.values) {
      for (final controller in section.values) {
        controller.dispose();
      }
    }
    _genControllers.clear();
  }

  void _seedGenSection(
    String id,
    Map<String, dynamic> raw,
    List<String> fields,
    List<String> switchKeys,
  ) {
    final section = <String, TextEditingController>{};
    for (final field in fields) {
      section[field] = TextEditingController(text: _rawStrData(raw[field]));
    }
    _genControllers[id] = section;
    for (final key in switchKeys) {
      _genSwitches['$id:$key'] = _isOn(raw[key]);
    }
  }

  String _rawStrData(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  Map<String, dynamic> _buildGenData(String id, Map<String, dynamic> raw) {
    final data = _withoutMeta(raw);
    final section = _genControllers[id] ?? <String, TextEditingController>{};
    for (final entry in section.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    return data;
  }

  Widget _genSectionCard(
    BuildContext context, {
    required String title,
    required String id,
    required List<String> fields,
    required List<String> switchKeys,
    required bool busy,
    required VoidCallback onApply,
  }) {
    final t = AppLocalizations.of(context)!;
    final section = _genControllers[id] ?? <String, TextEditingController>{};
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final key in switchKeys)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(key),
              value: _genSwitches['$id:$key'] ?? false,
              onChanged: busy
                  ? null
                  : (value) {
                      setState(() {
                        _genSwitches['$id:$key'] = value;
                      });
                    },
            ),
          for (final field in fields) ...[
            TextField(
              controller: section[field],
              enabled: !busy,
              obscureText: field.toLowerCase().contains('pass'),
              decoration: InputDecoration(labelText: field),
            ),
            const SizedBox(height: 12),
          ],
          FilledButton.icon(
            onPressed: busy ? null : onApply,
            icon: const Icon(Icons.save_outlined),
            label: Text(busy ? t.loading : t.applySettings),
          ),
        ],
      ),
    );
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

  bool _isOn(dynamic value) {
    if (value == true) {
      return true;
    }
    final text = _txtRaw(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  String _txtRaw(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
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

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }
    _disposeGenControllers();
    _seedGenSection(
      'fota',
      state.fota.toJson(),
      <String>[
        'url',
        'username',
        'password',
        'serverRule',
        'checkTime',
        'idleTime',
        'backupUrl',
      ],
      <String>['fotaSwitch'],
    );
    _seedGenSection(
      'autoUpgrade',
      state.autoUpgrade.toJson(),
      <String>[],
      <String>['autoValue'],
    );
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<SystemBloc, SystemState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'saved') {
          context.showSnackBar(message: t.saved);
          _seeded = false;
        }
        if (state.successMessage == 'detection_done') {
          context.showSnackBar(message: t.detectionDone);
        }
        if (state.successMessage == 'upgrade_done') {
          context.showSnackBar(message: t.upgradeDone);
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

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<SystemBloc>().add(const SystemRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.upgradeSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: t.latestVersion,
                      value: _txt(state.detectionVersion.ver),
                    ),
                    InfoRow(
                      label: 'realver',
                      value: _txt(state.detectionVersion.realver),
                    ),
                    InfoRow(
                      label: 'url',
                      value: _txt(state.detectionVersion.url),
                    ),
                    InfoRow(
                      label: 'auto_grade',
                      value: _txt(state.detectionVersion.autoGrade),
                    ),
                    if (state.upgradeStatus != null) ...<Widget>[
                      const SizedBox(height: 12),
                      const LinearProgressIndicator(),
                      const SizedBox(height: 8),
                      Text(
                        state.upgradeStatus == 'upgrading'
                            ? t.upgradingLabel
                            : t.downloadingLabel,
                      ),
                    ],
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        OutlinedButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const DetectionRequested(),
                                  );
                                },
                          icon: const Icon(Icons.search),
                          label: Text(t.detectUpgrade),
                        ),
                        FilledButton.icon(
                          onPressed: busy
                              ? null
                              : () async {
                                  final confirmed = await showDialog<bool>(
                                    context: context,
                                    builder: (dialogContext) {
                                      return AlertDialog(
                                        title: Text(t.upgradeNow),
                                        content: Text(t.deleteMessageConfirm),
                                        actions: <Widget>[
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
                                  if (confirmed == true && context.mounted) {
                                    context.read<SystemBloc>().add(
                                      const UpgradeNowRequested(),
                                    );
                                  }
                                },
                          icon: const Icon(Icons.system_update_outlined),
                          label: Text(t.upgradeNow),
                        ),
                      ],
                    ),
                    _genSectionCard(
                      context,
                      title: t.autoUpgrade,
                      id: 'autoUpgrade',
                      fields: const <String>[],
                      switchKeys: const <String>['autoValue'],
                      busy: busy,
                      onApply: () {
                        final data = _buildGenData(
                          'autoUpgrade',
                          state.autoUpgrade.toJson(),
                        );
                        data['autoValue'] =
                            (_genSwitches['autoUpgrade:autoValue'] ?? false)
                            ? '1'
                            : '0';
                        context.read<SystemBloc>().add(
                          AutoUpgradeApplied(AutoUpgrade.fromJson(data)),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _genSectionCard(
                      context,
                      title: t.fotaSettings,
                      id: 'fota',
                      fields: const <String>[
                        'url',
                        'username',
                        'password',
                        'serverRule',
                        'checkTime',
                        'idleTime',
                        'backupUrl',
                      ],
                      switchKeys: const <String>['fotaSwitch'],
                      busy: busy,
                      onApply: () {
                        final fotaOn = _genSwitches['fota:fotaSwitch'] ?? false;
                        final urlText =
                            _genControllers['fota']?['url']?.text.trim() ?? '';
                        if (fotaOn && urlText.isEmpty) {
                          context.showError(message: t.requiredField);
                          return;
                        }
                        final data = _buildGenData('fota', state.fota.toJson());
                        data['fotaSwitch'] =
                            (_genSwitches['fota:fotaSwitch'] ?? false)
                            ? '1'
                            : '0';
                        context.read<SystemBloc>().add(
                          FotaApplied(Fota.fromJson(data)),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.firmwareUpload,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    InfoRow(label: t.selectFile, value: _txt(_firmwareName)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        OutlinedButton.icon(
                          onPressed: busy
                              ? null
                              : () async {
                                  final picked = await FilePicker.pickFiles(
                                    type: FileType.any,
                                  );
                                  if (picked.isEmpty) {
                                    return;
                                  }
                                  final file = picked.first;
                                  final path = file.path;
                                  if (path == null || !context.mounted) {
                                    return;
                                  }
                                  final fwSize = await File(path).length();
                                  if (!context.mounted) {
                                    return;
                                  }
                                  if (fwSize > 100 * 1024 * 1024) {
                                    context.showError(message: t.invalidNumber);
                                    return;
                                  }
                                  setState(() {
                                    _firmwarePath = path;
                                    _firmwareName = file.name;
                                  });
                                },
                          icon: const Icon(Icons.folder_open_outlined),
                          label: Text(t.selectFile),
                        ),
                        FilledButton.icon(
                          onPressed: busy || _firmwarePath.isEmpty
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    FirmwareUploadRequested(
                                      path: _firmwarePath,
                                      name: _firmwareName,
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.upload_outlined),
                          label: Text(t.uploadLabel),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.configUpdateTitle,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    InfoRow(label: t.selectFile, value: _txt(_configName)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        OutlinedButton.icon(
                          onPressed: busy
                              ? null
                              : () async {
                                  final picked = await FilePicker.pickFiles(
                                    type: FileType.any,
                                  );
                                  if (picked.isEmpty) {
                                    return;
                                  }
                                  final file = picked.first;
                                  final path = file.path;
                                  if (path == null || !context.mounted) {
                                    return;
                                  }
                                  final cfgSize = await File(path).length();
                                  if (!context.mounted) {
                                    return;
                                  }
                                  if (cfgSize > 24 * 1024 * 1024) {
                                    context.showError(message: t.invalidNumber);
                                    return;
                                  }
                                  setState(() {
                                    _configPath = path;
                                    _configName = file.name;
                                  });
                                },
                          icon: const Icon(Icons.folder_open_outlined),
                          label: Text(t.selectFile),
                        ),
                        FilledButton.icon(
                          onPressed: busy || _configPath.isEmpty
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    ConfigUpdateRequested(
                                      path: _configPath,
                                      name: _configName,
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.upload_outlined),
                          label: Text(t.uploadLabel),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.calibration,
                child: Column(
                  children: [
                    InfoRow(label: 'LTE', value: _txt(state.lteCal)),
                    InfoRow(label: 'NR', value: _txt(state.nrCal)),
                    InfoRow(label: 'WCDMA', value: _txt(state.wcdmaCal)),
                    InfoRow(label: 'ENDC', value: _txt(state.endcInfo)),
                    for (final entry in state.mountInfo)
                      InfoRow(
                        label: _txt(entry.target ?? entry.source),
                        value: _txt(entry.fstype ?? entry.source),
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
