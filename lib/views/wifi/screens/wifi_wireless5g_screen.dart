import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class WifiWireless5gScreen extends StatefulWidget {
  const WifiWireless5gScreen({super.key});

  @override
  State<WifiWireless5gScreen> createState() {
    return _WifiWireless5gScreenState();
  }
}

class _WifiWireless5gScreenState extends State<WifiWireless5gScreen> {
  final TextEditingController _ssid5gController = TextEditingController();
  final TextEditingController _key5gController = TextEditingController();
  final TextEditingController _channel5gController = TextEditingController();
  bool _wifi5gOpen = false;
  bool _broadcast5g = false;
  String _auth5g = '';
  bool _seeded = false;

  @override
  void dispose() {
    _ssid5gController.dispose();
    _key5gController.dispose();
    _channel5gController.dispose();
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
    final main5g = state.wifi5gMain;
    _ssid5gController.text = _b64Decode(_rawStr(main5g.ssid));
    _key5gController.text = _rawStr(main5g.key);
    _channel5gController.text = _rawStr(main5g.wifi5Channel);
    _wifi5gOpen = _isOn(main5g.wifiOpen);
    _broadcast5g = _isOn(main5g.broadcast);
    _auth5g = _rawStr(main5g.authenticationType);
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
        if (state.successMessage == 'wifi5g_updated') {
          context.showSnackBar(message: t.wifi5gUpdated);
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
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: '${t.wifi5g} ${t.wirelessConfig}',
                subtitle: t.currentSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.wifi5g,
                      data: state.wifi5gMain.toJson(),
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
                              final data = _withoutMeta(
                                state.wifi5gMain.toJson(),
                              );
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
            ],
          ),
        );
      },
    );
  }
}
