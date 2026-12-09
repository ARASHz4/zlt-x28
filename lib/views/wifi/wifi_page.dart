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
  bool _masterEnabled = false;
  bool _sameSsid = false;
  bool _wmmEnabled = false;
  String _authType = '';
  bool _seeded = false;

  @override
  void dispose() {
    _ssid24Controller.dispose();
    _ssid5Controller.dispose();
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

  String _txtRaw(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  bool _isOn(dynamic value) {
    if (value == true) {
      return true;
    }
    final text = _txtRaw(value).toLowerCase();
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

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    final wireless = state.wireless;
    var ssid24 = _txtRaw(wireless['ssid']);
    if (ssid24.isEmpty) {
      ssid24 = _txtRaw(state.wifi24['wifi_ssid']);
    }
    var ssid5 = _txtRaw(wireless['ssid5G']);
    if (ssid5.isEmpty) {
      ssid5 = _txtRaw(state.wifi5['wifi_ssid']);
    }
    _ssid24Controller.text = ssid24;
    _ssid5Controller.text = ssid5;
    _masterEnabled = _isOn(wireless['wifiMasterSwitch']);
    _sameSsid = _isOn(wireless['wifiSames']);
    _wmmEnabled = _isOn(wireless['wifiwmm']);
    _authType = _txtRaw(wireless['authenticationType']);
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
        final authOptions = <String>[
          'OPEN',
          'WPA-PSK',
          'WPA2-PSK',
          'WPA/WPA2-PSK',
          'WPA3-PSK',
          'WPA2/WPA3-PSK',
        ];
        if (_authType.isNotEmpty && !authOptions.contains(_authType)) {
          authOptions.insert(0, _authType);
        }
        final selectedAuth = _authType.isEmpty ? authOptions.first : _authType;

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
                      value: _txt(state.wireless['authenticationType']),
                    ),
                    InfoRow(
                      label: '${t.wifi24g} ${t.ssid}',
                      value: _txt(state.wireless['ssid']),
                    ),
                    InfoRow(
                      label: '${t.wifi5g} ${t.ssid}',
                      value: _txt(state.wireless['ssid5G']),
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.masterSwitch),
                      value: _masterEnabled,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _masterEnabled = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.sameSsid),
                      value: _sameSsid,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _sameSsid = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.wmm),
                      value: _wmmEnabled,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _wmmEnabled = value;
                              });
                            },
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _ssid24Controller,
                      decoration: InputDecoration(
                        labelText: '${t.wifi24g} ${t.ssid}',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _ssid5Controller,
                      enabled: !_sameSsid && !busy,
                      decoration: InputDecoration(
                        labelText: '${t.wifi5g} ${t.ssid}',
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: selectedAuth,
                      decoration: InputDecoration(
                        labelText: t.authenticationType,
                        border: const OutlineInputBorder(),
                      ),
                      items: authOptions.map((option) {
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
                                _authType = value;
                              });
                            },
                    ),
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
                              data['authenticationType'] = selectedAuth;
                              data['ssid'] = _ssid24Controller.text.trim();
                              if (_sameSsid) {
                                data['ssid5G'] = _ssid24Controller.text.trim();
                              } else {
                                data['ssid'] = _ssid24Controller.text.trim();
                                data['ssid5G'] = _ssid5Controller.text.trim();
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
