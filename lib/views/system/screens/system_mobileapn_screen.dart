import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class SystemMobileApnScreen extends StatefulWidget {
  const SystemMobileApnScreen({super.key});

  @override
  State<SystemMobileApnScreen> createState() {
    return _SystemMobileApnScreenState();
  }
}

class _SystemMobileApnScreenState extends State<SystemMobileApnScreen> {
  bool _dataEnabled = false;
  bool _roamingEnabled = false;
  final Map<String, TextEditingController> _apnControllers =
      <String, TextEditingController>{};
  List<Map<String, dynamic>> _multiApnEntries = <Map<String, dynamic>>[];
  bool _seeded = false;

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

  String _rawStrData(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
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
                      decoration: InputDecoration(labelText: t.pppPassword),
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

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<SystemBloc, SystemState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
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
                              decoration: InputDecoration(labelText: entry.key),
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
            ],
          ),
        );
      },
    );
  }
}
