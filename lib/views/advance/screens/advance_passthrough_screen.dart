import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/advance/bloc/advance_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class AdvancePassthroughScreen extends StatefulWidget {
  const AdvancePassthroughScreen({super.key});

  @override
  State<AdvancePassthroughScreen> createState() {
    return _AdvancePassthroughScreenState();
  }
}

class _AdvancePassthroughScreenState extends State<AdvancePassthroughScreen> {
  final Map<String, GlobalKey> _sectionKeys = <String, GlobalKey>{};
  bool _ipPassOn = false;
  final TextEditingController _ipPassMacController = TextEditingController();
  String _ipPassMode = '0';
  List<Map<String, dynamic>> _multiIpEntries = <Map<String, dynamic>>[];
  bool _seeded = false;

  @override
  void dispose() {
    _ipPassMacController.dispose();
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

  String _rawStr(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  bool _isOn(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = _rawStr(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  Map<String, dynamic> _withoutMeta(Map<String, dynamic> data) {
    final result = <String, dynamic>{};
    for (final entry in data.entries) {
      if (entry.key == 'success' ||
          entry.key == 'cmd' ||
          entry.key == 'message') {
        continue;
      }
      result[entry.key] = entry.value;
    }
    return result;
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    bool enabled = true,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      obscureText: obscure,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _switchTile(
    String title,
    bool value,
    bool busy,
    void Function(bool) onChanged,
  ) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      value: value,
      onChanged: busy
          ? null
          : (selected) {
              onChanged(selected);
            },
    );
  }

  Future<Map<String, dynamic>?> _showMultiIpDialog(
    BuildContext context,
    Map<String, dynamic>? initial,
  ) async {
    final t = AppLocalizations.of(context)!;
    final modeController = TextEditingController(
      text: _rawStr(initial?['mode']),
    );
    final macController = TextEditingController(text: _rawStr(initial?['mac']));
    var flagValue = initial?['flag'] == true;
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(t.edit),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('ipPassFlag'),
                    value: flagValue,
                    onChanged: (value) {
                      setDialogState(() {
                        flagValue = value;
                      });
                    },
                  ),
                  _textField(modeController, 'mode'),
                  const SizedBox(height: 12),
                  _textField(macController, t.macAddress),
                ],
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
                      'flag': flagValue,
                      'mode': modeController.text.trim(),
                      'mac': macController.text.trim(),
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
    modeController.dispose();
    macController.dispose();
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

  Widget _applyButton(bool busy, VoidCallback onPressed) {
    final t = AppLocalizations.of(context)!;
    return FilledButton.icon(
      onPressed: busy ? null : onPressed,
      icon: const Icon(Icons.save_outlined),
      label: Text(busy ? t.loading : t.applySettings),
    );
  }

  GlobalKey _keyFor(String id) {
    return _sectionKeys.putIfAbsent(id, () {
      return GlobalKey();
    });
  }

  void _seedFromState(AdvanceState state) {
    if (_seeded || state.loading) {
      return;
    }
    _ipPassOn = _isOn(state.ipPassthrough['ipPassSwitch']);
    _ipPassMacController.text = _rawStr(state.ipPassthrough['mac']);
    _ipPassMode = _rawStr(state.ipPassthrough['mode']).isEmpty
        ? '0'
        : _rawStr(state.ipPassthrough['mode']);
    _multiIpEntries = <Map<String, dynamic>>[];
    final multiNum =
        int.tryParse(_rawStr(state.multiIpPassthrough['multiPassNum'])) ?? 0;
    for (var i = 1; i <= multiNum; i++) {
      _multiIpEntries.add(<String, dynamic>{
        'flag': _isOn(state.multiIpPassthrough['ipPassFlag$i']),
        'mode': _rawStr(state.multiIpPassthrough['mode$i']),
        'mac': _rawStr(state.multiIpPassthrough['ipPassMac$i']),
      });
    }
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<AdvanceBloc, AdvanceState>(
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
        final busy = state.actionLoading;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<AdvanceBloc>().add(const AdvanceRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                initiallyExpanded: false,
                key: _keyFor('ipPassthrough'),
                title: t.ipPassthroughSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: 'networkMode',
                      value: _txt(state.ipPassthrough['networkMode']),
                    ),
                    Text(
                      t.ipPassWarning,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _switchTile('ipPassSwitch', _ipPassOn, busy, (value) {
                      setState(() {
                        _ipPassOn = value;
                      });
                    }),
                    _textField(
                      _ipPassMacController,
                      t.macAddress,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _ipPassMode,
                      decoration: InputDecoration(labelText: 'mode'),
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
                                _ipPassMode = value;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    _applyButton(busy, () async {
                      final confirmed = await _confirmAction(
                        context,
                        t.ipPassWarning,
                      );
                      if (!confirmed || !context.mounted) {
                        return;
                      }
                      final data = _withoutMeta(state.ipPassthrough);
                      data['ipPassSwitch'] = _ipPassOn ? '1' : '0';
                      data['ipPassMac'] = _ipPassMacController.text.trim();
                      data['mode'] = _ipPassMode;
                      if (!context.mounted) {
                        return;
                      }
                      context.read<AdvanceBloc>().add(
                        IpPassthroughApplied(data),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                initiallyExpanded: false,
                key: _keyFor('multiIpPassthrough'),
                title: t.multiIpPassthroughSettings,
                subtitle: t.currentSettings,
                trailing: TextButton.icon(
                  onPressed: busy
                      ? null
                      : () async {
                          final result = await _showMultiIpDialog(
                            context,
                            null,
                          );
                          if (result != null) {
                            setState(() {
                              _multiIpEntries.add(result);
                            });
                          }
                        },
                  icon: const Icon(Icons.add),
                  label: Text(t.add),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_multiIpEntries.isEmpty)
                      Text(t.noData)
                    else
                      for (var i = 0; i < _multiIpEntries.length; i++)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            _multiIpEntries[i]['flag'] == true
                                ? Icons.check_circle_outline
                                : Icons.cancel_outlined,
                          ),
                          title: Text(_txt(_multiIpEntries[i]['mac'])),
                          subtitle: Text(
                            'mode: ${_rawStr(_multiIpEntries[i]['mode'])}',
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
                                        final result = await _showMultiIpDialog(
                                          context,
                                          _multiIpEntries[i],
                                        );
                                        if (result != null) {
                                          setState(() {
                                            _multiIpEntries[i] = result;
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
                                          _multiIpEntries.removeAt(i);
                                        });
                                      },
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      final data = _withoutMeta(state.multiIpPassthrough);
                      data['multiPassNum'] = _multiIpEntries.length.toString();
                      for (var i = 0; i < _multiIpEntries.length; i++) {
                        final entry = _multiIpEntries[i];
                        data['ipPassFlag${i + 1}'] = entry['flag'] == true
                            ? '1'
                            : '0';
                        data['mode${i + 1}'] = _rawStr(entry['mode']);
                        data['ipPassMac${i + 1}'] = _rawStr(entry['mac']);
                      }
                      context.read<AdvanceBloc>().add(
                        MultiIpPassthroughApplied(data),
                      );
                    }),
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
