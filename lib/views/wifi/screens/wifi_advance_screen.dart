import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';

const List<String> _advanceTextFields = <String>[
  'countryCode',
  'txPower',
  'channel',
  'wifiWorkMode',
  'bandWidth',
  'maxNum',
  'eliminateNum',
  'domainEdit',
];

class WifiAdvanceScreen extends StatefulWidget {
  const WifiAdvanceScreen({super.key});

  @override
  State<WifiAdvanceScreen> createState() {
    return _WifiAdvanceScreenState();
  }
}

class _WifiAdvanceScreenState extends State<WifiAdvanceScreen> {
  final Map<String, TextEditingController> _adv24Controllers =
      <String, TextEditingController>{};
  final Map<String, bool> _adv24Switches = <String, bool>{};
  final Map<String, TextEditingController> _adv5gControllers =
      <String, TextEditingController>{};
  final Map<String, bool> _adv5gSwitches = <String, bool>{};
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

  void _seedAdvance(
    Map<String, TextEditingController> controllers,
    Map<String, bool> switches,
    Map<String, dynamic> raw,
    List<String> switchKeys,
  ) {
    _seedGenControllers(controllers, raw, _advanceTextFields);
    switches.clear();
    for (final key in switchKeys) {
      switches[key] = _isOn(raw[key]);
    }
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
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      obscureText: obscure,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _advanceSection(
    BuildContext context, {
    required String title,
    required Map<String, TextEditingController> controllers,
    required Map<String, bool> switches,
    required bool busy,
    required void Function(String, bool) onSwitch,
    required VoidCallback onApply,
    Widget? extra,
  }) {
    final t = AppLocalizations.of(context)!;
    final labels = <String, String>{
      'countryCode': t.countryCode,
      'txPower': t.txPower,
      'channel': t.channel,
      'wifiWorkMode': t.workMode,
      'bandWidth': t.bandWidth,
      'maxNum': t.maxClients,
      'eliminateNum': t.signalThreshold,
      'domainEdit': 'domainEdit',
      'wifiOpen': t.enabled,
      'wifiwmm': t.wmm,
      'performance': t.performanceMode,
      'wifiPMF': t.wifiPmf,
      'apIsolateSw': t.apIsolate,
      'dfsSwitch': t.dfsSwitch,
    };
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final entry in switches.entries)
            _switchTile(labels[entry.key] ?? entry.key, entry.value, busy, (
              value,
            ) {
              onSwitch(entry.key, value);
            }),
          for (final field in _advanceTextFields) ...[
            _textField(
              controllers[field]!,
              labels[field] ?? field,
              enabled: !busy,
            ),
            const SizedBox(height: 12),
          ],
          if (extra != null) ...[extra, const SizedBox(height: 12)],
          FilledButton.icon(
            onPressed: busy ? null : onApply,
            icon: const Icon(Icons.save_outlined),
            label: Text(busy ? t.loading : t.applySettings),
          ),
        ],
      ),
    );
  }

  void _applyAdvance(
    BuildContext context,
    Map<String, dynamic> raw,
    Map<String, TextEditingController> controllers,
    Map<String, bool> switches,
    bool is5g,
  ) {
    final data = _withoutMeta(raw);
    for (final entry in controllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    for (final entry in switches.entries) {
      data[entry.key] = entry.value ? '1' : '0';
    }
    if (is5g) {
      context.read<WifiBloc>().add(
        Advance5gApplied(Wireless5gAdvance.fromJson(data)),
      );
      context.read<WifiBloc>().add(TpcApplied(_tpcOn));
    } else {
      context.read<WifiBloc>().add(
        Advance24Applied(WirelessAdvance.fromJson(data)),
      );
    }
  }

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    _seedAdvance(
      _adv24Controllers,
      _adv24Switches,
      state.advance24.toJson(),
      <String>['wifiOpen', 'wifiwmm', 'performance', 'wifiPMF', 'apIsolateSw'],
    );
    _seedAdvance(
      _adv5gControllers,
      _adv5gSwitches,
      state.advance5g.toJson(),
      <String>[
        'wifiOpen',
        'wifiwmm',
        'performance',
        'wifiPMF',
        'apIsolateSw',
        'dfsSwitch',
      ],
    );
    _tpcOn = _isOn(state.tpcSwitch);
    _seeded = true;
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
        final busy = state.actionLoading;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<WifiBloc>().add(const WifiRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              _advanceSection(
                context,
                title: '${t.wifi24g} - ${t.wirelessAdvance}',
                controllers: _adv24Controllers,
                switches: _adv24Switches,
                busy: busy,
                onSwitch: (key, value) {
                  setState(() {
                    _adv24Switches[key] = value;
                  });
                },
                onApply: () {
                  _applyAdvance(
                    context,
                    state.advance24.toJson(),
                    _adv24Controllers,
                    _adv24Switches,
                    false,
                  );
                },
              ),
              _advanceSection(
                context,
                title: '${t.wifi5g} - ${t.wirelessAdvance}',
                controllers: _adv5gControllers,
                switches: _adv5gSwitches,
                busy: busy,
                onSwitch: (key, value) {
                  setState(() {
                    _adv5gSwitches[key] = value;
                  });
                },
                onApply: () {
                  _applyAdvance(
                    context,
                    state.advance5g.toJson(),
                    _adv5gControllers,
                    _adv5gSwitches,
                    true,
                  );
                },
                extra: _switchTile(t.tpcSwitch, _tpcOn, busy, (value) {
                  setState(() {
                    _tpcOn = value;
                  });
                }),
              ),
            ],
          ),
        );
      },
    );
  }
}
