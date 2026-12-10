import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/utils/base64_text.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class WifiWirelessScreen extends StatefulWidget {
  const WifiWirelessScreen({super.key});

  @override
  State<WifiWirelessScreen> createState() {
    return _WifiWirelessScreenState();
  }
}

class _WifiWirelessScreenState extends State<WifiWirelessScreen> {
  final TextEditingController _ssidController = TextEditingController();
  final TextEditingController _keyController = TextEditingController();
  bool _wifiOpen = false;
  bool _broadcast = false;
  bool _sameSsid = false;
  String _auth = '0';
  bool _seeded = false;

  @override
  void dispose() {
    _ssidController.dispose();
    _keyController.dispose();
    super.dispose();
  }

  bool _isOn(String? value) {
    return value == '1';
  }

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    final data = state.wireless;
    _seeded = true;
    _ssidController.text = Base64Text.decode(data.ssid);
    _keyController.text = data.key ?? '';
    _wifiOpen = _isOn(data.wifiOpen);
    _broadcast = _isOn(data.broadcast);
    _sameSsid = _isOn(data.wifiSames);
    _auth = (data.authenticationType ?? '0').trim();
    if (_auth.isEmpty) {
      _auth = '0';
    }
  }

  bool _ssidExists(WifiState state, String ssid) {
    final candidates = <String>{};
    for (final entry in state.wireless.ssidList) {
      candidates.add(entry);
      final decoded = Base64Text.decode(entry);
      if (decoded.isNotEmpty) {
        candidates.add(decoded);
      }
    }
    final mainSsid = Base64Text.decode(state.wireless.ssid);
    if (mainSsid.isNotEmpty) {
      candidates.add(mainSsid);
    }
    for (final slot in state.wifi24Slots) {
      final slotSsid = Base64Text.decode(slot.ssid);
      if (slotSsid.isNotEmpty) {
        candidates.add(slotSsid);
      }
    }
    return candidates.contains(ssid);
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
    int? maxLength,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      obscureText: obscure,
      maxLength: maxLength,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _authDropdown(
    WifiState state,
    AppLocalizations t, {
    required bool busy,
  }) {
    final codes = <String>[];
    final paraAuth = state.wlanPara?.authentication ?? const [];
    if (paraAuth.isNotEmpty) {
      for (final option in paraAuth) {
        codes.add(option.value);
      }
    } else {
      codes.addAll(<String>['0', '1', '2', '3', '4', '5', '6']);
    }
    if (!codes.contains(_auth)) {
      codes.insert(0, _auth);
    }
    return DropdownButtonFormField<String>(
      key: ValueKey<String>(_auth),
      initialValue: _auth,
      decoration: InputDecoration(labelText: t.authenticationType),
      items: codes.map((code) {
        var label = _authLabel(t, code);
        if (paraAuth.isNotEmpty) {
          for (final option in paraAuth) {
            if (option.value == code) {
              label = option.name;
            }
          }
        }
        return DropdownMenuItem<String>(value: code, child: Text(label));
      }).toList(),
      onChanged: busy
          ? null
          : (value) {
              setState(() {
                _auth = value ?? '0';
              });
            },
    );
  }

  void _apply() {
    final state = context.read<WifiBloc>().state;
    final t = AppLocalizations.of(context)!;
    final ssid = _ssidController.text.trim();
    if (ssid.isEmpty) {
      context.showError(message: t.ssidRequired);
      return;
    }
    if (_ssidExists(state, ssid)) {
      context.showError(message: t.ssidDuplicate, isWarning: true);
      return;
    }
    final preferred = state.initPage.wlan5gPreferred == '1';
    context.read<WifiBloc>().add(
      WifiSettingsApplied(
        WirelessConfig(
          wifiOpen: _wifiOpen ? '1' : '0',
          broadcast: _broadcast ? '1' : '0',
          ssid: Base64Text.encode(ssid),
          key: _auth == '0' ? '' : _keyController.text.trim(),
          authenticationType: _auth,
          wifiSames: preferred ? (_sameSsid ? '1' : '0') : null,
        ),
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
        if (state.successMessage == 'wifi_applied') {
          context.showSnackBar(message: t.wifiApplied);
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
        final locked = state.wireless.wifiMode == '1';
        final preferred = state.initPage.wlan5gPreferred == '1';

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<WifiBloc>().add(const WifiRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              SectionCard(
                title: t.wifi24g,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.wifi24g,
                      data: state.wireless.toJson(),
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    if (locked)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          t.wifiEditLocked,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    _switchTile(t.enabled, _wifiOpen, busy || locked, (value) {
                      setState(() {
                        _wifiOpen = value;
                      });
                    }),
                    _switchTile(t.broadcastLabel, _broadcast, busy || locked, (
                      value,
                    ) {
                      setState(() {
                        _broadcast = value;
                      });
                    }),
                    _textField(
                      _ssidController,
                      t.ssid,
                      enabled: !busy && !locked,
                      maxLength: 32,
                    ),
                    const SizedBox(height: 12),
                    if (_auth != '0')
                      _textField(
                        _keyController,
                        t.wifiPassword,
                        enabled: !busy && !locked,
                        maxLength: 64,
                        obscure: true,
                      ),
                    if (_auth != '0') const SizedBox(height: 12),
                    _authDropdown(state, t, busy: busy || locked),
                    const SizedBox(height: 12),
                    if (preferred)
                      _switchTile(t.sameSsid, _sameSsid, busy || locked, (
                        value,
                      ) {
                        setState(() {
                          _sameSsid = value;
                        });
                      }),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: busy || locked
                          ? null
                          : () {
                              _apply();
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
