import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/wan_link_detect.dart';

const List<String> _wanLinkFields = <String>[
  'LinkDetectAction',
  'checkWanLinkDetectMode',
  'wanLinkDetectSwitch',
  'wanLinkDetectCheckTime',
  'wanLinkDetectIP1',
  'wanLinkDetectIP2',
  'wanLinkDetectIP3',
  'dnsv4_server_sw',
  'dnsv4_server1',
  'dnsv4_server2',
  'dnsv4_server3',
  'dnsv6_server_sw',
  'dnsv6_server1',
  'dnsv6_server2',
  'dnsv6_server3',
  'dial_wait_time',
  'reboot_wait_time',
];

const Map<String, List<String>> _wlSelectOptions = <String, List<String>>{
  'LinkDetectAction': <String>['0', '1', '2'],
  'checkWanLinkDetectMode': <String>['0', '1', '2'],
};

class NetworkWanLinkScreen extends StatefulWidget {
  const NetworkWanLinkScreen({super.key});

  @override
  State<NetworkWanLinkScreen> createState() {
    return _NetworkWanLinkScreenState();
  }
}

class _NetworkWanLinkScreenState extends State<NetworkWanLinkScreen> {
  final Map<String, TextEditingController> _wlControllers =
      <String, TextEditingController>{};
  bool _wlSwitch = false;
  bool _wlDns4Sw = false;
  bool _wlDns6Sw = false;
  final Map<String, String> _wlSelects = <String, String>{};
  bool _seeded = false;

  @override
  void dispose() {
    for (final controller in _wlControllers.values) {
      controller.dispose();
    }
    super.dispose();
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

  List<String> _wlOptionsFor(String field) {
    final options = List<String>.from(
      _wlSelectOptions[field] ?? const <String>[],
    );
    final current = _wlSelects[field] ?? '';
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
            if (field == 'reboot_wait_time' &&
                _wlSelects['LinkDetectAction'] != '2')
              const SizedBox.shrink()
            else if (_wlSelectOptions.containsKey(field))
              DropdownButtonFormField<String>(
                key: ValueKey<String>('$field:${_wlSelects[field] ?? ''}'),
                initialValue: _wlSelects[field] ?? '',
                decoration: InputDecoration(labelText: field),
                items: _wlOptionsFor(field).map((option) {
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
                          _wlSelects[field] = value;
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

  void _applyWanLink(BuildContext context, NetworkState state) {
    final t = AppLocalizations.of(context)!;
    final intervalText =
        _wlControllers['wanLinkDetectCheckTime']?.text.trim() ?? '';
    if (intervalText.isNotEmpty) {
      final interval = int.tryParse(intervalText);
      if (interval == null || interval < 1 || interval > 1800) {
        context.showError(
          message: t.linkDetectIntervalInvalid,
          isWarning: true,
        );
        return;
      }
    }
    final data = _withoutMeta(state.wanLinkDetect.toJson());
    for (final entry in _wlControllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    data['wanLinkDetectSwitch'] = _wlSwitch ? '1' : '0';
    data['dnsv4_server_sw'] = _wlDns4Sw ? '1' : '0';
    data['dnsv6_server_sw'] = _wlDns6Sw ? '1' : '0';
    for (final entry in _wlSelects.entries) {
      data[entry.key] = entry.value;
    }
    if (_wlSelects['LinkDetectAction'] != '2') {
      data.remove('reboot_wait_time');
    }
    context.read<NetworkBloc>().add(
      WanLinkDetectApplied(WanLinkDetect.fromJson(data)),
    );
  }

  void _seedFromState(NetworkState state) {
    if (_seeded || state.loading) {
      return;
    }
    _seedGenControllers(
      _wlControllers,
      state.wanLinkDetect.toJson(),
      _wanLinkFields,
    );
    _wlSelects['LinkDetectAction'] = _rawStr(
      state.wanLinkDetect.toJson()['LinkDetectAction'],
    );
    _wlSelects['checkWanLinkDetectMode'] = _rawStr(
      state.wanLinkDetect.toJson()['checkWanLinkDetectMode'],
    );
    _wlSwitch = _isOn(state.wanLinkDetect.wanLinkDetectSwitch);
    _wlDns4Sw = _isOn(state.wanLinkDetect.dnsv4ServerSw);
    _wlDns6Sw = _isOn(state.wanLinkDetect.dnsv6ServerSw);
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
        if (state.successMessage == 'wanlink_updated') {
          context.showSnackBar(message: t.wanLinkUpdated);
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
                title: t.wanLinkDetect,
                controllers: _wlControllers,
                fields: _wanLinkFields,
                switches: <String, bool>{
                  'wanLinkDetectSwitch': _wlSwitch,
                  'dnsv4_server_sw': _wlDns4Sw,
                  'dnsv6_server_sw': _wlDns6Sw,
                },
                onSwitch: (key, value) {
                  setState(() {
                    if (key == 'wanLinkDetectSwitch') {
                      _wlSwitch = value;
                    } else if (key == 'dnsv4_server_sw') {
                      _wlDns4Sw = value;
                    } else {
                      _wlDns6Sw = value;
                    }
                  });
                },
                onApply: () {
                  _applyWanLink(context, state);
                },
                busy: busy,
                header: Column(
                  children: [
                    InfoRow(
                      label: 'selectType',
                      value:
                          _rawStr(state.wanLinkDetect.toJson()['selectType'])
                              .isEmpty
                          ? '-'
                          : _rawStr(state.wanLinkDetect.toJson()['selectType']),
                    ),
                    InfoRow(
                      label: 'wan_mode',
                      value:
                          _rawStr(state.wanLinkDetect.toJson()['wan_mode'])
                              .isEmpty
                          ? '-'
                          : _rawStr(state.wanLinkDetect.toJson()['wan_mode']),
                    ),
                    InfoRow(
                      label: 'IpVersion',
                      value:
                          _rawStr(state.wanLinkDetect.toJson()['IpVersion'])
                              .isEmpty
                          ? '-'
                          : _rawStr(state.wanLinkDetect.toJson()['IpVersion']),
                    ),
                    InfoRow(
                      label: 'LinkMode',
                      value:
                          _rawStr(state.wanLinkDetect.toJson()['LinkMode'])
                              .isEmpty
                          ? '-'
                          : _rawStr(state.wanLinkDetect.toJson()['LinkMode']),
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
