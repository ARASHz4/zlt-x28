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
  'selectType',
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
  'wan_mode',
  'IpVersion',
  'LinkMode',
];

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
            if (switches.containsKey(field))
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
    final data = _withoutMeta(state.wanLinkDetect.toJson());
    for (final entry in _wlControllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    data['wanLinkDetectSwitch'] = _wlSwitch ? '1' : '0';
    data['dnsv4_server_sw'] = _wlDns4Sw ? '1' : '0';
    data['dnsv6_server_sw'] = _wlDns6Sw ? '1' : '0';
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
              ),
            ],
          ),
        );
      },
    );
  }
}
