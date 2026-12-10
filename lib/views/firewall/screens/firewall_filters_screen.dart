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

  bool _isOn(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = _rawStr(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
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
    required List<dynamic> entries,
    required String Function(dynamic) titleOf,
    required String Function(dynamic) subtitleOf,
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

  Future<void> _editIpPortFilter(BuildContext context, int? index) async {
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
        _FwField('protocol', 'protocol'),
        _FwField('ippro', 'ippro'),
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
        _FwSwitchSpec('enableLink', 'enableLink', _isOn(current?.enableLink)),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final ipBegin = _rawStr(result['ipBegin']);
    final ipEnd = _rawStr(result['ipEnd']);
    final destBegin = _rawStr(result['ipBegin2']);
    final destEnd = _rawStr(result['ipEnd2']);
    final entry = IpPortFilterEntry(
      enableLink: result['enableLink'] == true,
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
      enableRule: current?.enableRule ?? true,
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
        _FwField('ippro', 'ippro'),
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
        _FwSwitchSpec('enableLink', 'enableLink', _isOn(current?.enableLink)),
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
    final entry = FirewallMacFilterEntry(
      enableLink: result['enableLink'] == true,
      remark: _rawStr(result['remark']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      mac: mac,
      enableRule: current?.enableRule ?? true,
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
        _FwField('protocol', 'protocol'),
        _FwField('ippro', 'ippro'),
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
        _FwSwitchSpec('enableLink', 'enableLink', _isOn(current?.enableLink)),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = PortFilterEntry(
      enableLink: result['enableLink'] == true,
      remark: _rawStr(result['remark']),
      port: _rawStr(result['port']),
      protocol: _rawStr(result['protocol']).isEmpty
          ? 'tcp'
          : _rawStr(result['protocol']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      enableRule: current?.enableRule ?? true,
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
        _FwField('ippro', 'ippro'),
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
        _FwSwitchSpec('enableLink', 'enableLink', _isOn(current?.enableLink)),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = UrlFilterEntry(
      enableLink: result['enableLink'] == true,
      remark: _rawStr(result['remark']),
      ippro: _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      url: _rawStr(result['url']),
      enableRule: current?.enableRule ?? true,
    );
    setState(() {
      if (index == null) {
        _urlFilter.add(entry);
      } else {
        _urlFilter[index] = entry;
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
                    IpPortFilterApplied(
                      _ipPortFilter.map((entry) {
                        return entry.toJson();
                      }).toList(),
                    ),
                  );
                },
                busy: busy,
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
                    MacFilterRulesApplied(
                      _macFilterRules.map((entry) {
                        return entry.toJson();
                      }).toList(),
                    ),
                  );
                },
                busy: busy,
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
                    PortFilterApplied(
                      _portFilter.map((entry) {
                        return entry.toJson();
                      }).toList(),
                    ),
                  );
                },
                busy: busy,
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
                    UrlFilterApplied(
                      _urlFilter.map((entry) {
                        return entry.toJson();
                      }).toList(),
                    ),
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
