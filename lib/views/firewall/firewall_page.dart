import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/firewall_api.dart';
import 'package:zlt_x28/http/network_api.dart';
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

class FirewallPage extends StatelessWidget {
  const FirewallPage({super.key, required this.client});

  final BaseHttpClient client;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FirewallBloc>(
      create: (context) {
        return FirewallBloc(
          firewallApi: FirewallApi(client),
          networkApi: NetworkApi(client),
        )..add(const FirewallStarted());
      },
      child: const _FirewallView(),
    );
  }
}

class _FirewallView extends StatefulWidget {
  const _FirewallView();

  @override
  State<_FirewallView> createState() {
    return _FirewallViewState();
  }
}

class _FirewallViewState extends State<_FirewallView> {
  bool _fwOn = false;
  bool _dmzOn = false;
  final TextEditingController _dmzIpController = TextEditingController();
  final TextEditingController _remotePortController = TextEditingController();
  final TextEditingController _remoteHttpsPortController =
      TextEditingController();
  final TextEditingController _httpTypeController = TextEditingController();
  bool _upnpOn = false;
  bool _ddosOn = false;
  bool _ackFloodOn = false;
  bool _parentOn = false;
  bool _defaultAccept = true;
  bool _urlDefaultAccept = true;
  final Map<String, bool> _saSwitches = <String, bool>{};
  final Map<String, TextEditingController> _saControllers =
      <String, TextEditingController>{};
  List<Map<String, dynamic>> _portForward = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _ipPortFilter = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _macFilterRules = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _portFilter = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _urlFilter = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _bindings = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _speedLimit = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _gameTraffic = <Map<String, dynamic>>[];
  bool _seeded = false;

  static const List<String> _saSwitchKeys = <String>[
    'enable_icmp_from_lan_sw',
    'enable_icmp_from_wan_sw',
    'enable_web_login_from_lan_sw',
    'enable_web_login_from_wan_sw',
  ];

  static const List<String> _saIpPrefixes = <String>[
    'lan_ip_for_icmp',
    'wan_ip_for_icmp',
    'lan_ip_for_web_login',
    'wan_ip_for_web_login',
  ];

  @override
  void dispose() {
    _dmzIpController.dispose();
    _remotePortController.dispose();
    _remoteHttpsPortController.dispose();
    _httpTypeController.dispose();
    for (final controller in _saControllers.values) {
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

  List<Map<String, dynamic>> _copyMaps(List<dynamic> items) {
    final result = <Map<String, dynamic>>[];
    for (final item in items) {
      if (item is Map) {
        result.add(Map<String, dynamic>.from(item));
      }
    }
    return result;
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

  bool _acceptAllOf(List<dynamic> datas) {
    if (datas.isEmpty) {
      return true;
    }
    final first = datas.first;
    if (first is Map) {
      final value = first['acceptAll'];
      if (value == true) {
        return true;
      }
      final text = _rawStr(value).toLowerCase();
      return text == 'true' || text == '1';
    }
    return true;
  }

  void _seedFromState(FirewallState state) {
    if (_seeded || state.loading) {
      return;
    }
    _fwOn = _isOn(state.fwSwitch['fw_switch']);
    _dmzOn = _isOn(state.dmz['enabled']);
    _dmzIpController.text = _rawStr(state.dmz['ip']);
    _remotePortController.text = _rawStr(state.remoteWebPort['remotePort']);
    _remoteHttpsPortController.text = _rawStr(
      state.remoteWebPort['remoteHttpsPort'],
    );
    _httpTypeController.text = _rawStr(state.remoteWebPort['http_type']);
    _upnpOn = _isOn(state.upnp['upnpSwitch']);
    _ddosOn = _isOn(state.ddos['ddosSwich']);
    _ackFloodOn = _isOn(state.ddos['ackFloodSwich']);
    _parentOn = _isOn(state.parentControl['enable']);
    _defaultAccept = _acceptAllOf(state.defaultFilter);
    _urlDefaultAccept = _acceptAllOf(state.urlDefaultFilter);

    for (final controller in _saControllers.values) {
      controller.dispose();
    }
    _saControllers.clear();
    _saSwitches.clear();
    for (final key in _saSwitchKeys) {
      _saSwitches[key] = _isOn(state.simpleAccess[key]);
    }
    for (final prefix in _saIpPrefixes) {
      for (var i = 0; i < 5; i++) {
        final key = '${prefix}_$i';
        _saControllers[key] = TextEditingController(
          text: _rawStr(state.simpleAccess[key]),
        );
      }
    }

    _portForward = _copyMaps(state.portForward);
    _ipPortFilter = _copyMaps(state.ipPortFilter);
    _macFilterRules = _copyMaps(state.macFilterRules);
    _portFilter = _copyMaps(state.portFilter);
    _urlFilter = _copyMaps(state.urlFilter);
    _bindings = _copyMaps(state.ipMacBinding);
    _speedLimit = _copyMaps(state.speedLimit);
    _gameTraffic = _copyMaps(state.gameTraffic);
    _seeded = true;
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

  (String, String) _splitRange(String value) {
    final parts = value.split('-');
    if (parts.length >= 2) {
      return (parts[0].trim(), parts.sublist(1).join('-').trim());
    }
    return (value.trim(), '');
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

  Future<void> _editIpPortFilter(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    Map<String, dynamic>? current;
    if (index != null) {
      current = _ipPortFilter[index];
    }
    final ipRange = _splitRange(_rawStr(current?['ip']));
    final destRange = _splitRange(_rawStr(current?['destIp']));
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
        'protocol': _rawStr(current?['protocol']).isEmpty
            ? 'TCP'
            : _rawStr(current?['protocol']),
        'ippro': _rawStr(current?['ippro']).isEmpty
            ? 'IPV4'
            : _rawStr(current?['ippro']),
        'ipBegin': ipRange.$1,
        'ipEnd': ipRange.$2,
        'ipBegin2': destRange.$1,
        'ipEnd2': destRange.$2,
        'srcPort': _rawStr(current?['srcPort']),
        'destPort': _rawStr(current?['destPort']),
        'remark': _rawStr(current?['remark']),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec(
          'enableLink',
          'enableLink',
          _isOn(current?['enableLink']),
        ),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final ipBegin = _rawStr(result['ipBegin']);
    final ipEnd = _rawStr(result['ipEnd']);
    final destBegin = _rawStr(result['ipBegin2']);
    final destEnd = _rawStr(result['ipEnd2']);
    final entry = <String, dynamic>{
      'enableLink': result['enableLink'] == true,
      'remark': _rawStr(result['remark']),
      'ip': ipEnd.isEmpty ? ipBegin : '$ipBegin-$ipEnd',
      'destIp': destEnd.isEmpty ? destBegin : '$destBegin-$destEnd',
      'srcPort': _rawStr(result['srcPort']),
      'destPort': _rawStr(result['destPort']),
      'protocol': _rawStr(result['protocol']).isEmpty
          ? 'TCP'
          : _rawStr(result['protocol']),
      'ippro': _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      'enableRule': current?['enableRule'] ?? true,
    };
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
    Map<String, dynamic>? current;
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
        'mac': _rawStr(current?['mac']),
        'ippro': _rawStr(current?['ippro']).isEmpty
            ? 'IPV4'
            : _rawStr(current?['ippro']),
        'remark': _rawStr(current?['remark']),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec(
          'enableLink',
          'enableLink',
          _isOn(current?['enableLink']),
        ),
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
    final entry = <String, dynamic>{
      'enableLink': result['enableLink'] == true,
      'remark': _rawStr(result['remark']),
      'ippro': _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      'mac': mac,
      'enableRule': current?['enableRule'] ?? true,
    };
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
    Map<String, dynamic>? current;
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
        'port': _rawStr(current?['port']),
        'protocol': _rawStr(current?['protocol']).isEmpty
            ? 'tcp'
            : _rawStr(current?['protocol']),
        'ippro': _rawStr(current?['ippro']).isEmpty
            ? 'IPV4'
            : _rawStr(current?['ippro']),
        'remark': _rawStr(current?['remark']),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec(
          'enableLink',
          'enableLink',
          _isOn(current?['enableLink']),
        ),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = <String, dynamic>{
      'enableLink': result['enableLink'] == true,
      'remark': _rawStr(result['remark']),
      'port': _rawStr(result['port']),
      'protocol': _rawStr(result['protocol']).isEmpty
          ? 'tcp'
          : _rawStr(result['protocol']),
      'ippro': _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      'enableRule': current?['enableRule'] ?? true,
    };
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
    Map<String, dynamic>? current;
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
        'url': _rawStr(current?['url']),
        'ippro': _rawStr(current?['ippro']).isEmpty
            ? 'IPV4'
            : _rawStr(current?['ippro']),
        'remark': _rawStr(current?['remark']),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec(
          'enableLink',
          'enableLink',
          _isOn(current?['enableLink']),
        ),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = <String, dynamic>{
      'enableLink': result['enableLink'] == true,
      'remark': _rawStr(result['remark']),
      'ippro': _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      'url': _rawStr(result['url']),
      'enableRule': current?['enableRule'] ?? true,
    };
    setState(() {
      if (index == null) {
        _urlFilter.add(entry);
      } else {
        _urlFilter[index] = entry;
      }
    });
  }

  Future<void> _editBinding(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    Map<String, dynamic>? current;
    if (index != null) {
      current = _bindings[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('ip', t.ipAddress),
        _FwField('mac', t.macAddress),
        _FwField('ippro', 'ippro'),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'ip': _rawStr(current?['ip']),
        'mac': _rawStr(current?['mac']),
        'ippro': _rawStr(current?['ippro']).isEmpty
            ? 'IPV4'
            : _rawStr(current?['ippro']),
        'remark': _rawStr(current?['remark']),
      },
      switches: <_FwSwitchSpec>[
        _FwSwitchSpec('enableRule', t.enabled, current?['enableRule'] != false),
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
    final entry = <String, dynamic>{
      if (current != null && current['flag'] != null) 'flag': current['flag'],
      'remark': _rawStr(result['remark']),
      'ip': _rawStr(result['ip']),
      'ippro': _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      'mac': mac,
      'enableRule': result['enableRule'] == true,
    };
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
    Map<String, dynamic>? current;
    if (index != null) {
      current = _speedLimit[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('ip', t.ipAddress),
        _FwField('maxSpeed', 'maxSpeed'),
        _FwField('ippro', 'ippro'),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'ip': _rawStr(current?['ip']),
        'maxSpeed': _rawStr(current?['maxSpeed']),
        'ippro': _rawStr(current?['ippro']).isEmpty
            ? 'IPV4'
            : _rawStr(current?['ippro']),
        'remark': _rawStr(current?['remark']),
      },
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = <String, dynamic>{
      'ip': _rawStr(result['ip']),
      'maxSpeed': _rawStr(result['maxSpeed']),
      'remark': _rawStr(result['remark']),
      'ippro': _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      'enableRule': current?['enableRule'] ?? true,
    };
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
    Map<String, dynamic>? current;
    if (index != null) {
      current = _gameTraffic[index];
    }
    final result = await _showRuleDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_FwField>[
        _FwField('destIp', t.destination),
        _FwField('ippro', 'ippro'),
        _FwField('remark', t.remarks),
      ],
      initial: <String, String>{
        'destIp': _rawStr(current?['destIp']),
        'ippro': _rawStr(current?['ippro']).isEmpty
            ? 'IPV4'
            : _rawStr(current?['ippro']),
        'remark': _rawStr(current?['remark']),
      },
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = <String, dynamic>{
      'remark': _rawStr(result['remark']),
      'ippro': _rawStr(result['ippro']).isEmpty
          ? 'IPV4'
          : _rawStr(result['ippro']),
      'destIp': _rawStr(result['destIp']),
      'enableRule': current?['enableRule'] ?? true,
    };
    setState(() {
      if (index == null) {
        _gameTraffic.add(entry);
      } else {
        _gameTraffic[index] = entry;
      }
    });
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
            context.read<FirewallBloc>().add(const FirewallRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.fwMasterSwitch,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.fwMasterSwitch, _fwOn, busy, (value) {
                      setState(() {
                        _fwOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(FwSwitchApplied(_fwOn));
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.dmzSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.enabled, _dmzOn, busy, (value) {
                      setState(() {
                        _dmzOn = value;
                      });
                    }),
                    _textField(_dmzIpController, t.ipAddress, enabled: !busy),
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DmzApplied(<String, dynamic>{
                          'enabled': _dmzOn ? '1' : '0',
                          'ip': _dmzIpController.text.trim(),
                        }),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.remoteWebPort,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _textField(
                      _httpTypeController,
                      'http_type',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _remotePortController,
                      'remotePort',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _remoteHttpsPortController,
                      'remoteHttpsPort',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      final data =
                          Map<String, dynamic>.from(state.remoteWebPort)
                            ..remove('success')
                            ..remove('cmd')
                            ..remove('message');
                      data['http_type'] = _httpTypeController.text.trim();
                      data['remotePort'] = _remotePortController.text.trim();
                      data['remoteHttpsPort'] = _remoteHttpsPortController.text
                          .trim();
                      context.read<FirewallBloc>().add(
                        RemoteWebPortApplied(data),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.upnpSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.upnpSettings, _upnpOn, busy, (value) {
                      setState(() {
                        _upnpOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(UpnpApplied(_upnpOn));
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.ddosProtection,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile('ddosSwich', _ddosOn, busy, (value) {
                      setState(() {
                        _ddosOn = value;
                      });
                    }),
                    _switchTile('ackFloodSwich', _ackFloodOn, busy, (value) {
                      setState(() {
                        _ackFloodOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DdosApplied(<String, dynamic>{
                          'ddosSwich': _ddosOn ? '1' : '0',
                          'ackFloodSwich': _ackFloodOn ? '1' : '0',
                        }),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.simpleAccess,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final key in _saSwitchKeys)
                      _switchTile(key, _saSwitches[key] ?? false, busy, (
                        value,
                      ) {
                        setState(() {
                          _saSwitches[key] = value;
                        });
                      }),
                    for (final prefix in _saIpPrefixes)
                      for (var i = 0; i < 5; i++) ...[
                        _textField(
                          _saControllers['${prefix}_$i']!,
                          '${prefix}_$i',
                          enabled: !busy,
                        ),
                        const SizedBox(height: 12),
                      ],
                    _applyButton(busy, () {
                      final data = <String, dynamic>{};
                      for (final entry in _saSwitches.entries) {
                        data[entry.key] = entry.value ? '1' : '0';
                      }
                      for (final entry in _saControllers.entries) {
                        data[entry.key] = entry.value.text.trim();
                      }
                      context.read<FirewallBloc>().add(
                        SimpleAccessApplied(data),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.parentControl,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.parentControl, _parentOn, busy, (value) {
                      setState(() {
                        _parentOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        ParentApplied(_parentOn),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.defaultPolicy,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RadioGroup<bool>(
                      groupValue: _defaultAccept,
                      onChanged: (value) {
                        if (busy || value == null) {
                          return;
                        }
                        setState(() {
                          _defaultAccept = value;
                        });
                      },
                      child: Column(
                        children: [
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: true,
                            title: Text(t.acceptAllLabel),
                          ),
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: false,
                            title: Text(t.denyAllLabel),
                          ),
                        ],
                      ),
                    ),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DefaultPolicyApplied(
                          acceptAll: _defaultAccept,
                          isUrl: false,
                        ),
                      );
                    }),
                    const SizedBox(height: 16),
                    const Divider(height: 1),
                    const SizedBox(height: 8),
                    RadioGroup<bool>(
                      groupValue: _urlDefaultAccept,
                      onChanged: (value) {
                        if (busy || value == null) {
                          return;
                        }
                        setState(() {
                          _urlDefaultAccept = value;
                        });
                      },
                      child: Column(
                        children: [
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: true,
                            title: Text('URL: ${t.acceptAllLabel}'),
                          ),
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: false,
                            title: Text('URL: ${t.denyAllLabel}'),
                          ),
                        ],
                      ),
                    ),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DefaultPolicyApplied(
                          acceptAll: _urlDefaultAccept,
                          isUrl: true,
                        ),
                      );
                    }),
                  ],
                ),
              ),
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
              _ruleSection(
                context,
                title: t.ipPortFilter,
                entries: _ipPortFilter,
                titleOf: (entry) {
                  return '${_txt(entry['ip'])} -> ${_txt(entry['destIp'])}';
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry['protocol'])} ${_rawStr(entry['srcPort'])}:${_rawStr(entry['destPort'])} ${_rawStr(entry['remark'])}';
                },
                onAdd: () {
                  _editIpPortFilter(context, null);
                },
                onEdit: (index) {
                  _editIpPortFilter(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    IpPortFilterApplied(List<dynamic>.from(_ipPortFilter)),
                  );
                },
                busy: busy,
              ),
              _ruleSection(
                context,
                title: t.macFilter,
                entries: _macFilterRules,
                titleOf: (entry) {
                  return _txt(entry['mac']);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry['ippro'])} ${_rawStr(entry['remark'])}';
                },
                onAdd: () {
                  _editMacRule(context, null);
                },
                onEdit: (index) {
                  _editMacRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    MacFilterRulesApplied(List<dynamic>.from(_macFilterRules)),
                  );
                },
                busy: busy,
              ),
              _ruleSection(
                context,
                title: t.portFilter,
                entries: _portFilter,
                titleOf: (entry) {
                  return _txt(entry['port']);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry['protocol'])} ${_rawStr(entry['ippro'])} ${_rawStr(entry['remark'])}';
                },
                onAdd: () {
                  _editPortRule(context, null);
                },
                onEdit: (index) {
                  _editPortRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    PortFilterApplied(List<dynamic>.from(_portFilter)),
                  );
                },
                busy: busy,
              ),
              _ruleSection(
                context,
                title: t.urlFilter,
                entries: _urlFilter,
                titleOf: (entry) {
                  return _txt(entry['url']);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry['ippro'])} ${_rawStr(entry['remark'])}';
                },
                onAdd: () {
                  _editUrlRule(context, null);
                },
                onEdit: (index) {
                  _editUrlRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    UrlFilterApplied(List<dynamic>.from(_urlFilter)),
                  );
                },
                busy: busy,
              ),
              _ruleSection(
                context,
                title: t.ipMacBindingFw,
                entries: _bindings,
                titleOf: (entry) {
                  return '${_txt(entry['ip'])} -> ${_txt(entry['mac'])}';
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry['ippro'])} ${_rawStr(entry['remark'])}';
                },
                onAdd: () {
                  _editBinding(context, null);
                },
                onEdit: (index) {
                  _editBinding(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    BindingApplied(List<dynamic>.from(_bindings)),
                  );
                },
                busy: busy,
              ),
              _ruleSection(
                context,
                title: t.speedLimitSettings,
                entries: _speedLimit,
                titleOf: (entry) {
                  return _txt(entry['ip']);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry['maxSpeed'])} ${_rawStr(entry['ippro'])} ${_rawStr(entry['remark'])}';
                },
                onAdd: () {
                  _editSpeedRule(context, null);
                },
                onEdit: (index) {
                  _editSpeedRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    SpeedLimitApplied(List<dynamic>.from(_speedLimit)),
                  );
                },
                busy: busy,
              ),
              _ruleSection(
                context,
                title: t.gameTrafficSettings,
                entries: _gameTraffic,
                titleOf: (entry) {
                  return _txt(entry['destIp']);
                },
                subtitleOf: (entry) {
                  return '${_rawStr(entry['ippro'])} ${_rawStr(entry['remark'])}';
                },
                onAdd: () {
                  _editGameRule(context, null);
                },
                onEdit: (index) {
                  _editGameRule(context, index);
                },
                onApply: () {
                  context.read<FirewallBloc>().add(
                    GameTrafficApplied(List<dynamic>.from(_gameTraffic)),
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
