import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/network_mode_switch.dart';

const List<String> _netModeFields = <String>[
  'priorityStrategy',
  'wanRouter',
  'wanRouter1',
  'wanRouter2',
  'wanRouter3',
  'apnRouter0',
  'apnRouter1',
  'apnRouter2',
  'apnRouter3',
  'apnNum',
  'wanNum',
  'wifi2Router',
  'wifi5Router',
  'wifiMode2',
  'wifiMode5',
  'lanMark',
];

class NetworkWanModeScreen extends StatefulWidget {
  const NetworkWanModeScreen({super.key});

  @override
  State<NetworkWanModeScreen> createState() {
    return _NetworkWanModeScreenState();
  }
}

class _NetworkWanModeScreenState extends State<NetworkWanModeScreen> {
  String _netMode277 = '1';
  bool _ipPassSwitch = false;
  bool _wanLinkDetectSwitch277 = false;
  final Map<String, TextEditingController> _nmControllers =
      <String, TextEditingController>{};
  bool _seeded = false;

  @override
  void dispose() {
    for (final controller in _nmControllers.values) {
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

  void _applyNetMode(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.netModeSwitch.toJson());
    for (final entry in _nmControllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    data['networkMode'] = _netMode277;
    data['ipPassSwitch'] = _ipPassSwitch ? '1' : '0';
    data['wanLinkDetectSwitch'] = _wanLinkDetectSwitch277 ? '1' : '0';
    context.read<NetworkBloc>().add(
      NetModeSwitchApplied(NetworkModeSwitch.fromJson(data)),
    );
  }

  void _seedFromState(NetworkState state) {
    if (_seeded || state.loading) {
      return;
    }
    final mode277 = _rawStr(state.netModeSwitch.networkMode);
    _netMode277 = <String>['1', '2', '3', '4', '5', '7'].contains(mode277)
        ? mode277
        : '1';
    _ipPassSwitch = _isOn(state.netModeSwitch.ipPassSwitch);
    _wanLinkDetectSwitch277 = _isOn(state.netModeSwitch.wanLinkDetectSwitch);
    _seedGenControllers(
      _nmControllers,
      state.netModeSwitch.toJson(),
      _netModeFields,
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
        if (state.successMessage == 'netmode_updated') {
          context.showSnackBar(message: t.netModeUpdated);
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
              SectionCard(
                title: t.wanPriority,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _netMode277,
                      decoration: InputDecoration(labelText: t.wanPriority),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text(t.mobileMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '2',
                          child: Text(t.wiredMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '3',
                          child: Text(t.wlan2gMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '4',
                          child: Text(t.wlan5gMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '5',
                          child: Text(t.multiWanMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '7',
                          child: Text(t.mobileBridgeMode),
                        ),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _netMode277 = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('ipPassSwitch'),
                      value: _ipPassSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _ipPassSwitch = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('wanLinkDetectSwitch'),
                      value: _wanLinkDetectSwitch277,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _wanLinkDetectSwitch277 = value;
                              });
                            },
                    ),
                    for (final field in _netModeFields) ...[
                      _textField(_nmControllers[field]!, field, enabled: !busy),
                      const SizedBox(height: 12),
                    ],
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _applyNetMode(context, state);
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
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
