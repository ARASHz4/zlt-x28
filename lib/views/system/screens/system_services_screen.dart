import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/modem_log_switch.dart';
import 'package:zlt_x28/models/comm_log_backup.dart';

class SystemServicesScreen extends StatefulWidget {
  const SystemServicesScreen({super.key});

  @override
  State<SystemServicesScreen> createState() {
    return _SystemServicesScreenState();
  }
}

class _SystemServicesScreenState extends State<SystemServicesScreen> {
  final Map<String, Map<String, TextEditingController>> _genControllers =
      <String, Map<String, TextEditingController>>{};
  final Map<String, bool> _genSwitches = <String, bool>{};
  bool _adbOn = false;
  bool _telnetOn = false;
  bool _sshOn = false;
  bool _unormalOn = false;
  bool _tr069LogOn = false;
  String _sfpValue = '0';
  String _modemLogOutput = '0';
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

  Widget _textField(
    TextEditingController controller,
    String label, {
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(labelText: label),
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

  String _levelValue(String? value) {
    final text = _rawStrData(value);
    return <String>['0', '1', '2', '3', '4'].contains(text) ? text : '0';
  }

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }
    _disposeGenControllers();
    _seedGenSection('commLog', state.commLog.toJson(), <String>[
      'backup_time',
      'comm_level',
    ], <String>[]);
    _genSwitches['modemLog:modemLogSwitch'] = _isOn(
      state.modemLog.modemLogSwitch,
    );
    _modemLogOutput = _rawStrData(state.modemLog.outputMode).isEmpty
        ? '0'
        : _rawStrData(state.modemLog.outputMode);
    _adbOn = _isOn(state.adb.adbSwitch);
    _telnetOn = _isOn(state.sysService.telnetOrca);
    _sshOn = _isOn(state.ssh.ssh);
    _unormalOn = _isOn(state.unormal.sysUnormalRebootSwitch);
    _tr069LogOn = _isOn(state.tr069Log.switchValue);
    final sfpRaw = _rawStrData(state.sfpIpa.sfpIpaSwitch);
    _sfpValue = sfpRaw.isEmpty ? '0' : sfpRaw;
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
        if (!state.loading) {
          _seedFromState(state);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }
        _seedFromState(state);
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
                      key: ValueKey<String>(_modemLogOutput),
                      initialValue: _modemLogOutput,
                      decoration: const InputDecoration(
                        labelText: 'outputMode',
                      ),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '0',
                          child: Text(t.outputUsb),
                        ),
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text(t.outputEthernet),
                        ),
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
                                ModemLogApplied(
                                  ModemLogSwitch(
                                    modemLogSwitch:
                                        _genSwitches['modemLog:modemLogSwitch'] ??
                                        false,
                                    outputMode: _modemLogOutput,
                                  ),
                                ),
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
                      key: ValueKey<String>(_sfpValue),
                      initialValue: _sfpValue,
                      decoration: const InputDecoration(
                        labelText: 'sfpIpaSwitch',
                      ),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '0',
                          child: Text(t.sfpClose),
                        ),
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text(t.sfpOpen),
                        ),
                        DropdownMenuItem<String>(
                          value: '2',
                          child: Text(t.sfpIpaOpen),
                        ),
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
                                SfpApplied(_sfpValue),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.commLogBackup,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _textField(
                      _genControllers['commLog']?['backup_time'] ??
                          TextEditingController(),
                      'backup_time',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      key: ValueKey<String>(
                        _genControllers['commLog']?['comm_level']?.text ?? '0',
                      ),
                      initialValue: _levelValue(
                        _genControllers['commLog']?['comm_level']?.text,
                      ),
                      decoration: InputDecoration(labelText: 'comm_level'),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '0',
                          child: Text(t.logGradeDefault),
                        ),
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text(t.logGradeError),
                        ),
                        DropdownMenuItem<String>(
                          value: '2',
                          child: Text(t.logGradeWarn),
                        ),
                        DropdownMenuItem<String>(
                          value: '3',
                          child: Text(t.logGradeDebug),
                        ),
                        DropdownMenuItem<String>(
                          value: '4',
                          child: Text(t.logGradeInfo),
                        ),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              final controller =
                                  _genControllers['commLog']?['comm_level'];
                              if (controller != null) {
                                controller.text = value;
                              }
                            },
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final backup = int.tryParse(
                                _genControllers['commLog']?['backup_time']?.text
                                        .trim() ??
                                    '',
                              );
                              if (backup == null ||
                                  backup < 1 ||
                                  backup > 10080) {
                                context.showError(message: t.invalidNumber);
                                return;
                              }
                              context.read<SystemBloc>().add(
                                CommLogApplied(
                                  CommLogBackup.fromJson(
                                    _buildGenData(
                                      'commLog',
                                      state.commLog.toJson(),
                                    ),
                                  ),
                                ),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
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
