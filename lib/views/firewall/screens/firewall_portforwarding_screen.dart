import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/firewall/bloc/firewall_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class _FwField {
  const _FwField(this.key, this.label);

  final String key;
  final String label;
}

class _FwSwitchSpec {
  const _FwSwitchSpec(this.key, this.label, this.initial);

  final String key;
  final String label;
  final bool initial;
}

class FirewallPortForwardingScreen extends StatefulWidget {
  const FirewallPortForwardingScreen({super.key});

  @override
  State<FirewallPortForwardingScreen> createState() {
    return _FirewallPortForwardingScreenState();
  }
}

class _FirewallPortForwardingScreenState
    extends State<FirewallPortForwardingScreen> {
  List<Map<String, dynamic>> _portForward = <Map<String, dynamic>>[];
  bool _seeded = false;

  @override
  void dispose() {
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

  List<Map<String, dynamic>> _copyMaps(List<dynamic> items) {
    final result = <Map<String, dynamic>>[];
    for (final item in items) {
      if (item is Map) {
        result.add(Map<String, dynamic>.from(item));
      }
    }
    return result;
  }

  Widget _applyButton(bool busy, VoidCallback onPressed) {
    final t = AppLocalizations.of(context)!;
    return FilledButton.icon(
      onPressed: busy ? null : onPressed,
      icon: const Icon(Icons.save_outlined),
      label: Text(busy ? t.loading : t.applySettings),
    );
  }

  Future<Map<String, dynamic>?> _showRuleDialog(
    BuildContext context, {
    required String title,
    required List<_FwField> fields,
    Map<String, String> initial = const <String, String>{},
    List<_FwSwitchSpec> switches = const <_FwSwitchSpec>[],
  }) async {
    final t = AppLocalizations.of(context)!;
    final controllers = <String, TextEditingController>{};
    for (final field in fields) {
      controllers[field.key] = TextEditingController(
        text: initial[field.key] ?? '',
      );
    }
    final switchValues = <String, bool>{};
    for (final item in switches) {
      switchValues[item.key] = item.initial;
    }
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(title),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final field in fields) ...[
                      _textField(controllers[field.key]!, field.label),
                      const SizedBox(height: 12),
                    ],
                    for (final item in switches)
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(item.label),
                        value: switchValues[item.key] ?? false,
                        onChanged: (value) {
                          setDialogState(() {
                            switchValues[item.key] = value;
                          });
                        },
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
                    final values = <String, dynamic>{};
                    for (final entry in controllers.entries) {
                      values[entry.key] = entry.value.text.trim();
                    }
                    for (final entry in switchValues.entries) {
                      values[entry.key] = entry.value;
                    }
                    dialogContext.navigatorPop(values);
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    for (final controller in controllers.values) {
      controller.dispose();
    }
    return result;
  }

  Widget _ruleSection(
    BuildContext context, {
    required String title,
    required List<Map<String, dynamic>> entries,
    required String Function(Map<String, dynamic>) titleOf,
    required String Function(Map<String, dynamic>) subtitleOf,
    required VoidCallback onAdd,
    required void Function(int) onEdit,
    required VoidCallback onApply,
    required bool busy,
  }) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      trailing: TextButton.icon(
        onPressed: busy ? null : onAdd,
        icon: const Icon(Icons.add),
        label: Text(t.add),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (entries.isEmpty)
            Text(t.noData)
          else
            for (var i = 0; i < entries.length; i++)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(titleOf(entries[i])),
                subtitle: Text(subtitleOf(entries[i])),
                trailing: Wrap(
                  spacing: 4,
                  children: [
                    IconButton(
                      tooltip: t.edit,
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: busy
                          ? null
                          : () {
                              onEdit(i);
                            },
                    ),
                    IconButton(
                      tooltip: t.delete,
                      icon: const Icon(Icons.delete_outline),
                      onPressed: busy
                          ? null
                          : () {
                              setState(() {
                                entries.removeAt(i);
                              });
                            },
                    ),
                  ],
                ),
              ),
          const SizedBox(height: 12),
          _applyButton(busy, onApply),
        ],
      ),
    );
  }

  Future<void> _editPortForward(
    BuildContext context,
    FirewallState state,
    int? index,
  ) async {
    final t = AppLocalizations.of(context)!;
    Map<String, dynamic>? current;
    if (index != null) {
      current = _portForward[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('port', 'port'),
        _FwField('protocol', 'protocol'),
        _FwField('mappingIp', t.mappingIp),
        _FwField('mappingPort', t.mappingPort),
        _FwField('ifName', 'ifName'),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'port': _rawStr(current?['port']),
        'protocol': _rawStr(current?['protocol']).isEmpty
            ? 'TCP'
            : _rawStr(current?['protocol']),
        'mappingIp': _rawStr(current?['mappingIp']),
        'mappingPort': _rawStr(current?['mappingPort']),
        'ifName': _rawStr(current?['ifName']).isEmpty
            ? 'DEFAULT'
            : _rawStr(current?['ifName']),
        'remark': _rawStr(current?['remark']),
      },
    );
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final port = _rawStr(result['port']);
    final systemPorts = state.systemPort.split(' ').map((value) {
      return value.trim();
    }).toList();
    if (port.isNotEmpty && systemPorts.contains(port)) {
      context.showError(message: t.systemPortConflict);
      return;
    }
    final mappingIp = _rawStr(result['mappingIp']);
    final mappingPort = _rawStr(result['mappingPort']);
    final entry = <String, dynamic>{
      'port': port,
      'mappingIpPort': mappingIp.isEmpty ? '' : '$mappingIp:$mappingPort',
      'mappingIp': mappingIp,
      'mappingPort': mappingPort,
      'remark': _rawStr(result['remark']),
      'enableRule': current?['enableRule'] ?? true,
      'protocol': _rawStr(result['protocol']).isEmpty
          ? 'TCP'
          : _rawStr(result['protocol']),
      'ifName': _rawStr(result['ifName']).isEmpty
          ? 'DEFAULT'
          : _rawStr(result['ifName']),
    };
    setState(() {
      if (index == null) {
        _portForward.add(entry);
      } else {
        _portForward[index] = entry;
      }
    });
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

  void _seedFromState(FirewallState state) {
    if (_seeded || state.loading) {
      return;
    }
    _portForward = _copyMaps(state.portForward);
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<FirewallBloc, FirewallState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'saved') {
          context.showSnackBar(message: t.saved);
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
            context.read<FirewallBloc>().add(const FirewallRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _ruleSection(
                context,
                title: t.portForwarding,
                entries: _portForward,
                titleOf: (entry) {
                  return '${_txt(entry['port'])} -> ${_txt(entry['mappingIpPort'])}';
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry['protocol'])} ${_rawStr(entry['ifName'])} ${_rawStr(entry['remark'])}';
                },
                onAdd: () {
                  _editPortForward(context, state, null);
                },
                onEdit: (index) {
                  _editPortForward(context, state, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    PortForwardApplied(List<dynamic>.from(_portForward)),
                  );
                },
                busy: busy,
              ),
            ],
          ),
        );
      },
    );
  }
}
