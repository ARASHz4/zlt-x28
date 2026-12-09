import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/http/system_api.dart';
import 'package:zlt_x28/views/login/login_page.dart';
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
  final Map<String, Map<String, TextEditingController>> _genControllers =
      <String, Map<String, TextEditingController>>{};
  final Map<String, bool> _genSwitches = <String, bool>{};
  bool _adbOn = false;
  bool _telnetOn = false;
  bool _sshOn = false;
  bool _unormalOn = false;
  bool _tr069LogOn = false;
  String _sfpValue = '0';
  bool _lightsOn = false;
  final TextEditingController _lightsStartController = TextEditingController();
  final TextEditingController _lightsEndController = TextEditingController();
  bool _wifiSchedOn = false;
  final TextEditingController _wifiOnTimeController = TextEditingController();
  final TextEditingController _wifiOffTimeController = TextEditingController();
  bool _restartOn = false;
  final TextEditingController _restartTimeController = TextEditingController();
  final TextEditingController _restartWeekController = TextEditingController();
  String _modemLogOutput = '0';
  final TextEditingController _logSizeController = TextEditingController();
  final TextEditingController _pingHostController = TextEditingController();
  final TextEditingController _pingTimesController = TextEditingController(
    text: '4',
  );
  final TextEditingController _traceHostController = TextEditingController();
  final TextEditingController _tracePortController = TextEditingController(
    text: '-1',
  );
  final TextEditingController _tcpdumpIfaceController = TextEditingController();
  bool _remoteCapOn = false;
  final TextEditingController _remoteCapPortController =
      TextEditingController();
  List<Map<String, dynamic>> _multiApnEntries = <Map<String, dynamic>>[];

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
              decoration: InputDecoration(
                labelText: field,
                border: const OutlineInputBorder(),
              ),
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

  Future<Map<String, String>?> _showCredDialog(
    BuildContext context, {
    required String title,
    required List<String> labels,
  }) async {
    final t = AppLocalizations.of(context)!;
    final controllers = <String, TextEditingController>{};
    for (final key in labels) {
      controllers[key] = TextEditingController();
    }
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final key in labels) ...[
                  TextField(
                    controller: controllers[key],
                    obscureText:
                        key.contains(t.oldPassword) ||
                        key.contains(t.newPassword) ||
                        key.contains(t.confirmPassword),
                    decoration: InputDecoration(
                      labelText: key,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop();
              },
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () {
                final values = <String, String>{};
                for (final entry in controllers.entries) {
                  values[entry.key] = entry.value.text.trim();
                }
                dialogContext.navigatorPop(values);
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    for (final controller in controllers.values) {
      controller.dispose();
    }
    return result;
  }

  Future<void> _changePassword(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final values = await _showCredDialog(
      context,
      title: t.changePasswordTitle,
      labels: <String>[t.oldPassword, t.newPassword, t.confirmPassword],
    );
    if (values == null || !mounted || !context.mounted) {
      return;
    }
    final oldPass = values[t.oldPassword] ?? '';
    final newPass = values[t.newPassword] ?? '';
    final confirmPass = values[t.confirmPassword] ?? '';
    if (oldPass.isEmpty || newPass.isEmpty || newPass != confirmPass) {
      context.showError(message: t.requiredField);
      return;
    }
    context.read<SystemBloc>().add(
      PasswdChanged(<String, dynamic>{
        'old_passwd': base64Encode(utf8.encode(oldPass)),
        'newPasswd': base64Encode(utf8.encode(newPass)),
        'subcmd': 0,
      }),
    );
  }

  Future<void> _changeUsername(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final values = await _showCredDialog(
      context,
      title: t.changeUsernameTitle,
      labels: <String>[t.oldUsername, t.newUsername, t.confirmUsername],
    );
    if (values == null || !mounted || !context.mounted) {
      return;
    }
    final oldName = values[t.oldUsername] ?? '';
    final newName = values[t.newUsername] ?? '';
    final confirmName = values[t.confirmUsername] ?? '';
    if (oldName.isEmpty || newName.isEmpty || newName != confirmName) {
      context.showError(message: t.requiredField);
      return;
    }
    context.read<SystemBloc>().add(
      UsernameChanged(<String, dynamic>{
        'oldUsername': oldName,
        'newUsername': newName,
        'subcmd': 0,
      }),
    );
  }

  Future<void> _confirmRestoreFactory(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.restoreFactory),
          content: Text(t.restoreWarning),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop(false);
              },
              child: Text(t.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(dialogContext).colorScheme.error,
                foregroundColor: Theme.of(dialogContext).colorScheme.onError,
              ),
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
      context.read<SystemBloc>().add(const RestoreFactoryRequested());
    }
  }

  Future<void> _goToLogin() async {
    await SessionStorage().clear();
    if (!mounted) {
      return;
    }
    context.navigatorPushAndRemoveUntil(screen: const LoginPage());
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Future<Map<String, dynamic>?> _showMultiApnDialog(
    BuildContext context,
    Map<String, dynamic>? initial,
  ) async {
    final t = AppLocalizations.of(context)!;
    final profileController = TextEditingController(
      text: _rawStrData(initial?['apnProfileName']),
    );
    final apnNameController = TextEditingController(
      text: _rawStrData(initial?['apnName']),
    );
    final mtuController = TextEditingController(
      text: _rawStrData(initial?['apnMTU']),
    );
    final pppTypeController = TextEditingController(
      text: _rawStrData(initial?['pppType']),
    );
    final authTypeController = TextEditingController(
      text: _rawStrData(initial?['authType']),
    );
    final usernameController = TextEditingController(
      text: _rawStrData(initial?['pppUsername']),
    );
    final passwordController = TextEditingController(
      text: _rawStrData(initial?['pppPasswd']),
    );
    var switchOn = initial?['apnSwitch'] == true;
    var natOn = initial?['apnNat'] == true;
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(t.edit),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('apnSwitch'),
                      value: switchOn,
                      onChanged: (value) {
                        setDialogState(() {
                          switchOn = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('apnNat'),
                      value: natOn,
                      onChanged: (value) {
                        setDialogState(() {
                          natOn = value;
                        });
                      },
                    ),
                    _textField(profileController, t.apnProfileName),
                    const SizedBox(height: 12),
                    _textField(apnNameController, 'apnName'),
                    const SizedBox(height: 12),
                    _textField(mtuController, 'apnMTU'),
                    const SizedBox(height: 12),
                    _textField(pppTypeController, 'pppType'),
                    const SizedBox(height: 12),
                    _textField(authTypeController, 'authType'),
                    const SizedBox(height: 12),
                    _textField(usernameController, t.pppUsername),
                    const SizedBox(height: 12),
                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: t.pppPassword,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    dialogContext.navigatorPop();
                  },
                  child: Text(t.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    dialogContext.navigatorPop(<String, dynamic>{
                      'apnSwitch': switchOn,
                      'apnNat': natOn,
                      'apnProfileName': profileController.text.trim(),
                      'apnName': apnNameController.text.trim(),
                      'apnMTU': mtuController.text.trim(),
                      'pppType': pppTypeController.text.trim(),
                      'authType': authTypeController.text.trim(),
                      'pppUsername': usernameController.text.trim(),
                      'pppPasswd': passwordController.text.trim(),
                    });
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    profileController.dispose();
    apnNameController.dispose();
    mtuController.dispose();
    pppTypeController.dispose();
    authTypeController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    return result;
  }

  Future<bool> _confirmAction(BuildContext context, String message) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          content: Text(message),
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
    return confirm == true;
  }

  Widget _resultBox(String text) {
    return Container(
      width: double.infinity,
      height: 180,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest
            .withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        child: SelectableText(
          text.isEmpty ? '-' : text,
          style: const TextStyle(fontFamily: 'monospace', fontSize: 11),
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (final controller in _apnControllers.values) {
      controller.dispose();
    }
    _disposeGenControllers();
    _lightsStartController.dispose();
    _lightsEndController.dispose();
    _wifiOnTimeController.dispose();
    _wifiOffTimeController.dispose();
    _restartTimeController.dispose();
    _restartWeekController.dispose();
    _logSizeController.dispose();
    _pingHostController.dispose();
    _pingTimesController.dispose();
    _traceHostController.dispose();
    _tracePortController.dispose();
    _tcpdumpIfaceController.dispose();
    _remoteCapPortController.dispose();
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
    _disposeGenControllers();
    _seedGenSection(
      'dateTime',
      state.dateTime,
      <String>[
        'systime',
        'timezone',
        'timeServer',
        'timeServer2',
        'timeServer3',
        'timeServer4',
      ],
      <String>['ntpSwitch'],
    );
    _seedGenSection(
      'dst',
      state.dst,
      <String>[
        'dst_start_mon',
        'dst_start_day',
        'dst_start_hour',
        'dst_end_mon',
        'dst_end_day',
        'dst_end_hour',
      ],
      <String>['dst_switch'],
    );
    _seedGenSection('commLog', state.commLog, <String>[
      'backup_time',
      'comm_level',
    ], <String>[]);
    _seedGenSection(
      'fota',
      state.fota,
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
      state.autoUpgrade,
      <String>['autoValue'],
      <String>['tr069Enabld'],
    );
    _seedGenSection('logGradeSec', state.logInfo, <String>[
      'logGrade',
    ], <String>[]);
    _genSwitches['modemLog:modemLogSwitch'] = _isOn(
      state.modemLog['modemLogSwitch'],
    );
    _modemLogOutput = _rawStrData(state.modemLog['outputMode']).isEmpty
        ? '0'
        : _rawStrData(state.modemLog['outputMode']);
    _adbOn = _isOn(state.adb['adbSwitch']);
    _telnetOn = _isOn(state.sysService['telnet_orca']);
    _sshOn = _isOn(state.ssh['ssh']);
    _unormalOn = _isOn(state.unormal['sysUnormalRebootSwitch']);
    _tr069LogOn = _isOn(state.tr069Log['switch']);
    final sfpRaw = _rawStrData(state.sfpIpa['sfpIpaSwitch']);
    _sfpValue = sfpRaw.isEmpty ? '0' : sfpRaw;
    _lightsOn = _isOn(state.lightsOut['lights_out_sw']);
    _lightsStartController.text =
        '${_rawStrData(state.lightsOut['lights_out_start_hour'])}:${_rawStrData(state.lightsOut['lights_out_start_min'])}';
    _lightsEndController.text =
        '${_rawStrData(state.lightsOut['lights_out_end_hour'])}:${_rawStrData(state.lightsOut['lights_out_end_min'])}';
    _wifiSchedOn = _isOn(state.wifiSchedule['wifiSwitch']);
    _wifiOnTimeController.text =
        '${_rawStrData(state.wifiSchedule['wifi_on_start_hour'])}:${_rawStrData(state.wifiSchedule['wifi_on_start_min'])}';
    _wifiOffTimeController.text =
        '${_rawStrData(state.wifiSchedule['wifi_off_start_hour'])}:${_rawStrData(state.wifiSchedule['wifi_off_start_min'])}';
    _restartOn = _isOn(state.restartTimer['timrRestartSwitch']);
    _restartTimeController.text =
        '${_rawStrData(state.restartTimer['restartHour'])}:${_rawStrData(state.restartTimer['restartMinute'])}:${_rawStrData(state.restartTimer['restartSecond'])}';
    _restartWeekController.text = _rawStrData(
      state.restartTimer['restartWeek'],
    );
    final logSizeRaw = int.tryParse(_rawStrData(state.logInfo['logSize'])) ?? 0;
    _logSizeController.text = (logSizeRaw / 1000).toString();
    _remoteCapOn = _isOn(state.remoteCapture['rpcapd_enable']);
    _remoteCapPortController.text = _rawStrData(
      state.remoteCapture['rpcapd_port'],
    );
    _multiApnEntries = <Map<String, dynamic>>[];
    final multiApnNum =
        int.tryParse(_rawStrData(state.multiApn['multiApnNum'])) ?? 0;
    for (var i = 1; i <= multiApnNum; i++) {
      _multiApnEntries.add(<String, dynamic>{
        'apnSwitch': _isOn(state.multiApn['apnSwitch$i']),
        'apnProfileName': _rawStrData(state.multiApn['apnProfileName$i']),
        'apnNat': _isOn(state.multiApn['apnNat$i']),
        'apnName': _rawStrData(state.multiApn['apnName$i']),
        'apnMTU': _rawStrData(state.multiApn['apnMTU$i']),
        'pppType': _rawStrData(state.multiApn['pppType$i']),
        'authType': _rawStrData(state.multiApn['authType$i']),
        'pppUsername': _rawStrData(state.multiApn['pppUsername$i']),
        'pppPasswd': _rawStrData(state.multiApn['pppPasswd$i']),
      });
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
        if (state.successMessage == 'saved') {
          context.showSnackBar(message: t.saved);
          _seeded = false;
        }
        if (state.successMessage == 'passwd_changed') {
          context.showSnackBar(message: t.passwordChangedMsg);
          _goToLogin();
        }
        if (state.successMessage == 'factory_reset') {
          context.showSnackBar(message: t.factoryResetMsg);
          _goToLogin();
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
                title: t.multiApn,
                subtitle: t.currentSettings,
                trailing: TextButton.icon(
                  onPressed: busy
                      ? null
                      : () async {
                          final result = await _showMultiApnDialog(
                            context,
                            null,
                          );
                          if (result != null) {
                            setState(() {
                              _multiApnEntries.add(result);
                            });
                          }
                        },
                  icon: const Icon(Icons.add),
                  label: Text(t.add),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_multiApnEntries.isEmpty)
                      Text(t.noData)
                    else
                      for (var i = 0; i < _multiApnEntries.length; i++)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            _multiApnEntries[i]['apnSwitch'] == true
                                ? Icons.check_circle_outline
                                : Icons.cancel_outlined,
                          ),
                          title: Text(
                            _txt(_multiApnEntries[i]['apnProfileName']),
                          ),
                          subtitle: Text(
                            _rawStrData(_multiApnEntries[i]['apnName']),
                          ),
                          trailing: Wrap(
                            spacing: 4,
                            children: [
                              IconButton(
                                tooltip: t.edit,
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: busy
                                    ? null
                                    : () async {
                                        final result =
                                            await _showMultiApnDialog(
                                              context,
                                              _multiApnEntries[i],
                                            );
                                        if (result != null) {
                                          setState(() {
                                            _multiApnEntries[i] = result;
                                          });
                                        }
                                      },
                              ),
                              IconButton(
                                tooltip: t.delete,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: busy
                                    ? null
                                    : () {
                                        setState(() {
                                          _multiApnEntries.removeAt(i);
                                        });
                                      },
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(state.multiApn);
                              data['multiApnNum'] = _multiApnEntries.length
                                  .toString();
                              for (
                                var i = 0;
                                i < _multiApnEntries.length;
                                i++
                              ) {
                                final entry = _multiApnEntries[i];
                                final index = i + 1;
                                data['apnSwitch$index'] =
                                    entry['apnSwitch'] == true ? '1' : '0';
                                data['apnProfileName$index'] = _rawStrData(
                                  entry['apnProfileName'],
                                );
                                data['apnNat$index'] = entry['apnNat'] == true
                                    ? '1'
                                    : '0';
                                data['apnName$index'] = _rawStrData(
                                  entry['apnName'],
                                );
                                data['apnMTU$index'] = _rawStrData(
                                  entry['apnMTU'],
                                );
                                data['pppType$index'] = _rawStrData(
                                  entry['pppType'],
                                );
                                data['authType$index'] = _rawStrData(
                                  entry['authType'],
                                );
                                data['pppUsername$index'] = _rawStrData(
                                  entry['pppUsername'],
                                );
                                data['pppPasswd$index'] = _rawStrData(
                                  entry['pppPasswd'],
                                );
                              }
                              context.read<SystemBloc>().add(
                                MultiApnApplied(data),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                    if (state.apnProcess['apn_list'] is List &&
                        (state.apnProcess['apn_list'] as List).isNotEmpty) ...[
                      const Divider(height: 24),
                      for (final item in (state.apnProcess['apn_list'] as List))
                        if (item is Map)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              _rawStrData(item['apnProfileName']).isNotEmpty
                                  ? _rawStrData(item['apnProfileName'])
                                  : _rawStrData(item['apnName']),
                            ),
                            subtitle: Text(_rawStrData(item['apnNo'])),
                            trailing: TextButton(
                              onPressed: busy
                                  ? null
                                  : () async {
                                      final confirmed = await _confirmAction(
                                        context,
                                        t.moveToMulti,
                                      );
                                      if (confirmed && context.mounted) {
                                        context.read<SystemBloc>().add(
                                          MainApnMoveRequested(
                                            _rawStrData(item['apnNo']),
                                          ),
                                        );
                                      }
                                    },
                              child: Text(t.moveToMulti),
                            ),
                          ),
                    ],
                  ],
                ),
              ),
              SectionCard(
                title: t.securitySettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _changePassword(context);
                            },
                      icon: const Icon(Icons.password_outlined),
                      label: Text(t.changePasswordTitle),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _changeUsername(context);
                            },
                      icon: const Icon(Icons.person_outline),
                      label: Text(t.changeUsernameTitle),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: Localizations.localeOf(context)
                          .languageCode,
                      decoration: InputDecoration(
                        labelText: t.appLanguage,
                        border: const OutlineInputBorder(),
                      ),
                      items: const <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: 'en',
                          child: Text('English'),
                        ),
                        DropdownMenuItem<String>(
                          value: 'fa',
                          child: Text('فارسی'),
                        ),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              context.read<SystemBloc>().add(
                                LanguageApplied(value),
                              );
                            },
                    ),
                  ],
                ),
              ),
              _genSectionCard(
                context,
                title: t.dateTimeSettings,
                id: 'dateTime',
                fields: const <String>[
                  'systime',
                  'timezone',
                  'timeServer',
                  'timeServer2',
                  'timeServer3',
                  'timeServer4',
                ],
                switchKeys: const <String>['ntpSwitch'],
                busy: busy,
                onApply: () {
                  final data = _buildGenData('dateTime', state.dateTime);
                  data['ntpSwitch'] =
                      (_genSwitches['dateTime:ntpSwitch'] ?? false) ? '1' : '0';
                  context.read<SystemBloc>().add(DateTimeApplied(data));
                },
              ),
              SectionCard(
                title: t.dateTimeSettings,
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: busy
                        ? null
                        : () {
                            context.read<SystemBloc>().add(
                              const SyncClientTimeRequested(),
                            );
                          },
                    icon: const Icon(Icons.sync_outlined),
                    label: Text(t.syncClientTime),
                  ),
                ),
              ),
              _genSectionCard(
                context,
                title: t.dstSettings,
                id: 'dst',
                fields: const <String>[
                  'dst_start_mon',
                  'dst_start_day',
                  'dst_start_hour',
                  'dst_end_mon',
                  'dst_end_day',
                  'dst_end_hour',
                ],
                switchKeys: const <String>['dst_switch'],
                busy: busy,
                onApply: () {
                  final data = _buildGenData('dst', state.dst);
                  data['dst_switch'] = (_genSwitches['dst:dst_switch'] ?? false)
                      ? '1'
                      : '0';
                  context.read<SystemBloc>().add(DstApplied(data));
                },
              ),
              SectionCard(
                title: t.systemServices,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.adbSwitch),
                      value: _adbOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _adbOn = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.modemLogSwitch),
                      value: (_genSwitches['modemLog:modemLogSwitch'] ?? false),
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _genSwitches['modemLog:modemLogSwitch'] = value;
                              });
                            },
                    ),
                    DropdownButtonFormField<String>(
                      initialValue: _modemLogOutput,
                      decoration: const InputDecoration(
                        labelText: 'outputMode',
                        border: OutlineInputBorder(),
                      ),
                      items: const <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(value: '0', child: Text('0')),
                        DropdownMenuItem<String>(value: '1', child: Text('1')),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _modemLogOutput = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.telnetService),
                      value: _telnetOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _telnetOn = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.sshService),
                      value: _sshOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _sshOn = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.unormalReboot),
                      value: _unormalOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _unormalOn = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.tr069LogSwitch),
                      value: _tr069LogOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _tr069LogOn = value;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<SystemBloc>().add(
                                AdbApplied(_adbOn),
                              );
                              context.read<SystemBloc>().add(
                                ModemLogApplied(<String, dynamic>{
                                  'modemLogSwitch':
                                      (_genSwitches['modemLog:modemLogSwitch'] ??
                                          false)
                                      ? '1'
                                      : '0',
                                  'outputMode': _modemLogOutput,
                                }),
                              );
                              context.read<SystemBloc>().add(
                                SysServiceApplied(_telnetOn),
                              );
                              context.read<SystemBloc>().add(
                                SshApplied(_sshOn),
                              );
                              context.read<SystemBloc>().add(
                                UnormalRebootApplied(_unormalOn),
                              );
                              context.read<SystemBloc>().add(
                                Tr069LogApplied(_tr069LogOn),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.sfpIpa,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _sfpValue,
                      decoration: const InputDecoration(
                        labelText: 'sfpIpaSwitch',
                        border: OutlineInputBorder(),
                      ),
                      items: const <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(value: '0', child: Text('0')),
                        DropdownMenuItem<String>(value: '1', child: Text('1')),
                        DropdownMenuItem<String>(value: '2', child: Text('2')),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _sfpValue = value;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<SystemBloc>().add(
                                SfpApplied(<String, dynamic>{
                                  'sfpIpaSwitch': _sfpValue,
                                }),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              _genSectionCard(
                context,
                title: t.commLogBackup,
                id: 'commLog',
                fields: const <String>['backup_time', 'comm_level'],
                switchKeys: const <String>[],
                busy: busy,
                onApply: () {
                  context.read<SystemBloc>().add(
                    CommLogApplied(_buildGenData('commLog', state.commLog)),
                  );
                },
              ),
              SectionCard(
                title: t.lightsOut,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.lightsOut),
                      value: _lightsOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _lightsOn = value;
                              });
                            },
                    ),
                    _textField(
                      _lightsStartController,
                      t.startTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _lightsEndController,
                      t.endTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(state.lightsOut);
                              final startParts = _lightsStartController.text
                                  .trim()
                                  .split(':');
                              final endParts = _lightsEndController.text
                                  .trim()
                                  .split(':');
                              data['lights_out_sw'] = _lightsOn ? '1' : '0';
                              data['lights_out_start_hour'] =
                                  startParts.isNotEmpty ? startParts[0] : '';
                              data['lights_out_start_min'] =
                                  startParts.length > 1 ? startParts[1] : '';
                              data['lights_out_end_hour'] = endParts.isNotEmpty
                                  ? endParts[0]
                                  : '';
                              data['lights_out_end_min'] = endParts.length > 1
                                  ? endParts[1]
                                  : '';
                              context.read<SystemBloc>().add(
                                LightsOutApplied(data),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.wifiSchedule,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.wifiSchedule),
                      value: _wifiSchedOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _wifiSchedOn = value;
                              });
                            },
                    ),
                    _textField(
                      _wifiOnTimeController,
                      t.startTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _wifiOffTimeController,
                      t.endTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(state.wifiSchedule);
                              final onParts = _wifiOnTimeController.text
                                  .trim()
                                  .split(':');
                              final offParts = _wifiOffTimeController.text
                                  .trim()
                                  .split(':');
                              data['wifiSwitch'] = _wifiSchedOn ? '1' : '0';
                              data['wifi_on_start_hour'] = onParts.isNotEmpty
                                  ? onParts[0]
                                  : '';
                              data['wifi_on_start_min'] = onParts.length > 1
                                  ? onParts[1]
                                  : '';
                              data['wifi_off_start_hour'] = offParts.isNotEmpty
                                  ? offParts[0]
                                  : '';
                              data['wifi_off_start_min'] = offParts.length > 1
                                  ? offParts[1]
                                  : '';
                              context.read<SystemBloc>().add(
                                WifiScheduleApplied(data),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.scheduledRestart,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.scheduledRestart),
                      value: _restartOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _restartOn = value;
                              });
                            },
                    ),
                    _textField(
                      _restartTimeController,
                      t.restartTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _restartWeekController,
                      t.restartWeek,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(state.restartTimer);
                              final parts = _restartTimeController.text
                                  .trim()
                                  .split(':');
                              data['timrRestartSwitch'] = _restartOn
                                  ? '1'
                                  : '0';
                              data['restartHour'] = parts.isNotEmpty
                                  ? parts[0]
                                  : '';
                              data['restartMinute'] = parts.length > 1
                                  ? parts[1]
                                  : '';
                              data['restartSecond'] = parts.length > 2
                                  ? parts[2]
                                  : '0';
                              data['restartWeek'] = _restartWeekController.text
                                  .trim();
                              data['restartMode'] = _rawStrData(
                                state.restartTimer['restartMode'],
                              );
                              context.read<SystemBloc>().add(
                                RestartTimerApplied(data),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.systemLog,
                trailing: IconButton(
                  tooltip: t.refreshLog,
                  icon: const Icon(Icons.refresh),
                  onPressed: busy
                      ? null
                      : () {
                          context.read<SystemBloc>().add(
                            const SysLogRequested(),
                          );
                        },
                ),
                child: Container(
                  width: double.infinity,
                  height: 260,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      state.sysLogText.isEmpty ? t.noData : state.sysLogText,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              ),
              SectionCard(
                title: t.logSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _textField(
                      _genControllers['logGradeSec']?['logGrade'] ??
                          TextEditingController(),
                      t.logGrade,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(_logSizeController, t.logSizeKb, enabled: !busy),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final grade =
                                  _genControllers['logGradeSec']?['logGrade']
                                      ?.text
                                      .trim() ??
                                  '';
                              final kb =
                                  double.tryParse(
                                    _logSizeController.text.trim(),
                                  ) ??
                                  0;
                              context.read<SystemBloc>().add(
                                LogInfoApplied(<String, dynamic>{
                                  'logGrade': grade,
                                  'logSize': (kb * 1000).toInt(),
                                }),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.networkTools,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      t.pingTool,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    _textField(_pingHostController, t.pingHost, enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(
                      _pingTimesController,
                      t.pingTimes,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    PingRunRequested(
                                      url: _pingHostController.text.trim(),
                                      times: _pingTimesController.text.trim(),
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.play_arrow),
                          label: Text(t.runTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const PingStopRequested(),
                                  );
                                },
                          child: Text(t.stopTool),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _resultBox(state.pingResult),
                    const Divider(height: 24),
                    Text(
                      t.traceTool,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    _textField(
                      _traceHostController,
                      t.pingHost,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(_tracePortController, 'port', enabled: !busy),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    TraceRunRequested(
                                      url: _traceHostController.text.trim(),
                                      port: _tracePortController.text.trim(),
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.play_arrow),
                          label: Text(t.runTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const TraceStopRequested(),
                                  );
                                },
                          child: Text(t.stopTool),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _resultBox(state.traceResult),
                    const Divider(height: 24),
                    Text(
                      t.tcpdumpTool,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    _textField(
                      _tcpdumpIfaceController,
                      'interface',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    TcpdumpStartRequested(
                                      _tcpdumpIfaceController.text.trim(),
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.play_arrow),
                          label: Text(t.runTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const TcpdumpStopRequested(),
                                  );
                                },
                          child: Text(t.stopTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    TcpdumpStatusRequested(
                                      _tcpdumpIfaceController.text.trim(),
                                    ),
                                  );
                                },
                          child: Text(t.getStatus),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    InfoRow(
                      label: t.getStatus,
                      value: _txt(state.tcpdumpStatus),
                    ),
                    const Divider(height: 24),
                    Text(
                      t.remoteCapture,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.remoteCapture),
                      value: _remoteCapOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _remoteCapOn = value;
                              });
                            },
                    ),
                    _textField(
                      _remoteCapPortController,
                      'rpcapd_port',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(state.remoteCapture);
                              data['rpcapd_enable'] = _remoteCapOn ? '1' : '0';
                              data['rpcapd_port'] = _remoteCapPortController
                                  .text
                                  .trim();
                              context.read<SystemBloc>().add(
                                RemoteCaptureApplied(data),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.selfCheck,
                trailing: IconButton(
                  tooltip: t.runSelfCheck,
                  icon: const Icon(Icons.play_arrow),
                  onPressed: busy
                      ? null
                      : () {
                          context.read<SystemBloc>().add(
                            const SelfCheckRunRequested(),
                          );
                        },
                ),
                child: state.selfCheck.isEmpty
                    ? Text(t.noData)
                    : Column(
                        children: [
                          for (final entry in state.selfCheck.entries)
                            if (entry.key != 'success' &&
                                entry.key != 'cmd' &&
                                entry.key != 'message')
                              InfoRow(
                                label: entry.key,
                                value: _txt(entry.value),
                              ),
                        ],
                      ),
              ),
              SectionCard(
                title: t.upgradeSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: t.latestVersion,
                      value: _txt(state.detectionVersion),
                    ),
                    _genSectionCard(
                      context,
                      title: t.autoUpgrade,
                      id: 'autoUpgrade',
                      fields: const <String>['autoValue'],
                      switchKeys: const <String>['tr069Enabld'],
                      busy: busy,
                      onApply: () {
                        final data = _buildGenData(
                          'autoUpgrade',
                          state.autoUpgrade,
                        );
                        data['tr069Enabld'] =
                            (_genSwitches['autoUpgrade:tr069Enabld'] ?? false)
                            ? '1'
                            : '0';
                        context.read<SystemBloc>().add(
                          AutoUpgradeApplied(data),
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
                        final data = _buildGenData('fota', state.fota);
                        data['fotaSwitch'] =
                            (_genSwitches['fota:fotaSwitch'] ?? false)
                            ? '1'
                            : '0';
                        context.read<SystemBloc>().add(FotaApplied(data));
                      },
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
                    InfoRow(label: 'mount_info', value: _txt(state.mountInfo)),
                  ],
                ),
              ),
              SectionCard(
                title: t.dangerZone,
                subtitle: t.systemTools,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.error,
                          foregroundColor: Theme.of(context)
                              .colorScheme
                              .onError,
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
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Theme.of(context).colorScheme.error,
                      ),
                      onPressed: state.actionLoading
                          ? null
                          : () {
                              _confirmRestoreFactory(context);
                            },
                      icon: const Icon(Icons.restore_outlined),
                      label: Text(t.restoreFactory),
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
