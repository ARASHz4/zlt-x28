import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/firewall/bloc/firewall_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/ddos.dart';
import 'package:zlt_x28/models/simple_access.dart';

class FirewallProtectionScreen extends StatefulWidget {
  const FirewallProtectionScreen({super.key});

  @override
  State<FirewallProtectionScreen> createState() {
    return _FirewallProtectionScreenState();
  }
}

class _FirewallProtectionScreenState extends State<FirewallProtectionScreen> {
  bool _ddosOn = false;
  bool _ackFloodOn = false;
  bool _parentOn = false;
  bool _defaultAccept = true;
  bool _urlDefaultAccept = true;
  final Map<String, bool> _saSwitches = <String, bool>{};
  final Map<String, TextEditingController> _saControllers =
      <String, TextEditingController>{};

  static const List<String> _saSwitchKeys = <String>[
    'enable_icmp_from_lan_sw',
    'enable_icmp_from_wan_sw',
    'enable_web_login_from_lan_sw',
    'enable_web_login_from_wan_sw',
  ];

  static const List<String> _saIpPrefixes = <String>[
    'lan_ip_for_icmp',
    'wan_ip_for_icmp',
    'lan_ip_for_web_login',
    'wan_ip_for_web_login',
  ];
  bool _seeded = false;

  @override
  void dispose() {
    for (final controller in _saControllers.values) {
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
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _applyButton(bool busy, VoidCallback onPressed) {
    final t = AppLocalizations.of(context)!;
    return FilledButton.icon(
      onPressed: busy ? null : onPressed,
      icon: const Icon(Icons.save_outlined),
      label: Text(busy ? t.loading : t.applySettings),
    );
  }

  void _seedSaIps(String prefix, List<String> values) {
    for (var i = 0; i < 5; i++) {
      final key = '${prefix}_$i';
      final value = i < values.length ? values[i] : '';
      _saControllers[key] = TextEditingController(text: _rawStr(value));
    }
  }

  void _seedFromState(FirewallState state) {
    if (_seeded || state.loading) {
      return;
    }
    _ddosOn = _isOn(state.ddos.ddosSwich);
    _ackFloodOn = _isOn(state.ddos.ackFloodSwich);
    _parentOn = _isOn(state.parentControl.enable);
    _defaultAccept =
        state.defaultFilter.isEmpty ||
        state.defaultFilter.first.acceptAll == true;
    _urlDefaultAccept =
        state.urlDefaultFilter.isEmpty ||
        state.urlDefaultFilter.first.acceptAll == true;
    for (final controller in _saControllers.values) {
      controller.dispose();
    }
    _saControllers.clear();
    _saSwitches.clear();
    final sa = state.simpleAccess;
    _saSwitches['enable_icmp_from_lan_sw'] = _isOn(sa.enableIcmpFromLanSw);
    _saSwitches['enable_icmp_from_wan_sw'] = _isOn(sa.enableIcmpFromWanSw);
    _saSwitches['enable_web_login_from_lan_sw'] = _isOn(
      sa.enableWebLoginFromLanSw,
    );
    _saSwitches['enable_web_login_from_wan_sw'] = _isOn(
      sa.enableWebLoginFromWanSw,
    );
    _seedSaIps('lan_ip_for_icmp', sa.lanIpForIcmp);
    _seedSaIps('wan_ip_for_icmp', sa.wanIpForIcmp);
    _seedSaIps('lan_ip_for_web_login', sa.lanIpForWebLogin);
    _seedSaIps('wan_ip_for_web_login', sa.wanIpForWebLogin);
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<FirewallBloc, FirewallState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'saved') {
          context.showSnackBar(message: t.saved);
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
            context.read<FirewallBloc>().add(const FirewallRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.ddosProtection,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile('ddosSwich', _ddosOn, busy, (value) {
                      setState(() {
                        _ddosOn = value;
                      });
                    }),
                    _switchTile('ackFloodSwich', _ackFloodOn, busy, (value) {
                      setState(() {
                        _ackFloodOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DdosApplied(
                          Ddos(
                            ddosSwich: _ddosOn ? '1' : '0',
                            ackFloodSwich: _ackFloodOn ? '1' : '0',
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.simpleAccess,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final key in _saSwitchKeys)
                      _switchTile(key, _saSwitches[key] ?? false, busy, (
                        value,
                      ) {
                        setState(() {
                          _saSwitches[key] = value;
                        });
                      }),
                    for (final prefix in _saIpPrefixes)
                      for (var i = 0; i < 5; i++) ...[
                        _textField(
                          _saControllers['${prefix}_$i']!,
                          '${prefix}_$i',
                          enabled: !busy,
                        ),
                        const SizedBox(height: 12),
                      ],
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        SimpleAccessApplied(
                          SimpleAccess(
                            enableIcmpFromLanSw:
                                _saSwitches['enable_icmp_from_lan_sw'] == true
                                ? '1'
                                : '0',
                            enableIcmpFromWanSw:
                                _saSwitches['enable_icmp_from_wan_sw'] == true
                                ? '1'
                                : '0',
                            enableWebLoginFromLanSw:
                                _saSwitches['enable_web_login_from_lan_sw'] ==
                                    true
                                ? '1'
                                : '0',
                            enableWebLoginFromWanSw:
                                _saSwitches['enable_web_login_from_wan_sw'] ==
                                    true
                                ? '1'
                                : '0',
                            lanIpForIcmp: <String>[
                              for (var i = 0; i < 5; i++)
                                _saControllers['lan_ip_for_icmp_$i']!.text
                                    .trim(),
                            ],
                            wanIpForIcmp: <String>[
                              for (var i = 0; i < 5; i++)
                                _saControllers['wan_ip_for_icmp_$i']!.text
                                    .trim(),
                            ],
                            lanIpForWebLogin: <String>[
                              for (var i = 0; i < 5; i++)
                                _saControllers['lan_ip_for_web_login_$i']!.text
                                    .trim(),
                            ],
                            wanIpForWebLogin: <String>[
                              for (var i = 0; i < 5; i++)
                                _saControllers['wan_ip_for_web_login_$i']!.text
                                    .trim(),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.parentControl,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.parentControl, _parentOn, busy, (value) {
                      setState(() {
                        _parentOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        ParentApplied(_parentOn),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.defaultPolicy,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RadioGroup<bool>(
                      groupValue: _defaultAccept,
                      onChanged: (value) {
                        if (busy || value == null) {
                          return;
                        }
                        setState(() {
                          _defaultAccept = value;
                        });
                      },
                      child: Column(
                        children: [
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: true,
                            title: Text(t.acceptAllLabel),
                          ),
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: false,
                            title: Text(t.denyAllLabel),
                          ),
                        ],
                      ),
                    ),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DefaultPolicyApplied(
                          acceptAll: _defaultAccept,
                          isUrl: false,
                        ),
                      );
                    }),
                    const SizedBox(height: 16),
                    const Divider(height: 1),
                    const SizedBox(height: 8),
                    RadioGroup<bool>(
                      groupValue: _urlDefaultAccept,
                      onChanged: (value) {
                        if (busy || value == null) {
                          return;
                        }
                        setState(() {
                          _urlDefaultAccept = value;
                        });
                      },
                      child: Column(
                        children: [
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: true,
                            title: Text('URL: ${t.acceptAllLabel}'),
                          ),
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: false,
                            title: Text('URL: ${t.denyAllLabel}'),
                          ),
                        ],
                      ),
                    ),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DefaultPolicyApplied(
                          acceptAll: _urlDefaultAccept,
                          isUrl: true,
                        ),
                      );
                    }),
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
