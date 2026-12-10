import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/firewall/bloc/firewall_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/ip_port_filter.dart';
import 'package:zlt_x28/models/firewall_mac_filter.dart';
import 'package:zlt_x28/models/url_filter.dart';
import 'package:zlt_x28/models/port_filter.dart';
import 'package:zlt_x28/models/acl_entry.dart';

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

class FirewallFiltersScreen extends StatefulWidget {
  const FirewallFiltersScreen({super.key});

  @override
  State<FirewallFiltersScreen> createState() {
    return _FirewallFiltersScreenState();
  }
}

class _FirewallFiltersScreenState extends State<FirewallFiltersScreen> {
  List<IpPortFilterEntry> _ipPortFilter = <IpPortFilterEntry>[];
  List<FirewallMacFilterEntry> _macFilterRules = <FirewallMacFilterEntry>[];
  List<PortFilterEntry> _portFilter = <PortFilterEntry>[];
  List<UrlFilterEntry> _urlFilter = <UrlFilterEntry>[];
  List<AclEntry> _acl = <AclEntry>[];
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

  (String, String) _splitRange(String value) {
    final parts = value.split('-');
    if (parts.length >= 2) {
      return (parts[0].trim(), parts.sublist(1).join('-').trim());
    }
    return (value.trim(), '');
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
    Widget? extraTrailing,
  }) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          ?extraTrailing,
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

  bool _derivedEnableLink(FirewallState state, String ippro, String kind) {
    bool? acceptAll;
    if (kind == 'url') {
      for (final entry in state.urlDefaultFilter) {
        if (entry.ippro == ippro) {
          acceptAll = entry.acceptAll;
        }
      }
    } else if (kind == 'mac') {
      for (final entry in state.macDefaultFilter) {
        if (entry.ippro == ippro) {
          acceptAll = entry.acceptAll;
        }
      }
    } else {
      for (final entry in state.defaultFilter) {
        if (entry.ippro == ippro) {
          acceptAll = entry.acceptAll;
        }
      }
    }
    return acceptAll == null ? false : !acceptAll;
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
    if (mac == 'FF:FF:FF:FF:FF:FF' || mac == '00:00:00:00:00:00') {
      return true;
    }
    if (mac == '01:00:00:00:00:00') {
      return true;
    }
    return false;
  }

  Future<void> _showMacBatchDialog(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    String? errorText;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(t.batchAddMacs),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    TextField(
                      controller: controller,
                      minLines: 3,
                      maxLines: 6,
                      decoration: InputDecoration(labelText: t.macAddress),
                    ),
                    if (errorText != null) ...<Widget>[
                      const SizedBox(height: 8),
                      Text(
                        errorText!,
                        style: TextStyle(
                          color: Theme.of(context2).colorScheme.error,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    dialogContext.navigatorPop();
                  },
                  child: Text(t.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    final state = context.read<FirewallBloc>().state;
                    final tokens = controller.text
                        .split(RegExp(r'[\s,;]+'))
                        .where((token) {
                          return token.trim().isNotEmpty;
                        })
                        .toList();
                    final added = <FirewallMacFilterEntry>[];
                    String? error;
                    for (final token in tokens) {
                      final mac = _normalizeMac(token);
                      if (mac.isEmpty || _isInvalidMac(mac)) {
                        error = t.invalidMac;
                        break;
                      }
                      var exists = false;
                      for (final entry in _macFilterRules) {
                        if (entry.mac == mac) {
                          exists = true;
                        }
                      }
                      for (final entry in added) {
                        if (entry.mac == mac) {
                          exists = true;
                        }
                      }
                      if (!exists) {
                        added.add(
                          FirewallMacFilterEntry(
                            enableLink: _derivedEnableLink(
                              state,
                              'IPV4',
                              'mac',
                            ),
                            remark: '',
                            ippro: 'IPV4',
                            mac: mac,
                            enableRule: true,
                          ),
                        );
                      }
                    }
                    if (error != null) {
                      setDialogState(() {
                        errorText = error;
                      });
                      return;
                    }
                    setState(() {
                      _macFilterRules.addAll(added);
                    });
                    dialogContext.navigatorPop();
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    controller.dispose();
  }

  Future<void> _editIpPortFilter(BuildContext context, int? index) async {
    final fwState = context.read<FirewallBloc>().state;
    final t = AppLocalizations.of(context)!;
    IpPortFilterEntry? current;
    if (index != null) {
      current = _ipPortFilter[index];
    }
    final ipRange = _splitRange(_rawStr(current?.ip));
    final destRange = _splitRange(_rawStr(current?.destIp));
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField(
          'protocol',
          'protocol',
          options: const <String>['TCP', 'UDP', 'ICMP'],
        ),
        _FwField('ippro', 'ippro', options: const <String>['IPV4', 'IPV6']),
        _FwField('ipBegin', 'ipBegin'),
        _FwField('ipEnd', 'ipEnd'),
        _FwField('ipBegin2', 'destIpBegin'),
        _FwField('ipEnd2', 'destIpEnd'),
        _FwField('srcPort', 'srcPort'),
        _FwField('destPort', 'destPort'),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'protocol': _rawStr(current?.protocol).isEmpty
            ? 'TCP'
            : _rawStr(current?.protocol),
        'ippro': _rawStr(current?.ippro).isEmpty
            ? 'IPV4'
            : _rawStr(current?.ippro),
        'ipBegin': ipRange.$1,
        'ipEnd': ipRange.$2,
        'ipBegin2': destRange.$1,
        'ipEnd2': destRange.$2,
        'srcPort': _rawStr(current?.srcPort),
        'destPort': _rawStr(current?.destPort),
        'remark': _rawStr(current?.remark),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec('enableRule', t.enabled, current?.enableRule ?? true),
      ],
    );
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final ipBegin = _rawStr(result['ipBegin']);
    final ipEnd = _rawStr(result['ipEnd']);
    final destBegin = _rawStr(result['ipBegin2']);
    final destEnd = _rawStr(result['ipEnd2']);
    final entry = IpPortFilterEntry(
      enableLink: _derivedEnableLink(
        fwState,
        _rawStr(result['ippro']).isEmpty ? 'IPV4' : _rawStr(result['ippro']),
        'ip',
      ),
      remark: _rawStr(result['remark']),
      ip: ipEnd.isEmpty ? ipBegin : '$ipBegin-$ipEnd',
      destIp: destEnd.isEmpty ? destBegin : '$destBegin-$destEnd',
      srcPort: _rawStr(result['srcPort']),
      destPort: _rawStr(result['destPort']),
      protocol: _rawStr(result['protocol']).isEmpty
          ? 'TCP'
          : _rawStr(result['protocol']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      enableRule: result['enableRule'] == true,
    );
    setState(() {
      if (index == null) {
        _ipPortFilter.add(entry);
      } else {
        _ipPortFilter[index] = entry;
      }
    });
  }

  Future<void> _editMacRule(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    FirewallMacFilterEntry? current;
    if (index != null) {
      current = _macFilterRules[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('mac', t.macAddress),
        _FwField(
          'ippro',
          'ippro',
          options: const <String>['IPV4', 'IPV6', 'IPV4V6'],
        ),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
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
    final mac = _normalizeMac(_rawStr(result['mac']));
    if (mac.isEmpty || _isInvalidMac(mac)) {
      context.showError(message: t.invalidMac);
      return;
    }
    var duplicate = false;
    for (var i = 0; i < _macFilterRules.length; i++) {
      if (i != index && _macFilterRules[i].mac == mac) {
        duplicate = true;
      }
    }
    if (duplicate) {
      context.showError(message: t.sameCellRecord);
      return;
    }
    final fwState = context.read<FirewallBloc>().state;
    final entry = FirewallMacFilterEntry(
      enableLink: _derivedEnableLink(
        fwState,
        _rawStr(result['ippro']).isEmpty ? 'IPV4' : _rawStr(result['ippro']),
        'mac',
      ),
      remark: _rawStr(result['remark']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      mac: mac,
      enableRule: result['enableRule'] == true,
    );
    setState(() {
      if (index == null) {
        _macFilterRules.add(entry);
      } else {
        _macFilterRules[index] = entry;
      }
    });
  }

  Future<void> _editPortRule(BuildContext context, int? index) async {
    final fwState = context.read<FirewallBloc>().state;
    final t = AppLocalizations.of(context)!;
    PortFilterEntry? current;
    if (index != null) {
      current = _portFilter[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('port', 'port'),
        _FwField('protocol', 'protocol', options: const <String>['tcp', 'udp']),
        _FwField('ippro', 'ippro', options: const <String>['IPV4', 'IPV6']),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'port': _rawStr(current?.port),
        'protocol': _rawStr(current?.protocol).isEmpty
            ? 'tcp'
            : _rawStr(current?.protocol),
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
    final entry = PortFilterEntry(
      enableLink: _derivedEnableLink(
        fwState,
        _rawStr(result['ippro']).isEmpty ? 'IPV4' : _rawStr(result['ippro']),
        'ip',
      ),
      remark: _rawStr(result['remark']),
      port: _rawStr(result['port']),
      protocol: _rawStr(result['protocol']).isEmpty
          ? 'tcp'
          : _rawStr(result['protocol']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      enableRule: result['enableRule'] == true,
    );
    setState(() {
      if (index == null) {
        _portFilter.add(entry);
      } else {
        _portFilter[index] = entry;
      }
    });
  }

  Future<void> _editUrlRule(BuildContext context, int? index) async {
    final fwState = context.read<FirewallBloc>().state;
    final t = AppLocalizations.of(context)!;
    UrlFilterEntry? current;
    if (index != null) {
      current = _urlFilter[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('url', 'url'),
        _FwField('ippro', 'ippro', options: const <String>['IPV4', 'IPV6']),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'url': _rawStr(current?.url),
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
    final entry = UrlFilterEntry(
      enableLink: _derivedEnableLink(
        fwState,
        _rawStr(result['ippro']).isEmpty ? 'IPV4' : _rawStr(result['ippro']),
        'url',
      ),
      remark: _rawStr(result['remark']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      url: _rawStr(result['url']),
      enableRule: result['enableRule'] == true,
    );
    setState(() {
      if (index == null) {
        _urlFilter.add(entry);
      } else {
        _urlFilter[index] = entry;
      }
    });
  }

  Future<void> _editAcl(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    AclEntry? current;
    if (index != null) {
      current = _acl[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField(
          'protocol',
          'protocol',
          options: const <String>['ALL', 'TCP', 'UDP', 'ICMP'],
        ),
        _FwField('ippro', 'ippro', options: const <String>['IPV4', 'IPV6']),
        _FwField('srcIp', t.sourceAddress),
        _FwField('destIp', t.destination),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'protocol': _rawStr(current?.protocol).isEmpty
            ? 'ALL'
            : _rawStr(current?.protocol),
        'ippro': _rawStr(current?.ippro).isEmpty
            ? 'IPV4'
            : _rawStr(current?.ippro),
        'srcIp': _rawStr(current?.srcIp),
        'destIp': _rawStr(current?.destIp),
        'remark': _rawStr(current?.remark),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec('enableLink', t.acceptRule, current?.enableLink ?? true),
        _FwSwitchSpec('enableRule', t.enabled, current?.enableRule ?? true),
      ],
    );
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final srcIp = _rawStr(result['srcIp']);
    final destIp = _rawStr(result['destIp']);
    if (srcIp.isEmpty || destIp.isEmpty) {
      context.showError(message: t.requiredField);
      return;
    }
    if (index == null && _acl.length >= 32) {
      context.showError(message: t.ruleListFull);
      return;
    }
    final entry = AclEntry(
      protocol: _rawStr(result['protocol']).isEmpty
          ? 'ALL'
          : _rawStr(result['protocol']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      srcIp: srcIp,
      destIp: destIp,
      remark: _rawStr(result['remark']),
      enableLink: result['enableLink'] == true,
      enableRule: result['enableRule'] == true,
    );
    for (var i = 0; i < _acl.length; i++) {
      final other = _acl[i];
      if (i != index &&
          other.protocol == entry.protocol &&
          other.ippro == entry.ippro &&
          other.srcIp == entry.srcIp &&
          other.destIp == entry.destIp &&
          other.remark == entry.remark &&
          other.enableLink == entry.enableLink) {
        context.showError(message: t.sameCellRecord);
        return;
      }
    }
    setState(() {
      if (index == null) {
        _acl.add(entry);
      } else {
        _acl[index] = entry;
      }
    });
  }

  void _seedFromState(FirewallState state) {
    if (_seeded || state.loading) {
      return;
    }
    _ipPortFilter = List<IpPortFilterEntry>.from(state.ipPortFilter);
    _macFilterRules = List<FirewallMacFilterEntry>.from(state.macFilterRules);
    _portFilter = List<PortFilterEntry>.from(state.portFilter);
    _urlFilter = List<UrlFilterEntry>.from(state.urlFilter);
    _acl = List<AclEntry>.from(state.aclFilter);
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
                title: t.ipPortFilter,
                entries: _ipPortFilter,
                titleOf: (entry) {
                  return '${_txt(entry.ip)} -> ${_txt(entry.destIp)}';
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry.protocol)} ${_rawStr(entry.srcPort)}:${_rawStr(entry.destPort)} ${_rawStr(entry.remark)}';
                },
                onAdd: () {
                  _editIpPortFilter(context, null);
                },
                onEdit: (index) {
                  _editIpPortFilter(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    IpPortFilterApplied(_ipPortFilter),
                  );
                },
                busy: busy,
                onClearAll: () {
                  setState(() {
                    _ipPortFilter.clear();
                  });
                },
              ),
              _ruleSection(
                context,
                title: t.macFilter,
                entries: _macFilterRules,
                titleOf: (entry) {
                  return _txt(entry.mac);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry.ippro)} ${_rawStr(entry.remark)}';
                },
                onAdd: () {
                  _editMacRule(context, null);
                },
                onEdit: (index) {
                  _editMacRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    MacFilterRulesApplied(_macFilterRules),
                  );
                },
                busy: busy,
                onClearAll: () {
                  setState(() {
                    _macFilterRules.clear();
                  });
                },
                extraTrailing: TextButton.icon(
                  onPressed: busy
                      ? null
                      : () {
                          _showMacBatchDialog(context);
                        },
                  icon: const Icon(Icons.library_add_check_outlined),
                  label: Text(t.batchAddMacs),
                ),
              ),
              _ruleSection(
                context,
                title: t.portFilter,
                entries: _portFilter,
                titleOf: (entry) {
                  return _txt(entry.port);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry.protocol)} ${_rawStr(entry.ippro)} ${_rawStr(entry.remark)}';
                },
                onAdd: () {
                  _editPortRule(context, null);
                },
                onEdit: (index) {
                  _editPortRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    PortFilterApplied(_portFilter),
                  );
                },
                busy: busy,
                onClearAll: () {
                  setState(() {
                    _portFilter.clear();
                  });
                },
              ),
              _ruleSection(
                context,
                title: t.urlFilter,
                entries: _urlFilter,
                titleOf: (entry) {
                  return _txt(entry.url);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry.ippro)} ${_rawStr(entry.remark)}';
                },
                onAdd: () {
                  _editUrlRule(context, null);
                },
                onEdit: (index) {
                  _editUrlRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    UrlFilterApplied(_urlFilter),
                  );
                },
                busy: busy,
                onClearAll: () {
                  setState(() {
                    _urlFilter.clear();
                  });
                },
              ),
              _ruleSection(
                context,
                title: t.aclFilter,
                entries: _acl,
                titleOf: (entry) {
                  return '${_txt(entry.srcIp)} -> ${_txt(entry.destIp)}';
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry.protocol)} ${_rawStr(entry.ippro)} '
                      '${entry.enableLink == true ? t.acceptRule : t.denyAllLabel} '
                      '${_rawStr(entry.remark)}';
                },
                onAdd: () {
                  _editAcl(context, null);
                },
                onEdit: (index) {
                  _editAcl(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(AclApplied(_acl));
                },
                busy: busy,
                onClearAll: () {
                  setState(() {
                    _acl.clear();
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
