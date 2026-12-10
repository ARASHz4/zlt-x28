import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/network_mode_switch.dart';
import 'package:zlt_x28/models/wlan_wan_mode.dart';

class NetworkWanModeScreen extends StatefulWidget {
  const NetworkWanModeScreen({super.key});

  @override
  State<NetworkWanModeScreen> createState() {
    return _NetworkWanModeScreenState();
  }
}

class _NetworkWanModeScreenState extends State<NetworkWanModeScreen> {
  String _netMode277 = '1';
  String _priorityStrategy = '0';
  final TextEditingController _wifiMode2Controller = TextEditingController();
  final TextEditingController _wifiMode5Controller = TextEditingController();
  final Map<String, String> _bindings = <String, String>{};
  final TextEditingController _wlanSsidController = TextEditingController();
  final TextEditingController _wlanPasswordController = TextEditingController();
  String _wlanEncryption = '0';
  bool _seeded = false;

  static const List<String> _wanBindingFields = <String>[
    'wanRouter',
    'wanRouter1',
    'wanRouter2',
    'wanRouter3',
  ];
  static const List<String> _apnBindingFields = <String>[
    'apnRouter0',
    'apnRouter1',
    'apnRouter2',
    'apnRouter3',
  ];

  @override
  void dispose() {
    _wifiMode2Controller.dispose();
    _wifiMode5Controller.dispose();
    _wlanSsidController.dispose();
    _wlanPasswordController.dispose();
    super.dispose();
  }

  String _txt(dynamic value) {
    if (value == null) {
      return '-';
    }
    final text = value.toString().trim();
    if (text.isEmpty || text == 'NULL') {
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

  bool _bitOn(String? hex, int index) {
    final value = int.tryParse(_rawStr(hex), radix: 16) ?? 0;
    return ((value >> index) & 1) == 1;
  }

  String _withBit(String? hex, int index, bool on) {
    var value = int.tryParse(_rawStr(hex), radix: 16) ?? 0;
    if (on) {
      value |= (1 << index);
    } else {
      value &= ~(1 << index);
    }
    return value.toRadixString(16);
  }

  int _countOf(String? value, int fallback) {
    final parsed = int.tryParse(_rawStr(value));
    if (parsed == null || parsed <= 0) {
      return fallback;
    }
    return parsed > 4 ? 4 : parsed;
  }

  bool get _strategyEditable {
    return _netMode277 == '5' || _netMode277 == '7';
  }

  String get _effectiveStrategy {
    if (_strategyEditable) {
      return _priorityStrategy;
    }
    return _netMode277 == '2' ? '1' : '0';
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

  Widget _bindingGroup(
    AppLocalizations t, {
    required String title,
    required List<String> fields,
    required int count,
    required bool busy,
  }) {
    if (count <= 0) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 6),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        for (final field in fields)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              Text('$field:', style: Theme.of(context).textTheme.bodySmall),
              for (var i = 0; i < count; i++)
                FilterChip(
                  label: Text('${i + 1}'),
                  selected: _bitOn(_bindings[field], i),
                  onSelected: busy
                      ? null
                      : (value) {
                          setState(() {
                            _bindings[field] = _withBit(
                              _bindings[field],
                              i,
                              value,
                            );
                          });
                        },
                ),
            ],
          ),
      ],
    );
  }

  Widget _singleBinding(
    AppLocalizations t, {
    required String field,
    required bool busy,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(field),
      value: _bitOn(_bindings[field], 0),
      onChanged: busy
          ? null
          : (value) {
              setState(() {
                _bindings[field] = _withBit(_bindings[field], 0, value);
              });
            },
    );
  }

  void _applyNetMode(BuildContext context, NetworkState state) {
    final data = <String, dynamic>{};
    for (final entry in state.netModeSwitch.toJson().entries) {
      if (entry.key == 'success' ||
          entry.key == 'cmd' ||
          entry.key == 'message' ||
          entry.key == 'ipPassSwitch' ||
          entry.key == 'wanLinkDetectSwitch') {
        continue;
      }
      data[entry.key] = entry.value;
    }
    data['networkMode'] = _netMode277;
    data['priorityStrategy'] = _effectiveStrategy;
    data['wifiMode2'] = _wifiMode2Controller.text.trim();
    data['wifiMode5'] = _wifiMode5Controller.text.trim();
    for (final entry in _bindings.entries) {
      data[entry.key] = entry.value;
    }
    context.read<NetworkBloc>().add(
      NetModeSwitchApplied(NetworkModeSwitch.fromJson(data)),
    );
  }

  void _applyWlanWan(BuildContext context) {
    context.read<NetworkBloc>().add(
      WlanWanModeApplied(
        WlanWanMode(
          ssid: _wlanSsidController.text.trim(),
          encryption: _wlanEncryption,
          password: _wlanPasswordController.text.trim(),
        ),
      ),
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
    final strategy = _rawStr(state.netModeSwitch.priorityStrategy);
    _priorityStrategy = (strategy == '0' || strategy == '1') ? strategy : '0';
    _wifiMode2Controller.text = _rawStr(state.netModeSwitch.wifiMode2);
    _wifiMode5Controller.text = _rawStr(state.netModeSwitch.wifiMode5);
    final model = state.netModeSwitch;
    _bindings['wanRouter'] = _rawStr(model.wanRouter);
    _bindings['wanRouter1'] = _rawStr(model.wanRouter1);
    _bindings['wanRouter2'] = _rawStr(model.wanRouter2);
    _bindings['wanRouter3'] = _rawStr(model.wanRouter3);
    _bindings['apnRouter0'] = _rawStr(model.apnRouter0);
    _bindings['apnRouter1'] = _rawStr(model.apnRouter1);
    _bindings['apnRouter2'] = _rawStr(model.apnRouter2);
    _bindings['apnRouter3'] = _rawStr(model.apnRouter3);
    _bindings['wifi2Router'] = _rawStr(model.wifi2Router);
    _bindings['wifi5Router'] = _rawStr(model.wifi5Router);
    _wlanSsidController.text = _rawStr(state.wlanWanMode.ssid);
    _wlanPasswordController.text = _rawStr(state.wlanWanMode.password);
    _wlanEncryption = _rawStr(state.wlanWanMode.encryption);
    if (_wlanEncryption.isEmpty) {
      _wlanEncryption = '0';
    }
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
        if (state.successMessage == 'wlan_wan_updated') {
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
        _seedFromState(state);
        final busy = state.actionLoading;
        final wanCount = _countOf(state.netModeSwitch.wanNum, 1);
        final apnCount = _countOf(state.netModeSwitch.apnNum, 0);
        final showWlanCard = _netMode277 == '3' || _netMode277 == '4';
        final encryptionOptions = <String>['0', '1', '2'];
        if (!encryptionOptions.contains(_wlanEncryption)) {
          encryptionOptions.insert(0, _wlanEncryption);
        }

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<NetworkBloc>().add(const NetworkRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              SectionCard(
                title: t.wanPriority,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    DropdownButtonFormField<String>(
                      key: ValueKey<String>(_netMode277),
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
                    const SizedBox(height: 12),
                    if (_strategyEditable)
                      DropdownButtonFormField<String>(
                        key: ValueKey<String>(_priorityStrategy),
                        initialValue: _priorityStrategy,
                        decoration: InputDecoration(
                          labelText: t.priorityStrategy,
                        ),
                        items: <DropdownMenuItem<String>>[
                          DropdownMenuItem<String>(
                            value: '0',
                            child: Text(t.priorityMobile),
                          ),
                          DropdownMenuItem<String>(
                            value: '1',
                            child: Text(t.priorityWAN),
                          ),
                        ],
                        onChanged: busy
                            ? null
                            : (value) {
                                if (value == null) {
                                  return;
                                }
                                setState(() {
                                  _priorityStrategy = value;
                                });
                              },
                      )
                    else
                      InfoRow(
                        label: t.priorityStrategy,
                        value: _effectiveStrategy == '1'
                            ? t.priorityWAN
                            : t.priorityMobile,
                      ),
                    const SizedBox(height: 12),
                    InfoRow(
                      label: 'lanMark',
                      value: _txt(state.netModeSwitch.lanMark),
                    ),
                    InfoRow(
                      label: 'apnNum',
                      value: _txt(state.netModeSwitch.apnNum),
                    ),
                    InfoRow(
                      label: 'wanNum',
                      value: _txt(state.netModeSwitch.wanNum),
                    ),
                    _bindingGroup(
                      t,
                      title: '${t.routerBinding} (WAN)',
                      fields: _wanBindingFields,
                      count: wanCount,
                      busy: busy,
                    ),
                    _bindingGroup(
                      t,
                      title: '${t.routerBinding} (APN)',
                      fields: _apnBindingFields,
                      count: apnCount,
                      busy: busy,
                    ),
                    _singleBinding(t, field: 'wifi2Router', busy: busy),
                    _singleBinding(t, field: 'wifi5Router', busy: busy),
                    _textField(
                      _wifiMode2Controller,
                      'wifiMode2',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _wifiMode5Controller,
                      'wifiMode5',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 16),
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
              if (showWlanCard)
                SectionCard(
                  title: t.wlanWanMode,
                  subtitle: t.currentSettings,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _textField(_wlanSsidController, t.ssid, enabled: !busy),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        key: ValueKey<String>(_wlanEncryption),
                        initialValue: _wlanEncryption,
                        decoration: InputDecoration(labelText: t.encryption),
                        items: encryptionOptions.map((option) {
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
                                  _wlanEncryption = value;
                                });
                              },
                      ),
                      const SizedBox(height: 12),
                      _textField(
                        _wlanPasswordController,
                        t.wifiPassword,
                        enabled: !busy,
                        obscure: true,
                      ),
                      const SizedBox(height: 16),
                      FilledButton.icon(
                        onPressed: busy
                            ? null
                            : () {
                                _applyWlanWan(context);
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
