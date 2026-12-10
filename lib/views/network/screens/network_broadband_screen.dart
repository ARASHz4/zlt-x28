import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/broadband_config.dart';

const List<String> _broadbandFields = <String>[
  'LinkMode',
  'IpVersion',
  'IpMode',
  'IpAddr4',
  'Submask4',
  'Gateway4',
  'FirstDns4',
  'SecDns4',
  'IpAddr6',
  'IpAddr6Len',
  'Gateway6',
  'FirstDns6',
  'SecDns6',
  'Dhcpv6Mode',
  'MTU',
  'MRU',
  'UserName',
  'PassWd',
  'MacClone',
  'vlanId',
  'NatEnable',
  'dhcpSw',
  'dhcpBackWs',
  'vlanSw',
  'priorityStrategy',
  'uisMode',
];

const Map<String, List<String>> _selectOptions = <String, List<String>>{
  'LinkMode': <String>['0', '1'],
  'IpVersion': <String>['0', '1', '2'],
  'IpMode': <String>['0', '1', '2'],
  'Dhcpv6Mode': <String>['0', '1', '2', '3'],
  'priorityStrategy': <String>['0', '1'],
  'uisMode': <String>['0', '1'],
};

class NetworkBroadbandScreen extends StatefulWidget {
  const NetworkBroadbandScreen({super.key});

  @override
  State<NetworkBroadbandScreen> createState() {
    return _NetworkBroadbandScreenState();
  }
}

class _NetworkBroadbandScreenState extends State<NetworkBroadbandScreen> {
  bool _bbNatEnable = true;
  bool _bbDhcpSw = false;
  bool _bbDhcpBackWs = false;
  bool _bbVlanSw = false;
  final Map<String, String> _bbSelects = <String, String>{};
  final Map<String, TextEditingController> _bbControllers =
      <String, TextEditingController>{};
  bool _seeded = false;

  @override
  void dispose() {
    for (final controller in _bbControllers.values) {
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

  void _seedGenControllers(
    Map<String, TextEditingController> target,
    Map<String, dynamic> raw,
    List<String> fields,
  ) {
    for (final controller in target.values) {
      controller.dispose();
    }
    target.clear();
    for (final field in fields) {
      target[field] = TextEditingController(text: _rawStr(raw[field]));
    }
  }

  List<String> _optionsFor(String field) {
    final options = List<String>.from(
      _selectOptions[field] ?? const <String>[],
    );
    final current = _bbSelects[field] ?? '';
    if (current.isNotEmpty && !options.contains(current)) {
      options.insert(0, current);
    }
    return options;
  }

  Widget _genericConfigSection(
    BuildContext context, {
    required String title,
    required Map<String, TextEditingController> controllers,
    required List<String> fields,
    required Map<String, bool> switches,
    required void Function(String, bool) onSwitch,
    required VoidCallback onApply,
    required bool busy,
    Widget? header,
  }) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) ...[header, const SizedBox(height: 12)],
          for (final field in fields) ...[
            if (_selectOptions.containsKey(field))
              DropdownButtonFormField<String>(
                key: ValueKey<String>('$field:${_bbSelects[field] ?? ''}'),
                initialValue: _bbSelects[field] ?? '',
                decoration: InputDecoration(labelText: field),
                items: _optionsFor(field).map((option) {
                  return DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  );
                }).toList(),
                onChanged: busy
                    ? null
                    : (value) {
                        if (value == null) {
                          return;
                        }
                        setState(() {
                          _bbSelects[field] = value;
                        });
                      },
              )
            else if (switches.containsKey(field))
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(field),
                value: switches[field] ?? false,
                onChanged: busy
                    ? null
                    : (value) {
                        onSwitch(field, value);
                      },
              )
            else
              TextField(
                controller: controllers[field],
                enabled: !busy,
                obscureText: field.toLowerCase().contains('passwd'),
                decoration: InputDecoration(labelText: field),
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

  void _applyBroadband(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.broadband.toJson());
    for (final entry in _bbControllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    data['NatEnable'] = _bbNatEnable ? '1' : '0';
    data['dhcpSw'] = _bbDhcpSw ? '1' : '0';
    data['dhcpBackWs'] = _bbDhcpBackWs ? '1' : '0';
    data['vlanSw'] = _bbVlanSw ? '1' : '0';
    for (final entry in _bbSelects.entries) {
      data[entry.key] = entry.value;
    }
    context.read<NetworkBloc>().add(
      BroadbandApplied(BroadbandConfig.fromJson(data)),
    );
  }

  void _seedFromState(NetworkState state) {
    if (_seeded || state.loading) {
      return;
    }
    _bbNatEnable = _isOn(state.broadband.natEnable);
    _bbDhcpSw = _isOn(state.broadband.dhcpSw);
    _bbDhcpBackWs = _isOn(state.broadband.dhcpBackWs);
    _bbVlanSw = _isOn(state.broadband.vlanSw);
    _bbSelects['LinkMode'] = _rawStr(state.broadband.linkMode);
    _bbSelects['IpVersion'] = _rawStr(state.broadband.ipVersion);
    _bbSelects['IpMode'] = _rawStr(state.broadband.ipMode);
    _bbSelects['Dhcpv6Mode'] = _rawStr(state.broadband.dhcpv6Mode);
    _bbSelects['priorityStrategy'] = _rawStr(state.broadband.priorityStrategy);
    _bbSelects['uisMode'] = _rawStr(state.broadband.uisMode);
    _seedGenControllers(
      _bbControllers,
      state.broadband.toJson(),
      _broadbandFields,
    );
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<NetworkBloc, NetworkState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'broadband_updated') {
          context.showSnackBar(message: t.broadbandUpdated);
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
            context.read<NetworkBloc>().add(const NetworkRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              _genericConfigSection(
                context,
                title: t.broadbandWan,
                controllers: _bbControllers,
                fields: _broadbandFields,
                switches: <String, bool>{
                  'NatEnable': _bbNatEnable,
                  'dhcpSw': _bbDhcpSw,
                  'dhcpBackWs': _bbDhcpBackWs,
                  'vlanSw': _bbVlanSw,
                },
                onSwitch: (key, value) {
                  setState(() {
                    if (key == 'NatEnable') {
                      _bbNatEnable = value;
                    } else if (key == 'dhcpSw') {
                      _bbDhcpSw = value;
                    } else if (key == 'dhcpBackWs') {
                      _bbDhcpBackWs = value;
                    } else {
                      _bbVlanSw = value;
                    }
                  });
                },
                onApply: () {
                  _applyBroadband(context, state);
                },
                busy: busy,
                header: Column(
                  children: [
                    InfoRow(
                      label: t.networkMode,
                      value: _txt(state.broadband.networkMode),
                    ),
                    InfoRow(
                      label: 'wifiMode2',
                      value: _txt(state.broadband.wifiMode2),
                    ),
                    InfoRow(
                      label: 'wifiMode5',
                      value: _txt(state.broadband.wifiMode5),
                    ),
                    InfoRow(
                      label: 'backupDns1',
                      value: _txt(state.broadband.backupDns1),
                    ),
                    InfoRow(
                      label: 'backupDns2',
                      value: _txt(state.broadband.backupDns2),
                    ),
                    InfoRow(
                      label: 'backupGateway',
                      value: _txt(state.broadband.backupGateway),
                    ),
                    InfoRow(
                      label: 'backupNetmask',
                      value: _txt(state.broadband.backupNetmask),
                    ),
                    InfoRow(
                      label: 'dhcpAutoGateway',
                      value: _txt(state.broadband.dhcpAutoGateway),
                    ),
                    InfoRow(
                      label: 'dhcpAutoNetmask',
                      value: _txt(state.broadband.dhcpAutoNetmask),
                    ),
                    InfoRow(
                      label: 'dhcpAutoDns1',
                      value: _txt(state.broadband.dhcpAutoDns1),
                    ),
                    InfoRow(
                      label: 'dhcpAutoDns2',
                      value: _txt(state.broadband.dhcpAutoDns2),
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
