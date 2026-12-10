import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';
import 'package:zlt_x28/models/multi_apn.dart';
import 'package:zlt_x28/models/data_switch.dart';
import 'package:zlt_x28/models/data_roaming.dart';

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
  bool _apnNatOn = false;
  String _apnAuthType = '0';
  String _apnPppType = '0';
  String _apnSelectType = '0';
  final TextEditingController _apnProfileController = TextEditingController();
  final TextEditingController _apnNameController = TextEditingController();
  final TextEditingController _apnMtuController = TextEditingController();
  final TextEditingController _apnNatNameController = TextEditingController();
  final TextEditingController _apnUsernameController = TextEditingController();
  final TextEditingController _apnPasswordController = TextEditingController();
  List<MultiApnEntry> _multiApnEntries = <MultiApnEntry>[];
  bool _seeded = false;

  @override
  void dispose() {
    _apnProfileController.dispose();
    _apnNameController.dispose();
    _apnMtuController.dispose();
    _apnNatNameController.dispose();
    _apnUsernameController.dispose();
    _apnPasswordController.dispose();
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

  Widget _apnSelectDropdown(
    AppLocalizations t, {
    required String label,
    required String value,
    required List<String> options,
    required bool busy,
    required void Function(String) onChanged,
  }) {
    final all = List<String>.from(options);
    if (value.isNotEmpty && !all.contains(value)) {
      all.insert(0, value);
    }
    return DropdownButtonFormField<String>(
      key: ValueKey<String>('$label:$value'),
      initialValue: value.isEmpty ? all.first : value,
      decoration: InputDecoration(labelText: label),
      items: all.map((option) {
        return DropdownMenuItem<String>(value: option, child: Text(option));
      }).toList(),
      onChanged: busy
          ? null
          : (selected) {
              if (selected != null) {
                onChanged(selected);
              }
            },
    );
  }

  Future<MultiApnEntry?> _showMultiApnDialog(
    BuildContext context,
    MultiApnEntry? initial,
  ) async {
    final t = AppLocalizations.of(context)!;
    final profileController = TextEditingController(
      text: _rawStrData(initial?.apnProfileName),
    );
    final apnNameController = TextEditingController(
      text: _rawStrData(initial?.apnName),
    );
    final mtuController = TextEditingController(
      text: _rawStrData(initial?.apnMTU),
    );
    final usernameController = TextEditingController(
      text: _rawStrData(initial?.pppUsername),
    );
    final passwordController = TextEditingController(
      text: _rawStrData(initial?.pppPasswd),
    );
    var switchOn = initial?.apnSwitch == true;
    var natOn = initial?.apnNat == true;
    var pppTypeValue = _rawStrData(initial?.pppType);
    if (pppTypeValue.isEmpty) {
      pppTypeValue = '0';
    }
    var authTypeValue = _rawStrData(initial?.authType);
    if (authTypeValue.isEmpty) {
      authTypeValue = '0';
    }
    final pppOptions = <String>['0', '1', '2'];
    if (!pppOptions.contains(pppTypeValue)) {
      pppOptions.insert(0, pppTypeValue);
    }
    final authOptions = <String>['0', '1', '2', '3'];
    if (!authOptions.contains(authTypeValue)) {
      authOptions.insert(0, authTypeValue);
    }
    final result = await showDialog<MultiApnEntry>(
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
                    DropdownButtonFormField<String>(
                      key: ValueKey<String>(pppTypeValue),
                      initialValue: pppTypeValue,
                      decoration: InputDecoration(labelText: t.pppType),
                      items: pppOptions.map((option) {
                        return DropdownMenuItem<String>(
                          value: option,
                          child: Text(option),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setDialogState(() {
                          pppTypeValue = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      key: ValueKey<String>(authTypeValue),
                      initialValue: authTypeValue,
                      decoration: InputDecoration(labelText: t.authType),
                      items: authOptions.map((option) {
                        return DropdownMenuItem<String>(
                          value: option,
                          child: Text(option),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setDialogState(() {
                          authTypeValue = value;
                        });
                      },
                    ),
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
                    dialogContext.navigatorPop(
                      MultiApnEntry(
                        apnSwitch: switchOn,
                        apnNat: natOn,
                        apnProfileName: profileController.text.trim(),
                        apnName: apnNameController.text.trim(),
                        apnMTU: mtuController.text.trim(),
                        pppType: pppTypeValue,
                        authType: authTypeValue,
                        pppUsername: usernameController.text.trim(),
                        pppPasswd: passwordController.text.trim(),
                      ),
                    );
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
    _dataEnabled = _isOn(state.dataSwitch.dataSwitch);
    _roamingEnabled = _isOn(state.roaming.roamingEnable);
    _apnProfileController.text = _txtRaw(state.apn.apnProfileName);
    _apnNameController.text = _txtRaw(state.apn.apnName);
    _apnMtuController.text = _txtRaw(state.apn.apnMTU);
    _apnNatNameController.text = _txtRaw(state.apn.apnNatName);
    _apnUsernameController.text = _txtRaw(state.apn.pppUsername);
    _apnPasswordController.text = _txtRaw(state.apn.pppPasswd);
    _apnNatOn = state.apn.apnNat == true;
    _apnAuthType = _txtRaw(state.apn.authType).isEmpty
        ? '0'
        : _txtRaw(state.apn.authType);
    _apnPppType = _txtRaw(state.apn.pppType).isEmpty
        ? '0'
        : _txtRaw(state.apn.pppType);
    _apnSelectType = _txtRaw(state.apn.selectType).isEmpty
        ? '0'
        : _txtRaw(state.apn.selectType);
    _multiApnEntries = List<MultiApnEntry>.from(state.multiApn.entries);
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
        final currentDataSwitch = _onOff(t, state.dataSwitch.dataSwitch);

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
                              context.read<SystemBloc>().add(
                                DataSwitchApplied(
                                  DataSwitch(
                                    dataSwitch: _dataEnabled ? '1' : '0',
                                  ),
                                ),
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
                      value: _onOff(t, state.roaming.roamingEnable),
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
                              context.read<SystemBloc>().add(
                                RoamingApplied(
                                  DataRoaming(
                                    roamingEnable: _roamingEnabled ? '1' : '0',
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
              SectionCard(
                title: t.apnConfig,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.apnConfig,
                      data: state.apn.toJson(),
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.apnNat),
                      value: _apnNatOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _apnNatOn = value;
                              });
                            },
                    ),
                    _textField(
                      _apnProfileController,
                      t.apnProfileName,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(_apnNameController, t.apnName, enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(
                      _apnNatNameController,
                      t.apnNatName,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(_apnMtuController, t.apnMTU, enabled: !busy),
                    const SizedBox(height: 12),
                    _apnSelectDropdown(
                      t,
                      label: t.authType,
                      value: _apnAuthType,
                      options: const <String>['0', '1', '2', '3'],
                      busy: busy,
                      onChanged: (value) {
                        setState(() {
                          _apnAuthType = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    _apnSelectDropdown(
                      t,
                      label: t.pppType,
                      value: _apnPppType,
                      options: const <String>['0', '1', '2'],
                      busy: busy,
                      onChanged: (value) {
                        setState(() {
                          _apnPppType = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    _apnSelectDropdown(
                      t,
                      label: t.selectType,
                      value: _apnSelectType,
                      options: const <String>['0', '1'],
                      busy: busy,
                      onChanged: (value) {
                        setState(() {
                          _apnSelectType = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _apnUsernameController,
                      t.pppUsername,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _apnPasswordController,
                      enabled: !busy,
                      obscureText: true,
                      decoration: InputDecoration(labelText: t.pppPassword),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<SystemBloc>().add(
                                ApnApplied(
                                  state.apn.copyWith(
                                    apnNat: _apnNatOn,
                                    apnProfileName: _apnProfileController.text
                                        .trim(),
                                    apnName: _apnNameController.text.trim(),
                                    apnNatName: _apnNatNameController.text
                                        .trim(),
                                    apnMTU: _apnMtuController.text.trim(),
                                    authType: _apnAuthType,
                                    pppType: _apnPppType,
                                    selectType: _apnSelectType,
                                    pppUsername: _apnUsernameController.text
                                        .trim(),
                                    pppPasswd: _apnPasswordController.text
                                        .trim(),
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
                            _multiApnEntries[i].apnSwitch == true
                                ? Icons.check_circle_outline
                                : Icons.cancel_outlined,
                          ),
                          title: Text(_txt(_multiApnEntries[i].apnProfileName)),
                          subtitle: Text(
                            _rawStrData(_multiApnEntries[i].apnName),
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
                                          // Fixed slots: clear in place
                                          // instead of shifting entries.
                                          _multiApnEntries[i] =
                                              const MultiApnEntry(
                                                apnSwitch: false,
                                                apnNat: false,
                                                apnProfileName: '',
                                                apnName: '',
                                                apnMTU: '',
                                                pppType: '0',
                                                authType: '0',
                                                pppUsername: '',
                                                pppPasswd: '',
                                              );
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
                              context.read<SystemBloc>().add(
                                MultiApnApplied(
                                  MultiApn(
                                    multiApnNum: _multiApnEntries.length
                                        .toString(),
                                    entries: _multiApnEntries,
                                  ),
                                ),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                    if (state.apnProcess.apnList.isNotEmpty) ...[
                      const Divider(height: 24),
                      for (final item in state.apnProcess.apnList)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            _rawStrData(item.apnProfileName).isNotEmpty
                                ? _rawStrData(item.apnProfileName)
                                : _rawStrData(item.apnName),
                          ),
                          subtitle: Text(_rawStrData(item.apnNo)),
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
                                          _rawStrData(item.apnName),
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
