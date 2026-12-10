import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/utils/base64_text.dart';

class WifiSsidsScreen extends StatefulWidget {
  const WifiSsidsScreen({super.key});

  @override
  State<WifiSsidsScreen> createState() {
    return _WifiSsidsScreenState();
  }
}

class _WifiSsidsScreenState extends State<WifiSsidsScreen> {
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
  bool _seeded = false;

  @override
  void dispose() {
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

  String _authLabel(AppLocalizations t, String code) {
    if (code == '0') {
      return t.authOpen;
    }
    if (code == '1') {
      return t.authWpaPsk;
    }
    if (code == '2') {
      return t.authWpa2Psk;
    }
    if (code == '3') {
      return t.authWpaWpa2Mixed;
    }
    if (code == '4') {
      return t.authWpa3Sae;
    }
    if (code == '5') {
      return t.authWpa23Mixed;
    }
    if (code == '6') {
      return t.authWep;
    }
    return code;
  }

  Widget _authDropdown(
    String value,
    ValueChanged<String> onChanged,
    bool enabled,
  ) {
    final t = AppLocalizations.of(context)!;
    final options = <String>['0', '1', '2', '3', '4', '5', '6'];
    if (value.isNotEmpty && !options.contains(value)) {
      options.insert(0, value);
    }
    final selected = options.contains(value) ? value : options.first;
    return DropdownButtonFormField<String>(
      initialValue: selected,
      decoration: InputDecoration(labelText: t.authenticationType),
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
      decoration: InputDecoration(labelText: label),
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

  void _applySlot24(BuildContext context, WifiState state, int index) {
    final t = AppLocalizations.of(context)!;
    final ssid = _slotSsid24[index].text.trim();
    if (_slotOpen24[index] && ssid.isEmpty) {
      context.showError(message: t.ssidRequired);
      return;
    }
    final taken = <String>{};
    final mainSsid = Base64Text.decode(state.wireless.ssid);
    if (mainSsid.isNotEmpty) {
      taken.add(mainSsid);
    }
    for (var i = 0; i < state.wifi24Slots.length; i++) {
      if (i == index) {
        continue;
      }
      final slotSsid = Base64Text.decode(state.wifi24Slots[i].ssid);
      if (slotSsid.isNotEmpty) {
        taken.add(slotSsid);
      }
    }
    if (ssid.isNotEmpty && taken.contains(ssid)) {
      context.showError(message: t.ssidDuplicate, isWarning: true);
      return;
    }
    final base = index < state.wifi24Slots.length
        ? state.wifi24Slots[index]
        : const WirelessConfig();
    context.read<WifiBloc>().add(
      Wireless24SlotApplied(
        subcmd: index + 1,
        data: base.copyWith(
          wifiOpen: _slotOpen24[index] ? '1' : '0',
          broadcast: _slotBroadcast24[index] ? '1' : '0',
          ssid: Base64Text.encode(ssid),
          key: _slotAuth24[index] == '0' ? '' : _slotKey24[index].text.trim(),
          authenticationType: _slotAuth24[index],
          wifiSames: state.wireless.wifiSames ?? '0',
        ),
      ),
    );
  }

  void _applySlot5g(BuildContext context, WifiState state, int index) {
    final t = AppLocalizations.of(context)!;
    final ssid = _slotSsid5g[index].text.trim();
    if (_slotOpen5g[index] && ssid.isEmpty) {
      context.showError(message: t.ssidRequired);
      return;
    }
    final taken = <String>{};
    final mainSsid = Base64Text.decode(state.wifi5gMain.ssid);
    if (mainSsid.isNotEmpty) {
      taken.add(mainSsid);
    }
    for (var i = 0; i < state.wifi5gSlots.length; i++) {
      if (i == index) {
        continue;
      }
      final slotSsid = Base64Text.decode(state.wifi5gSlots[i].ssid);
      if (slotSsid.isNotEmpty) {
        taken.add(slotSsid);
      }
    }
    if (ssid.isNotEmpty && taken.contains(ssid)) {
      context.showError(message: t.ssidDuplicate, isWarning: true);
      return;
    }
    final base = index < state.wifi5gSlots.length
        ? state.wifi5gSlots[index]
        : const Wireless5gConfig();
    context.read<WifiBloc>().add(
      Wireless5gSlotApplied(
        subcmd: index + 1,
        data: base.copyWith(
          wifiOpen: _slotOpen5g[index] ? '1' : '0',
          broadcast: _slotBroadcast5g[index] ? '1' : '0',
          ssid: Base64Text.encode(ssid),
          key: _slotAuth5g[index] == '0' ? '' : _slotKey5g[index].text.trim(),
          authenticationType: _slotAuth5g[index],
        ),
      ),
    );
  }

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    for (var i = 0; i < 3; i++) {
      if (i < state.wifi24Slots.length) {
        final slot = state.wifi24Slots[i];
        _slotSsid24[i].text = Base64Text.decode(slot.ssid);
        _slotKey24[i].text = _rawStr(slot.key);
        _slotOpen24[i] = _isOn(slot.wifiOpen);
        _slotBroadcast24[i] = _isOn(slot.broadcast);
        _slotAuth24[i] = _rawStr(slot.authenticationType);
      }
      if (i < state.wifi5gSlots.length) {
        final slot = state.wifi5gSlots[i];
        _slotSsid5g[i].text = Base64Text.decode(slot.ssid);
        _slotKey5g[i].text = _rawStr(slot.key);
        _slotOpen5g[i] = _isOn(slot.wifiOpen);
        _slotBroadcast5g[i] = _isOn(slot.broadcast);
        _slotAuth5g[i] = _rawStr(slot.authenticationType);
      }
    }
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
        if (state.successMessage == 'slot_updated') {
          context.showSnackBar(message: t.slotUpdated);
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
        final main24Closed = state.wireless.wifiOpen != '1';
        final main5gClosed = state.wifi5gMain.wifiOpen != '1';
        final busy24 = busy || main24Closed;
        final busy5g = busy || main5gClosed;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<WifiBloc>().add(const WifiRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: '${t.wifi24g} - ${t.additionalSsids}',
                child: Column(
                  children: [
                    if (main24Closed)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                        child: Text(
                          t.mainSsidDisabled,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    for (var i = 0; i < 3; i++)
                      _slotTile(
                        context,
                        title: '${t.ssid} ${i + 2}',
                        ssidController: _slotSsid24[i],
                        keyController: _slotKey24[i],
                        open: _slotOpen24[i],
                        broadcast: _slotBroadcast24[i],
                        auth: _slotAuth24[i],
                        busy: busy24,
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
                    if (main5gClosed)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                        child: Text(
                          t.mainSsidDisabled,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    for (var i = 0; i < 3; i++)
                      _slotTile(
                        context,
                        title: '${t.ssid} ${i + 2}',
                        ssidController: _slotSsid5g[i],
                        keyController: _slotKey5g[i],
                        open: _slotOpen5g[i],
                        broadcast: _slotBroadcast5g[i],
                        auth: _slotAuth5g[i],
                        busy: busy5g,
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
            ],
          ),
        );
      },
    );
  }
}
