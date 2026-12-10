import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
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

  @override
  void dispose() {
    _ssid24Controller.dispose();
    _ssid5Controller.dispose();
    _key24Controller.dispose();
    _channel24Controller.dispose();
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

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    final wireless = state.wireless;
    final cipher = _rawStr(wireless.cipherSuite);
    var ssid24 = _b64Decode(_rawStr(wireless.ssid));
    var ssid5 = _b64Decode(_rawStr(wireless.ssid5G));
    _ssid24Controller.text = ssid24;
    _ssid5Controller.text = ssid5;
    _key24Controller.text = _rawStr(wireless.key);
    _channel24Controller.text = _rawStr(wireless.wifi24Channel);
    _masterEnabled = _isOn(wireless.wifiMasterSwitch);
    _sameSsid = _isOn(wireless.wifiSames);
    _wmmEnabled = _isOn(wireless.wifiwmm);
    _authType = _rawStr(wireless.authenticationType);
    _cipherSuite = cipher.isEmpty ? '1' : cipher;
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
        if (state.successMessage == 'wifi_updated') {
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
              SectionCard(
                title: t.wirelessConfig,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.wirelessConfig,
                      data: state.wireless.toJson(),
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: t.masterSwitch,
                      value: _onOff(t, state.wireless.wifiMasterSwitch),
                    ),
                    InfoRow(
                      label: t.sameSsid,
                      value: _onOff(t, state.wireless.wifiSames),
                    ),
                    InfoRow(
                      label: t.wmm,
                      value: _onOff(t, state.wireless.wifiwmm),
                    ),
                    InfoRow(
                      label: t.authenticationType,
                      value: _authLabel(
                        t,
                        _rawStr(state.wireless.authenticationType),
                      ),
                    ),
                    InfoRow(
                      label: '${t.wifi24g} ${t.ssid}',
                      value: _txt(state.wifi24.wifiSsid),
                    ),
                    InfoRow(
                      label: '${t.wifi5g} ${t.ssid}',
                      value: _txt(state.wifi5.wifiSsid),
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
                      decoration: InputDecoration(labelText: t.cipherSuite),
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
                              final data = _withoutMeta(
                                state.wireless.toJson(),
                              );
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
            ],
          ),
        );
      },
    );
  }
}
