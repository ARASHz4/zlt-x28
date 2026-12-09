import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/wifi_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class WifiPage extends StatelessWidget {
  const WifiPage({super.key, required this.client});

  final BaseHttpClient client;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<WifiBloc>(
      create: (context) {
        return WifiBloc(wifiApi: WifiApi(client))..add(const WifiStarted());
      },
      child: const _WifiView(),
    );
  }
}

class _WifiView extends StatefulWidget {
  const _WifiView();

  @override
  State<_WifiView> createState() {
    return _WifiViewState();
  }
}

class _WifiViewState extends State<_WifiView> {
  final TextEditingController _ssid24Controller = TextEditingController();
  final TextEditingController _ssid5Controller = TextEditingController();
  final TextEditingController _key24Controller = TextEditingController();
  final TextEditingController _channel24Controller = TextEditingController();
  bool _masterEnabled = false;
  bool _sameSsid = false;
  bool _wmmEnabled = false;
  String _authType = '';
  String _cipherSuite = '1';
  bool _seeded = false;

  final TextEditingController _ssid5gController = TextEditingController();
  final TextEditingController _key5gController = TextEditingController();
  final TextEditingController _channel5gController = TextEditingController();
  bool _wifi5gOpen = false;
  bool _broadcast5g = false;
  String _auth5g = '';

  final List<TextEditingController> _slotSsid24 =
      List<TextEditingController>.generate(3, (index) {
        return TextEditingController();
      });
  final List<TextEditingController> _slotKey24 =
      List<TextEditingController>.generate(3, (index) {
        return TextEditingController();
      });
  final List<bool> _slotOpen24 = List<bool>.filled(3, false);
  final List<bool> _slotBroadcast24 = List<bool>.filled(3, false);
  final List<String> _slotAuth24 = List<String>.filled(3, '2');

  final List<TextEditingController> _slotSsid5g =
      List<TextEditingController>.generate(3, (index) {
        return TextEditingController();
      });
  final List<TextEditingController> _slotKey5g =
      List<TextEditingController>.generate(3, (index) {
        return TextEditingController();
      });
  final List<bool> _slotOpen5g = List<bool>.filled(3, false);
  final List<bool> _slotBroadcast5g = List<bool>.filled(3, false);
  final List<String> _slotAuth5g = List<String>.filled(3, '2');

  final Map<String, TextEditingController> _adv24Controllers =
      <String, TextEditingController>{};
  final Map<String, bool> _adv24Switches = <String, bool>{};
  final Map<String, TextEditingController> _adv5gControllers =
      <String, TextEditingController>{};
  final Map<String, bool> _adv5gSwitches = <String, bool>{};
  bool _tpcOn = false;

  bool _wpsEnabled = false;
  final TextEditingController _wpsPinController = TextEditingController();

  String _macMode24 = 'close';
  List<Map<String, dynamic>> _macList24 = <Map<String, dynamic>>[];
  String _macMode5g = 'close';
  List<Map<String, dynamic>> _macList5g = <Map<String, dynamic>>[];

  static const List<String> _advanceTextFields = <String>[
    'countryCode',
    'txPower',
    'channel',
    'wifiWorkMode',
    'bandWidth',
    'maxNum',
    'eliminateNum',
    'domainEdit',
  ];

  @override
  void dispose() {
    _ssid24Controller.dispose();
    _ssid5Controller.dispose();
    _key24Controller.dispose();
    _channel24Controller.dispose();
    _ssid5gController.dispose();
    _key5gController.dispose();
    _channel5gController.dispose();
    for (final controller in _slotSsid24) {
      controller.dispose();
    }
    for (final controller in _slotKey24) {
      controller.dispose();
    }
    for (final controller in _slotSsid5g) {
      controller.dispose();
    }
    for (final controller in _slotKey5g) {
      controller.dispose();
    }
    for (final controller in _adv24Controllers.values) {
      controller.dispose();
    }
    for (final controller in _adv5gControllers.values) {
      controller.dispose();
    }
    _wpsPinController.dispose();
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

  String _onOff(AppLocalizations t, dynamic value) {
    if (_isOn(value)) {
      return t.on;
    }
    return t.off;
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

  String _b64Decode(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return '';
    }
    var padded = trimmed;
    final remainder = padded.length % 4;
    if (remainder != 0) {
      padded = padded.padRight(padded.length + (4 - remainder), '=');
    }
    try {
      return utf8.decode(base64Decode(padded));
    } catch (_) {
      return value;
    }
  }

  String _b64Encode(String value) {
    return base64Encode(utf8.encode(value));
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

  bool _validWpsPin(String pin) {
    if (!RegExp(r'^\d{8}$').hasMatch(pin)) {
      return false;
    }
    final digits = pin.split('').map((c) {
      return int.parse(c);
    }).toList();
    var sum = 0;
    sum += (digits[0] % 10) * 3;
    sum += (digits[1] % 10) * 1;
    sum += (digits[2] % 10) * 3;
    sum += (digits[3] % 10) * 1;
    sum += (digits[4] % 10) * 3;
    sum += (digits[5] % 10) * 1;
    sum += (digits[6] % 10) * 3;
    sum += (digits[7] % 10) * 1;
    return sum % 10 == 0;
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

  List<Map<String, dynamic>> _macEntriesOf(Map<String, dynamic> datas) {
    final result = <Map<String, dynamic>>[];
    final list = datas['maclist'];
    if (list is List) {
      for (final item in list) {
        if (item is Map) {
          result.add(Map<String, dynamic>.from(item));
        }
      }
    }
    return result;
  }

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    final wireless = state.wireless;
    var ssid24 = _b64Decode(_rawStr(wireless['ssid']));
    if (ssid24.isEmpty) {
      ssid24 = _rawStr(state.wifi24['wifi_ssid']);
    }
    var ssid5 = _b64Decode(_rawStr(wireless['ssid5G']));
    if (ssid5.isEmpty) {
      ssid5 = _rawStr(state.wifi5['wifi_ssid']);
    }
    _ssid24Controller.text = ssid24;
    _ssid5Controller.text = ssid5;
    _key24Controller.text = _rawStr(wireless['key']);
    _channel24Controller.text = _rawStr(wireless['wifi24Channel']);
    _masterEnabled = _isOn(wireless['wifiMasterSwitch']);
    _sameSsid = _isOn(wireless['wifiSames']);
    _wmmEnabled = _isOn(wireless['wifiwmm']);
    _authType = _rawStr(wireless['authenticationType']);
    final cipher = _rawStr(wireless['cipherSuite']);
    _cipherSuite = cipher.isEmpty ? '1' : cipher;

    final main5g = state.wifi5gMain;
    _ssid5gController.text = _b64Decode(_rawStr(main5g['ssid']));
    _key5gController.text = _rawStr(main5g['key']);
    _channel5gController.text = _rawStr(main5g['wifi5Channel']);
    _wifi5gOpen = _isOn(main5g['wifiOpen']);
    _broadcast5g = _isOn(main5g['broadcast']);
    _auth5g = _rawStr(main5g['authenticationType']);

    for (var i = 0; i < 3; i++) {
      if (i < state.wifi24Slots.length) {
        final slot = state.wifi24Slots[i];
        _slotSsid24[i].text = _b64Decode(_rawStr(slot['ssid']));
        _slotKey24[i].text = _rawStr(slot['key']);
        _slotOpen24[i] = _isOn(slot['wifiOpen']);
        _slotBroadcast24[i] = _isOn(slot['broadcast']);
        _slotAuth24[i] = _rawStr(slot['authenticationType']);
      }
      if (i < state.wifi5gSlots.length) {
        final slot = state.wifi5gSlots[i];
        _slotSsid5g[i].text = _b64Decode(_rawStr(slot['ssid']));
        _slotKey5g[i].text = _rawStr(slot['key']);
        _slotOpen5g[i] = _isOn(slot['wifiOpen']);
        _slotBroadcast5g[i] = _isOn(slot['broadcast']);
        _slotAuth5g[i] = _rawStr(slot['authenticationType']);
      }
    }

    _seedAdvance(_adv24Controllers, _adv24Switches, state.advance24, <String>[
      'wifiOpen',
      'wifiwmm',
      'performance',
      'wifiPMF',
      'apIsolateSw',
    ]);
    _seedAdvance(_adv5gControllers, _adv5gSwitches, state.advance5g, <String>[
      'wifiOpen',
      'wifiwmm',
      'performance',
      'wifiPMF',
      'apIsolateSw',
      'dfsSwitch',
    ]);
    _tpcOn = _isOn(state.tpcSwitch);
    _wpsEnabled = _isOn(state.wps['wlan2g_wps_switch']);

    _macMode24 = _rawStr(state.macFilter24['macfilter']).isEmpty
        ? 'close'
        : _rawStr(state.macFilter24['macfilter']);
    _macList24 = _macEntriesOf(state.macFilter24);
    _macMode5g = _rawStr(state.macFilter5g['macfilter']).isEmpty
        ? 'close'
        : _rawStr(state.macFilter5g['macfilter']);
    _macList5g = _macEntriesOf(state.macFilter5g);

    _seeded = true;
  }

  Widget _wifiStatusCard(
    BuildContext context,
    String title,
    Map<String, dynamic> data,
  ) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      trailing: IconButton(
        icon: const Icon(Icons.code),
        onPressed: () {
          UiHelpers.showJsonDialog(context, title: title, data: data);
        },
      ),
      child: Column(
        children: [
          InfoRow(label: t.ssid, value: _txt(data['wifi_ssid'])),
          InfoRow(label: t.enabled, value: _txt(data['wifi_enable'])),
          InfoRow(label: t.channel, value: _txt(data['wifi_channel'])),
          InfoRow(label: t.mode, value: _txt(data['wifi_mode'])),
          InfoRow(label: 'Security', value: _txt(data['wifi_wpa'])),
        ],
      ),
    );
  }

  String _authLabel(AppLocalizations t, String code) {
    if (code == '0') {
      return t.authOpen;
    }
    if (code == '1') {
      return t.authShared;
    }
    if (code == '2') {
      return t.authWpaPsk;
    }
    if (code == '3') {
      return t.authWpa2Psk;
    }
    if (code == '4') {
      return t.authWpa3Sae;
    }
    if (code == '5') {
      return t.authWpa23Mixed;
    }
    return code;
  }

  Widget _authDropdown(
    String value,
    ValueChanged<String> onChanged,
    bool enabled,
  ) {
    final t = AppLocalizations.of(context)!;
    final options = <String>['0', '1', '2', '3', '4', '5'];
    if (value.isNotEmpty && !options.contains(value)) {
      options.insert(0, value);
    }
    final selected = options.contains(value) ? value : options.first;
    return DropdownButtonFormField<String>(
      initialValue: selected,
      decoration: InputDecoration(
        labelText: t.authenticationType,
        border: const OutlineInputBorder(),
      ),
      items: options.map((code) {
        return DropdownMenuItem<String>(
          value: code,
          child: Text(_authLabel(t, code)),
        );
      }).toList(),
      onChanged: enabled
          ? (selectedValue) {
              if (selectedValue == null) {
                return;
              }
              onChanged(selectedValue);
            }
          : null,
    );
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
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _slotTile(
    BuildContext context, {
    required String title,
    required TextEditingController ssidController,
    required TextEditingController keyController,
    required bool open,
    required bool broadcast,
    required String auth,
    required bool busy,
    required void Function(bool) onOpenChanged,
    required void Function(bool) onBroadcastChanged,
    required void Function(String) onAuthChanged,
    required VoidCallback onApply,
  }) {
    final t = AppLocalizations.of(context)!;
    return ExpansionTile(
      title: Text(title),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _switchTile(t.enabled, open, busy, onOpenChanged),
              _switchTile(
                t.broadcastLabel,
                broadcast,
                busy,
                onBroadcastChanged,
              ),
              _textField(ssidController, t.ssid, enabled: !busy),
              const SizedBox(height: 12),
              _textField(
                keyController,
                t.wifiPassword,
                enabled: !busy,
                obscure: true,
              ),
              const SizedBox(height: 12),
              _authDropdown(auth, onAuthChanged, !busy),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: busy ? null : onApply,
                icon: const Icon(Icons.save_outlined),
                label: Text(busy ? t.loading : t.applySettings),
              ),
            ],
          ),
        ),
      ],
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

  Future<void> _showMacDialog(
    BuildContext context, {
    Map<String, dynamic>? initial,
  }) async {
    final t = AppLocalizations.of(context)!;
    final macController = TextEditingController(text: _rawStr(initial?['mac']));
    final remarksController = TextEditingController(
      text: _rawStr(initial?['remarks']),
    );
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.macFilter),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _textField(macController, t.macAddress),
              const SizedBox(height: 12),
              _textField(remarksController, t.remarks),
            ],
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
                dialogContext.navigatorPop(<String, String>{
                  'mac': macController.text.trim(),
                  'remarks': remarksController.text.trim(),
                });
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    macController.dispose();
    remarksController.dispose();
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final mac = _normalizeMac(result['mac'] ?? '');
    if (mac.isEmpty) {
      context.showError(message: t.invalidMac);
      return;
    }
    final entry = <String, dynamic>{
      'mac': mac,
      'remarks': result['remarks'] ?? '',
    };
    setState(() {
      if (initial == null) {
        _macTargetList.add(entry);
      } else {
        final index = _macTargetList.indexOf(initial);
        if (index >= 0) {
          _macTargetList[index] = entry;
        }
      }
    });
  }

  List<Map<String, dynamic>> _macTargetList = <Map<String, dynamic>>[];

  Widget _macFilterSection(
    BuildContext context, {
    required String title,
    required String mode,
    required List<Map<String, dynamic>> entries,
    required bool is24,
    required bool busy,
  }) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      trailing: TextButton.icon(
        onPressed: busy
            ? null
            : () {
                _macTargetList = entries;
                _showMacDialog(context);
              },
        icon: const Icon(Icons.add),
        label: Text(t.add),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String>(
            initialValue: mode,
            decoration: InputDecoration(
              labelText: t.macFilter,
              border: const OutlineInputBorder(),
            ),
            items: <DropdownMenuItem<String>>[
              DropdownMenuItem<String>(
                value: 'close',
                child: Text(t.macFilterClose),
              ),
              DropdownMenuItem<String>(
                value: 'allow',
                child: Text(t.macFilterAllow),
              ),
              DropdownMenuItem<String>(
                value: 'deny',
                child: Text(t.macFilterDeny),
              ),
            ],
            onChanged: busy
                ? null
                : (value) {
                    if (value == null) {
                      return;
                    }
                    setState(() {
                      if (is24) {
                        _macMode24 = value;
                      } else {
                        _macMode5g = value;
                      }
                    });
                  },
          ),
          const SizedBox(height: 8),
          if (entries.isEmpty)
            Text(t.noData)
          else
            for (var i = 0; i < entries.length; i++)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.badge_outlined),
                title: Text(_txt(entries[i]['mac'])),
                subtitle: Text(_rawStr(entries[i]['remarks'])),
                trailing: Wrap(
                  spacing: 4,
                  children: [
                    IconButton(
                      tooltip: t.edit,
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: busy
                          ? null
                          : () {
                              _macTargetList = entries;
                              _showMacDialog(context, initial: entries[i]);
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
          FilledButton.icon(
            onPressed: busy
                ? null
                : () {
                    context.read<WifiBloc>().add(
                      MacFilterApplied(
                        subcmd: is24 ? '1' : '0',
                        datas: <String, dynamic>{
                          'macfilter': is24 ? _macMode24 : _macMode5g,
                          'maclist': entries,
                        },
                      ),
                    );
                  },
            icon: const Icon(Icons.save_outlined),
            label: Text(busy ? t.loading : t.applySettings),
          ),
        ],
      ),
    );
  }

  void _applySlot24(BuildContext context, WifiState state, int index) {
    Map<String, dynamic> raw = const <String, dynamic>{};
    if (index < state.wifi24Slots.length) {
      raw = state.wifi24Slots[index];
    }
    final data = _withoutMeta(raw);
    data['subcmd'] = index + 1;
    data['wifiOpen'] = _slotOpen24[index] ? '1' : '0';
    data['broadcast'] = _slotBroadcast24[index] ? '1' : '0';
    data['ssid'] = _b64Encode(_slotSsid24[index].text.trim());
    data['key'] = _slotKey24[index].text.trim();
    data['authenticationType'] = _slotAuth24[index];
    context.read<WifiBloc>().add(
      Wireless24SlotApplied(subcmd: index + 1, data: data),
    );
  }

  void _applySlot5g(BuildContext context, WifiState state, int index) {
    Map<String, dynamic> raw = const <String, dynamic>{};
    if (index < state.wifi5gSlots.length) {
      raw = state.wifi5gSlots[index];
    }
    final data = _withoutMeta(raw);
    data['subcmd'] = index + 1;
    data['wifiOpen'] = _slotOpen5g[index] ? '1' : '0';
    data['broadcast'] = _slotBroadcast5g[index] ? '1' : '0';
    data['ssid'] = _b64Encode(_slotSsid5g[index].text.trim());
    data['key'] = _slotKey5g[index].text.trim();
    data['authenticationType'] = _slotAuth5g[index];
    context.read<WifiBloc>().add(
      Wireless5gSlotApplied(subcmd: index + 1, data: data),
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
      context.read<WifiBloc>().add(Advance5gApplied(data));
      context.read<WifiBloc>().add(TpcApplied(_tpcOn));
    } else {
      context.read<WifiBloc>().add(Advance24Applied(data));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<WifiBloc, WifiState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'wifi_updated') {
          context.showSnackBar(message: t.wifiApplied);
          _seeded = false;
        } else if (state.successMessage == 'wifi5g_updated') {
          context.showSnackBar(message: t.wifi5gUpdated);
          _seeded = false;
        } else if (state.successMessage == 'slot_updated') {
          context.showSnackBar(message: t.slotUpdated);
          _seeded = false;
        } else if (state.successMessage == 'advance_updated') {
          context.showSnackBar(message: t.advanceUpdated);
          _seeded = false;
        } else if (state.successMessage == 'wps_updated') {
          context.showSnackBar(message: t.wpsUpdated);
          _seeded = false;
        } else if (state.successMessage == 'wps_pin_sent') {
          context.showSnackBar(message: t.wpsPinSent);
          _seeded = false;
        } else if (state.successMessage == 'wps_pin_cancelled') {
          context.showSnackBar(message: t.wpsPinCancelled);
          _seeded = false;
        } else if (state.successMessage == 'macfilter_updated') {
          context.showSnackBar(message: t.macFilterUpdated);
          _seeded = false;
        } else if (state.successMessage == 'wps_pin_generated' &&
            (state.wpsRandomPin ?? '').isNotEmpty) {
          showDialog<void>(
            context: context,
            builder: (dialogContext) {
              return AlertDialog(
                title: Text(t.wpsPinGenerated),
                content: SelectableText(state.wpsRandomPin!),
                actions: [
                  TextButton(
                    onPressed: () {
                      dialogContext.navigatorPop();
                    },
                    child: Text(t.confirm),
                  ),
                ],
              );
            },
          );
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
        final authOptionsExtra =
            _authType.isNotEmpty &&
                !<String>['0', '1', '2', '3', '4', '5'].contains(_authType)
            ? _authType
            : '';

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<WifiBloc>().add(const WifiRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _wifiStatusCard(context, t.wifi24g, state.wifi24),
              _wifiStatusCard(context, t.wifi5g, state.wifi5),
              SectionCard(
                title: t.wirelessConfig,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.wirelessConfig,
                      data: state.wireless,
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: t.masterSwitch,
                      value: _onOff(t, state.wireless['wifiMasterSwitch']),
                    ),
                    InfoRow(
                      label: t.sameSsid,
                      value: _onOff(t, state.wireless['wifiSames']),
                    ),
                    InfoRow(
                      label: t.wmm,
                      value: _onOff(t, state.wireless['wifiwmm']),
                    ),
                    InfoRow(
                      label: t.authenticationType,
                      value: _authLabel(
                        t,
                        _rawStr(state.wireless['authenticationType']),
                      ),
                    ),
                    InfoRow(
                      label: '${t.wifi24g} ${t.ssid}',
                      value: _txt(state.wifi24['wifi_ssid']),
                    ),
                    InfoRow(
                      label: '${t.wifi5g} ${t.ssid}',
                      value: _txt(state.wifi5['wifi_ssid']),
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1),
                    const SizedBox(height: 12),
                    _switchTile(t.masterSwitch, _masterEnabled, busy, (value) {
                      setState(() {
                        _masterEnabled = value;
                      });
                    }),
                    _switchTile(t.sameSsid, _sameSsid, busy, (value) {
                      setState(() {
                        _sameSsid = value;
                      });
                    }),
                    _switchTile(t.wmm, _wmmEnabled, busy, (value) {
                      setState(() {
                        _wmmEnabled = value;
                      });
                    }),
                    const SizedBox(height: 8),
                    _textField(
                      _ssid24Controller,
                      '${t.wifi24g} ${t.ssid}',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _ssid5Controller,
                      '${t.wifi5g} ${t.ssid}',
                      enabled: !_sameSsid && !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _key24Controller,
                      t.wifiPassword,
                      enabled: !busy,
                      obscure: true,
                    ),
                    const SizedBox(height: 12),
                    _authDropdown(_authType, (value) {
                      setState(() {
                        _authType = value;
                      });
                    }, !busy),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _cipherSuite,
                      decoration: InputDecoration(
                        labelText: t.cipherSuite,
                        border: const OutlineInputBorder(),
                      ),
                      items: const <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '0',
                          child: Text('TKIP'),
                        ),
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text('AES'),
                        ),
                        DropdownMenuItem<String>(
                          value: '2',
                          child: Text('TKIP+AES'),
                        ),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _cipherSuite = value;
                              });
                            },
                    ),
                    if (authOptionsExtra.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text('authenticationType: $authOptionsExtra'),
                      ),
                    const SizedBox(height: 12),
                    _textField(_channel24Controller, t.channel, enabled: !busy),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(state.wireless);
                              data['wifiMasterSwitch'] = _masterEnabled
                                  ? '1'
                                  : '0';
                              data['wifiSames'] = _sameSsid ? '1' : '0';
                              data['wifiwmm'] = _wmmEnabled ? '1' : '0';
                              data['authenticationType'] = _authType;
                              data['cipherSuite'] = _cipherSuite;
                              data['key'] = _key24Controller.text.trim();
                              data['wifi24Channel'] = _channel24Controller.text
                                  .trim();
                              data['ssid'] = _b64Encode(
                                _ssid24Controller.text.trim(),
                              );
                              if (_sameSsid) {
                                data['ssid5G'] = _b64Encode(
                                  _ssid24Controller.text.trim(),
                                );
                              } else {
                                data['ssid5G'] = _b64Encode(
                                  _ssid5Controller.text.trim(),
                                );
                              }
                              context.read<WifiBloc>().add(
                                WifiSettingsApplied(data),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: '${t.wifi5g} ${t.wirelessConfig}',
                subtitle: t.currentSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.wifi5g,
                      data: state.wifi5gMain,
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.enabled, _wifi5gOpen, busy, (value) {
                      setState(() {
                        _wifi5gOpen = value;
                      });
                    }),
                    _switchTile(t.broadcastLabel, _broadcast5g, busy, (value) {
                      setState(() {
                        _broadcast5g = value;
                      });
                    }),
                    _textField(_ssid5gController, t.ssid, enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(
                      _key5gController,
                      t.wifiPassword,
                      enabled: !busy,
                      obscure: true,
                    ),
                    const SizedBox(height: 12),
                    _authDropdown(_auth5g, (value) {
                      setState(() {
                        _auth5g = value;
                      });
                    }, !busy),
                    const SizedBox(height: 12),
                    _textField(_channel5gController, t.channel, enabled: !busy),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(state.wifi5gMain);
                              data['subcmd'] = 0;
                              data['wifiOpen'] = _wifi5gOpen ? '1' : '0';
                              data['broadcast'] = _broadcast5g ? '1' : '0';
                              data['ssid'] = _b64Encode(
                                _ssid5gController.text.trim(),
                              );
                              data['key'] = _key5gController.text.trim();
                              data['authenticationType'] = _auth5g;
                              data['wifi5Channel'] = _channel5gController.text
                                  .trim();
                              context.read<WifiBloc>().add(
                                Wireless5gMainApplied(data),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: '${t.wifi24g} - ${t.additionalSsids}',
                child: Column(
                  children: [
                    for (var i = 0; i < 3; i++)
                      _slotTile(
                        context,
                        title: '${t.ssid} ${i + 2}',
                        ssidController: _slotSsid24[i],
                        keyController: _slotKey24[i],
                        open: _slotOpen24[i],
                        broadcast: _slotBroadcast24[i],
                        auth: _slotAuth24[i],
                        busy: busy,
                        onOpenChanged: (value) {
                          setState(() {
                            _slotOpen24[i] = value;
                          });
                        },
                        onBroadcastChanged: (value) {
                          setState(() {
                            _slotBroadcast24[i] = value;
                          });
                        },
                        onAuthChanged: (value) {
                          setState(() {
                            _slotAuth24[i] = value;
                          });
                        },
                        onApply: () {
                          _applySlot24(context, state, i);
                        },
                      ),
                  ],
                ),
              ),
              SectionCard(
                title: '${t.wifi5g} - ${t.additionalSsids}',
                child: Column(
                  children: [
                    for (var i = 0; i < 3; i++)
                      _slotTile(
                        context,
                        title: '${t.ssid} ${i + 2}',
                        ssidController: _slotSsid5g[i],
                        keyController: _slotKey5g[i],
                        open: _slotOpen5g[i],
                        broadcast: _slotBroadcast5g[i],
                        auth: _slotAuth5g[i],
                        busy: busy,
                        onOpenChanged: (value) {
                          setState(() {
                            _slotOpen5g[i] = value;
                          });
                        },
                        onBroadcastChanged: (value) {
                          setState(() {
                            _slotBroadcast5g[i] = value;
                          });
                        },
                        onAuthChanged: (value) {
                          setState(() {
                            _slotAuth5g[i] = value;
                          });
                        },
                        onApply: () {
                          _applySlot5g(context, state, i);
                        },
                      ),
                  ],
                ),
              ),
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
                    state.advance24,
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
                    state.advance5g,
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
              SectionCard(
                title: t.wpsSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.wpsSettings, _wpsEnabled, busy, (value) {
                      setState(() {
                        _wpsEnabled = value;
                      });
                      context.read<WifiBloc>().add(WpsSwitchApplied(value));
                    }),
                    const SizedBox(height: 12),
                    _textField(_wpsPinController, t.wpsPin, enabled: !busy),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  final pin = _wpsPinController.text.trim();
                                  if (!_validWpsPin(pin)) {
                                    context.showError(message: t.invalidWpsPin);
                                    return;
                                  }
                                  context.read<WifiBloc>().add(
                                    WpsPinApplied(pin),
                                  );
                                },
                          icon: const Icon(Icons.pin_outlined),
                          label: Text(t.applyPin),
                        ),
                        OutlinedButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<WifiBloc>().add(
                                    const WpsRandomPinRequested(),
                                  );
                                },
                          icon: const Icon(Icons.casino_outlined),
                          label: Text(t.generatePin),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<WifiBloc>().add(
                                    const WpsPinCancelled(),
                                  );
                                },
                          child: Text(t.cancelPin),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _macFilterSection(
                context,
                title: '${t.wifi24g} - ${t.macFilter}',
                mode: _macMode24,
                entries: _macList24,
                is24: true,
                busy: busy,
              ),
              _macFilterSection(
                context,
                title: '${t.wifi5g} - ${t.macFilter}',
                mode: _macMode5g,
                entries: _macList5g,
                is24: false,
                busy: busy,
              ),
            ],
          ),
        );
      },
    );
  }
}
