import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/firewall/bloc/firewall_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/ip_mac_binding.dart';
import 'package:zlt_x28/models/speed_limit.dart';
import 'package:zlt_x28/models/game_traffic.dart';
import 'package:zlt_x28/models/static_arp_entry.dart';

class _FwField {
  const _FwField(this.key, this.label, {this.options = const <String>[]});

  final String key;
  final String label;
  final List<String> options;
}

class _FwSwitchSpec {
  const _FwSwitchSpec(this.key, this.label, this.initial);

  final String key;
  final String label;
  final bool initial;
}

class FirewallBindingSpeedScreen extends StatefulWidget {
  const FirewallBindingSpeedScreen({super.key});

  @override
  State<FirewallBindingSpeedScreen> createState() {
    return _FirewallBindingSpeedScreenState();
  }
}

class _FirewallBindingSpeedScreenState
    extends State<FirewallBindingSpeedScreen> {
  List<IpMacBindingEntry> _bindings = <IpMacBindingEntry>[];
  List<SpeedLimitEntry> _speedLimit = <SpeedLimitEntry>[];
  List<GameTrafficEntry> _gameTraffic = <GameTrafficEntry>[];
  List<StaticArpEntry> _staticArp = <StaticArpEntry>[];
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

  String _normalizeMac(String value) {
    final pairs = RegExp(r'[0-9a-fA-F]{2}').allMatches(value).map((m) {
      return m.group(0)!;
    }).toList();
    if (pairs.length != 6) {
      return '';
    }
    return pairs.join(':').toUpperCase();
  }

  Widget _applyButton(bool busy, VoidCallback onPressed) {
    final t = AppLocalizations.of(context)!;
    return FilledButton.icon(
      onPressed: busy ? null : onPressed,
      icon: const Icon(Icons.save_outlined),
      label: Text(busy ? t.loading : t.applySettings),
    );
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
    final dropdownValues = <String, String>{};
    for (final field in fields) {
      if (field.options.isNotEmpty) {
        final initialValue = initial[field.key] ?? '';
        dropdownValues[field.key] = field.options.contains(initialValue)
            ? initialValue
            : field.options.first;
      }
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
                      if (field.options.isNotEmpty)
                        DropdownButtonFormField<String>(
                          initialValue: dropdownValues[field.key],
                          decoration: InputDecoration(labelText: field.label),
                          items: field.options.map((value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value == null) {
                              return;
                            }
                            setDialogState(() {
                              dropdownValues[field.key] = value;
                            });
                          },
                        )
                      else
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
                    for (final entry in dropdownValues.entries) {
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
    required List<dynamic> entries,
    required String Function(dynamic) titleOf,
    required String Function(dynamic) subtitleOf,
    required VoidCallback onAdd,
    required void Function(int) onEdit,
    required VoidCallback onApply,
    required bool busy,
    VoidCallback? onClearAll,
    bool Function(dynamic)? isLocked,
  }) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (onClearAll != null && entries.isNotEmpty)
            IconButton(
              tooltip: t.clearAllRules,
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: busy
                  ? null
                  : () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (dialogContext) {
                          return AlertDialog(
                            title: Text(t.clearAllRules),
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
                        onClearAll();
                      }
                    },
            ),
          TextButton.icon(
            onPressed: busy ? null : onAdd,
            icon: const Icon(Icons.add),
            label: Text(t.add),
          ),
        ],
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
                trailing: isLocked != null && isLocked(entries[i])
                    ? IconButton(
                        tooltip: t.deviceLocked,
                        icon: const Icon(Icons.lock_outline),
                        onPressed: null,
                      )
                    : Wrap(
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

  Future<void> _editBinding(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    IpMacBindingEntry? current;
    if (index != null) {
      current = _bindings[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('ip', t.ipAddress),
        _FwField('mac', t.macAddress),
        _FwField('ippro', 'ippro', options: const <String>['IPV4', 'IPV6']),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'ip': _rawStr(current?.ip),
        'mac': _rawStr(current?.mac),
        'ippro': _rawStr(current?.ippro).isEmpty
            ? 'IPV4'
            : _rawStr(current?.ippro),
        'remark': _rawStr(current?.remark),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec('enableRule', t.enabled, current?.enableRule != false),
      ],
    );
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final mac = _normalizeMac(_rawStr(result['mac']));
    if (mac.isEmpty) {
      context.showError(message: t.invalidMac);
      return;
    }
    final entry = IpMacBindingEntry(
      flag: current?.flag,
      remark: _rawStr(result['remark']),
      ip: _rawStr(result['ip']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      mac: mac,
      enableRule: result['enableRule'] == true,
    );
    setState(() {
      if (index == null) {
        _bindings.add(entry);
      } else {
        _bindings[index] = entry;
      }
    });
  }

  Future<void> _editSpeedRule(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    SpeedLimitEntry? current;
    if (index != null) {
      current = _speedLimit[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('ip', t.ipAddress),
        _FwField('maxSpeed', t.maxSpeedLabel),
        _FwField('ippro', 'ippro', options: const <String>['IPV4', 'IPV6']),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'ip': _rawStr(current?.ip),
        'maxSpeed': _rawStr(current?.maxSpeed),
        'ippro': _rawStr(current?.ippro).isEmpty
            ? 'IPV4'
            : _rawStr(current?.ippro),
        'remark': _rawStr(current?.remark),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec('enableRule', t.enabled, current?.enableRule ?? true),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = SpeedLimitEntry(
      ip: _rawStr(result['ip']),
      maxSpeed: _rawStr(result['maxSpeed']),
      remark: _rawStr(result['remark']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      enableRule: result['enableRule'] == true,
    );
    setState(() {
      if (index == null) {
        _speedLimit.add(entry);
      } else {
        _speedLimit[index] = entry;
      }
    });
  }

  Future<void> _editGameRule(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    GameTrafficEntry? current;
    if (index != null) {
      current = _gameTraffic[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('destIp', t.destination),
        _FwField('ippro', 'ippro', options: const <String>['IPV4', 'IPV6']),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'destIp': _rawStr(current?.destIp),
        'ippro': _rawStr(current?.ippro).isEmpty
            ? 'IPV4'
            : _rawStr(current?.ippro),
        'remark': _rawStr(current?.remark),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec('enableRule', t.enabled, current?.enableRule ?? true),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = GameTrafficEntry(
      remark: _rawStr(result['remark']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      destIp: _rawStr(result['destIp']),
      enableRule: result['enableRule'] == true,
    );
    setState(() {
      if (index == null) {
        _gameTraffic.add(entry);
      } else {
        _gameTraffic[index] = entry;
      }
    });
  }

  bool _isInvalidMac(String mac) {
    final parts = mac.split(':');
    if (parts.length != 6) {
      return true;
    }
    final first = int.tryParse(parts[0], radix: 16) ?? 0;
    if (first % 2 == 1) {
      return true;
    }
    return mac == 'FF:FF:FF:FF:FF:FF' ||
        mac == '00:00:00:00:00:00' ||
        mac == '01:00:00:00:00:00';
  }

  Future<void> _editStaticArp(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    StaticArpEntry? current;
    if (index != null) {
      current = _staticArp[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('ip', t.ipAddress),
        _FwField('mac', t.macAddress),
        _FwField('ippro', 'ippro', options: const <String>['IPV4', 'IPV6']),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'ip': _rawStr(current?.ip),
        'mac': _rawStr(current?.mac),
        'ippro': _rawStr(current?.ippro).isEmpty
            ? 'IPV4'
            : _rawStr(current?.ippro),
        'remark': _rawStr(current?.remark),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec('enableRule', t.enabled, current?.enableRule ?? true),
      ],
    );
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final ip = _rawStr(result['ip']);
    final mac = _normalizeMac(_rawStr(result['mac']));
    if (ip.isEmpty) {
      context.showError(message: t.requiredField);
      return;
    }
    if (mac.isEmpty || _isInvalidMac(mac)) {
      context.showError(message: t.invalidMac);
      return;
    }
    if (index == null && _staticArp.length >= 32) {
      context.showError(message: t.ruleListFull);
      return;
    }
    final entry = StaticArpEntry(
      ip: ip,
      remark: _rawStr(result['remark']),
      mac: mac,
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      enableRule: result['enableRule'] == true,
    );
    for (var i = 0; i < _staticArp.length; i++) {
      final other = _staticArp[i];
      if (i != index &&
          other.ip == entry.ip &&
          other.mac == entry.mac &&
          other.ippro == entry.ippro) {
        context.showError(message: t.sameCellRecord);
        return;
      }
    }
    setState(() {
      if (index == null) {
        _staticArp.add(entry);
      } else {
        _staticArp[index] = entry;
      }
    });
  }

  void _seedFromState(FirewallState state) {
    if (_seeded || state.loading) {
      return;
    }
    _bindings = List<IpMacBindingEntry>.from(state.ipMacBinding);
    _speedLimit = List<SpeedLimitEntry>.from(state.speedLimit);
    _gameTraffic = List<GameTrafficEntry>.from(state.gameTraffic);
    _staticArp = List<StaticArpEntry>.from(state.staticArpBinding);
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
        _seedFromState(state);
        final busy = state.actionLoading;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<FirewallBloc>().add(const FirewallRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              _ruleSection(
                context,
                title: t.ipMacBindingFw,
                entries: _bindings,
                titleOf: (entry) {
                  return '${_txt(entry.ip)} -> ${_txt(entry.mac)}';
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry.ippro)} ${_rawStr(entry.remark)}';
                },
                onAdd: () {
                  _editBinding(context, null);
                },
                onEdit: (index) {
                  _editBinding(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(BindingApplied(_bindings));
                },
                busy: busy,
                isLocked: (entry) {
                  return entry is IpMacBindingEntry && entry.flag == '1';
                },
              ),
              _ruleSection(
                context,
                title: t.speedLimitSettings,
                entries: _speedLimit,
                titleOf: (entry) {
                  return _txt(entry.ip);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry.maxSpeed)} ${_rawStr(entry.ippro)} ${_rawStr(entry.remark)}';
                },
                onAdd: () {
                  _editSpeedRule(context, null);
                },
                onEdit: (index) {
                  _editSpeedRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    SpeedLimitApplied(_speedLimit),
                  );
                },
                busy: busy,
                onClearAll: () {
                  setState(() {
                    _speedLimit.clear();
                  });
                },
              ),
              _ruleSection(
                context,
                title: t.gameTrafficSettings,
                entries: _gameTraffic,
                titleOf: (entry) {
                  return _txt(entry.destIp);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry.ippro)} ${_rawStr(entry.remark)}';
                },
                onAdd: () {
                  _editGameRule(context, null);
                },
                onEdit: (index) {
                  _editGameRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    GameTrafficApplied(_gameTraffic),
                  );
                },
                busy: busy,
                onClearAll: () {
                  setState(() {
                    _gameTraffic.clear();
                  });
                },
              ),
              _ruleSection(
                context,
                title: t.staticArp,
                entries: _staticArp,
                titleOf: (entry) {
                  return '${_txt(entry.ip)} -> ${_txt(entry.mac)}';
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry.ippro)} ${_rawStr(entry.remark)}';
                },
                onAdd: () {
                  _editStaticArp(context, null);
                },
                onEdit: (index) {
                  _editStaticArp(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    StaticArpApplied(_staticArp),
                  );
                },
                busy: busy,
                onClearAll: () {
                  setState(() {
                    _staticArp.clear();
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
