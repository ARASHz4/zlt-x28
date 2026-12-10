import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/firewall/bloc/firewall_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class FirewallGeneralScreen extends StatefulWidget {
  const FirewallGeneralScreen({super.key});

  @override
  State<FirewallGeneralScreen> createState() {
    return _FirewallGeneralScreenState();
  }
}

class _FirewallGeneralScreenState extends State<FirewallGeneralScreen> {
  bool _fwOn = false;
  bool _dmzOn = false;
  final TextEditingController _dmzIpController = TextEditingController();
  final TextEditingController _remotePortController = TextEditingController();
  final TextEditingController _remoteHttpsPortController =
      TextEditingController();
  final TextEditingController _httpTypeController = TextEditingController();
  bool _upnpOn = false;
  bool _seeded = false;

  @override
  void dispose() {
    _dmzIpController.dispose();
    _remotePortController.dispose();
    _remoteHttpsPortController.dispose();
    _httpTypeController.dispose();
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

  void _seedFromState(FirewallState state) {
    if (_seeded || state.loading) {
      return;
    }
    _fwOn = _isOn(state.fwSwitch.fwSwitch);
    _dmzOn = _isOn(state.dmz.enabled);
    _dmzIpController.text = _rawStr(state.dmz.ip);
    _remotePortController.text = _rawStr(state.remoteWebPort.remotePort);
    _remoteHttpsPortController.text = _rawStr(
      state.remoteWebPort.remoteHttpsPort,
    );
    _httpTypeController.text = _rawStr(state.remoteWebPort.httpType);
    _upnpOn = _isOn(state.upnp.upnpSwitch);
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
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.fwMasterSwitch,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.fwMasterSwitch, _fwOn, busy, (value) {
                      setState(() {
                        _fwOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(FwSwitchApplied(_fwOn));
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.dmzSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.enabled, _dmzOn, busy, (value) {
                      setState(() {
                        _dmzOn = value;
                      });
                    }),
                    _textField(_dmzIpController, t.ipAddress, enabled: !busy),
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DmzApplied(<String, dynamic>{
                          'enabled': _dmzOn ? '1' : '0',
                          'ip': _dmzIpController.text.trim(),
                        }),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.remoteWebPort,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _textField(
                      _httpTypeController,
                      'http_type',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _remotePortController,
                      'remotePort',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _remoteHttpsPortController,
                      'remoteHttpsPort',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      final data =
                          Map<String, dynamic>.from(
                              state.remoteWebPort.toJson(),
                            )
                            ..remove('success')
                            ..remove('cmd')
                            ..remove('message');
                      data['http_type'] = _httpTypeController.text.trim();
                      data['remotePort'] = _remotePortController.text.trim();
                      data['remoteHttpsPort'] = _remoteHttpsPortController.text
                          .trim();
                      context.read<FirewallBloc>().add(
                        RemoteWebPortApplied(data),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.upnpSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.upnpSettings, _upnpOn, busy, (value) {
                      setState(() {
                        _upnpOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(UpnpApplied(_upnpOn));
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
