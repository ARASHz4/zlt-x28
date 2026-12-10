import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class WifiAdvanceScreen extends StatefulWidget {
  const WifiAdvanceScreen({super.key});

  @override
  State<WifiAdvanceScreen> createState() {
    return _WifiAdvanceScreenState();
  }
}

class _WifiAdvanceScreenState extends State<WifiAdvanceScreen> {
  static const List<String> _textFields = <String>[
    'maxNum',
    'eliminateNum',
    'connectNum',
  ];
  static const List<String> _switchFields = <String>[
    'wifiOpen',
    'wifiwmm',
    'performance',
  ];
  static const List<String> _selectFields = <String>[
    'countryCode',
    'txPower',
    'channel',
    'wifiWorkMode',
    'bandWidth',
  ];

  final Map<String, TextEditingController> _adv24Controllers =
      <String, TextEditingController>{};
  final Map<String, bool> _adv24Switches = <String, bool>{};
  final Map<String, String> _adv24Selects = <String, String>{};
  final Map<String, TextEditingController> _adv5gControllers =
      <String, TextEditingController>{};
  final Map<String, bool> _adv5gSwitches = <String, bool>{};
  final Map<String, String> _adv5gSelects = <String, String>{};
  bool _dfsOn = true;
  bool _tpcOn = false;
  bool _seeded = false;

  @override
  void dispose() {
    for (final controller in _adv24Controllers.values) {
      controller.dispose();
    }
    for (final controller in _adv5gControllers.values) {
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

  List<String> _optionsFor(
    WifiState state,
    bool is5g,
    String field,
    String current,
  ) {
    final para = state.wlanPara;
    final result = <String>[];
    if (para != null) {
      if (field == 'countryCode') {
        for (final option in para.countryCode) {
          result.add(option.value);
        }
      } else if (field == 'txPower') {
        final options = is5g ? para.txOption5g : para.txOption2g;
        for (final option in options) {
          result.add(option.value);
        }
      } else if (field == 'wifiWorkMode') {
        final options = is5g ? para.workMode5g : para.workMode2g;
        for (final option in options) {
          result.add(option.value);
        }
      } else if (field == 'bandWidth') {
        final options = is5g ? para.bandWidth5g : para.bandWidth2g;
        for (final option in options) {
          result.add(option.value);
        }
      } else if (field == 'channel') {
        final byCountry = is5g
            ? para.channelsByCountry5g
            : para.channelsByCountry2g;
        final country = is5g
            ? (_adv5gSelects['countryCode'] ?? '')
            : (_adv24Selects['countryCode'] ?? '');
        var channels = byCountry[country] ?? const <String>[];
        if (channels.isEmpty) {
          channels = is5g ? para.channel5g : para.channel2g;
        }
        result.addAll(channels);
      }
    }
    if (current.isNotEmpty && !result.contains(current)) {
      result.insert(0, current);
    }
    if (result.isEmpty && current.isNotEmpty) {
      result.add(current);
    }
    return result;
  }

  void _seedAdvance(
    Map<String, TextEditingController> controllers,
    Map<String, bool> switches,
    Map<String, String> selects,
    Map<String, dynamic> raw,
  ) {
    for (final controller in controllers.values) {
      controller.dispose();
    }
    controllers.clear();
    for (final field in _textFields) {
      controllers[field] = TextEditingController(text: _rawStr(raw[field]));
    }
    switches.clear();
    for (final key in _switchFields) {
      switches[key] = _isOn(raw[key]);
    }
    selects.clear();
    for (final field in _selectFields) {
      selects[field] = _rawStr(raw[field]);
    }
  }

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    _seedAdvance(
      _adv24Controllers,
      _adv24Switches,
      _adv24Selects,
      state.advance24.toJson(),
    );
    final raw5g = state.advance5g.toJson();
    _seedAdvance(_adv5gControllers, _adv5gSwitches, _adv5gSelects, raw5g);
    // Panel wire semantics are inverted: '0' means DFS enabled.
    _dfsOn = _rawStr(state.advance5g.dfsSwitch) != '1';
    _tpcOn = _isOn(state.tpcSwitch);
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
      keyboardType: TextInputType.number,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _selectDropdown(
    WifiState state,
    String label,
    bool is5g,
    String field,
    String value,
    bool busy,
    void Function(String) onChanged,
  ) {
    final options = _optionsFor(state, is5g, field, value);
    final selected = options.contains(value)
        ? value
        : (options.isNotEmpty ? options.first : value);
    return DropdownButtonFormField<String>(
      key: ValueKey<String>('$field:$selected'),
      initialValue: selected.isEmpty ? null : selected,
      decoration: InputDecoration(labelText: label),
      items: options.map((option) {
        return DropdownMenuItem<String>(value: option, child: Text(option));
      }).toList(),
      onChanged: busy
          ? null
          : (selectedValue) {
              if (selectedValue != null) {
                onChanged(selectedValue);
              }
            },
    );
  }

  int? _parseOptional(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return int.tryParse(trimmed);
  }

  bool _applyAdvance(
    BuildContext context,
    WifiState state,
    Map<String, dynamic> raw,
    Map<String, TextEditingController> controllers,
    Map<String, bool> switches,
    Map<String, String> selects,
    bool is5g,
  ) {
    final t = AppLocalizations.of(context)!;
    final data = <String, dynamic>{};
    for (final entry in raw.entries) {
      if (entry.key == 'success' ||
          entry.key == 'cmd' ||
          entry.key == 'message') {
        continue;
      }
      data[entry.key] = entry.value;
    }
    for (final entry in controllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    for (final entry in switches.entries) {
      data[entry.key] = entry.value ? '1' : '0';
    }
    for (final entry in selects.entries) {
      data[entry.key] = entry.value;
    }
    // Validate RSSI thresholds like the panel.
    final eliminate = _parseOptional(data['eliminateNum']?.toString() ?? '');
    final connect = _parseOptional(data['connectNum']?.toString() ?? '');
    if ((data['eliminateNum']?.toString().trim().isNotEmpty ?? false) &&
        eliminate == null) {
      context.showError(message: t.invalidNumber, isWarning: true);
      return false;
    }
    if ((data['connectNum']?.toString().trim().isNotEmpty ?? false) &&
        connect == null) {
      context.showError(message: t.invalidNumber, isWarning: true);
      return false;
    }
    if (connect != null && connect < -99) {
      context.showError(message: t.invalidNumber, isWarning: true);
      return false;
    }
    if (eliminate != null && connect != null && connect < eliminate) {
      context.showError(message: t.connectNumTooLow, isWarning: true);
      return false;
    }
    // Clamp maxNum to the router-reported limit like the panel.
    final limit = int.tryParse(
      _rawStr(
        is5g ? state.advance5g.maxNumLimit : state.advance24.maxNum24Limit,
      ),
    );
    final maxNum = int.tryParse(data['maxNum']?.toString().trim() ?? '');
    if (limit != null && maxNum != null && maxNum > limit) {
      data['maxNum'] = limit.toString();
    }
    if (is5g) {
      data['dfsSwitch'] = _dfsOn ? '0' : '1';
      context.read<WifiBloc>().add(
        Advance5gApplied(Wireless5gAdvance.fromJson(data)),
      );
    } else {
      context.read<WifiBloc>().add(
        Advance24Applied(WirelessAdvance.fromJson(data)),
      );
    }
    return true;
  }

  Widget _advanceSection(
    BuildContext context,
    WifiState state, {
    required String title,
    required bool is5g,
    required Map<String, TextEditingController> controllers,
    required Map<String, bool> switches,
    required Map<String, String> selects,
    required bool busy,
    required Map<String, dynamic> raw,
    Widget? extra,
  }) {
    final t = AppLocalizations.of(context)!;
    final switchLabels = <String, String>{
      'wifiOpen': t.enabled,
      'wifiwmm': t.wmm,
      'performance': t.performanceMode,
    };
    final textLabels = <String, String>{
      'maxNum': t.maxClients,
      'eliminateNum': t.signalThreshold,
      'connectNum': t.connectNum,
    };
    final selectLabels = <String, String>{
      'countryCode': t.countryCode,
      'txPower': t.txPower,
      'channel': t.channel,
      'wifiWorkMode': t.workMode,
      'bandWidth': t.bandWidth,
    };
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (final key in _switchFields)
            _switchTile(
              switchLabels[key] ?? key,
              switches[key] ?? false,
              busy,
              (value) {
                setState(() {
                  switches[key] = value;
                });
              },
            ),
          for (final field in _selectFields) ...<Widget>[
            _selectDropdown(
              state,
              selectLabels[field] ?? field,
              is5g,
              field,
              selects[field] ?? '',
              busy,
              (value) {
                setState(() {
                  selects[field] = value;
                });
              },
            ),
            const SizedBox(height: 12),
          ],
          for (final field in _textFields) ...<Widget>[
            _textField(
              controllers[field]!,
              textLabels[field] ?? field,
              enabled: !busy,
            ),
            const SizedBox(height: 12),
          ],
          if (extra != null) ...<Widget>[extra, const SizedBox(height: 12)],
          FilledButton.icon(
            onPressed: busy
                ? null
                : () {
                    _applyAdvance(
                      context,
                      state,
                      raw,
                      controllers,
                      switches,
                      selects,
                      is5g,
                    );
                  },
            icon: const Icon(Icons.save_outlined),
            label: Text(busy ? t.loading : t.applySettings),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<WifiBloc, WifiState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'advance_updated') {
          context.showSnackBar(message: t.advanceUpdated);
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
            context.read<WifiBloc>().add(const WifiRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              _advanceSection(
                context,
                state,
                title: '${t.wifi24g} - ${t.wirelessAdvance}',
                is5g: false,
                controllers: _adv24Controllers,
                switches: _adv24Switches,
                selects: _adv24Selects,
                busy: busy,
                raw: state.advance24.toJson(),
              ),
              _advanceSection(
                context,
                state,
                title: '${t.wifi5g} - ${t.wirelessAdvance}',
                is5g: true,
                controllers: _adv5gControllers,
                switches: _adv5gSwitches,
                selects: _adv5gSelects,
                busy: busy,
                raw: state.advance5g.toJson(),
                extra: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _switchTile(t.dfsSwitch, _dfsOn, busy, (value) {
                      setState(() {
                        _dfsOn = value;
                      });
                    }),
                    _switchTile(t.tpcSwitch, _tpcOn, busy, (value) {
                      setState(() {
                        _tpcOn = value;
                      });
                    }),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<WifiBloc>().add(TpcApplied(_tpcOn));
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(t.saveTpc),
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
