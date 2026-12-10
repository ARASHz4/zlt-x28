import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/firewall/bloc/firewall_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/dmz.dart';

class FirewallGeneralScreen extends StatefulWidget {
  const FirewallGeneralScreen({super.key});

  @override
  State<FirewallGeneralScreen> createState() {
    return _FirewallGeneralScreenState();
  }
}

class _FirewallGeneralScreenState extends State<FirewallGeneralScreen> {
  bool _fwOn = false;
  String _fwLevel = 'low';
  bool _dmzOn = false;
  final TextEditingController _dmzIpController = TextEditingController();
  final TextEditingController _remotePortController = TextEditingController();
  bool _upnpOn = false;
  bool _seeded = false;

  @override
  void dispose() {
    _dmzIpController.dispose();
    _remotePortController.dispose();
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
    final level = _rawStr(state.fwSwitch.level);
    _fwLevel = <String>['low', 'medium', 'high'].contains(level)
        ? level
        : 'low';
    _dmzOn = _isOn(state.dmz.enabled);
    _dmzIpController.text = _rawStr(state.dmz.ip);
    _remotePortController.text = _rawStr(state.remoteWebPort.httpType) == '2'
        ? _rawStr(state.remoteWebPort.remoteHttpsPort)
        : _rawStr(state.remoteWebPort.remotePort);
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
        _seedFromState(state);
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
                    if (_fwOn) ...<Widget>[
                      DropdownButtonFormField<String>(
                        key: ValueKey<String>(_fwLevel),
                        initialValue: _fwLevel,
                        decoration: InputDecoration(labelText: t.fwLevel),
                        items: <DropdownMenuItem<String>>[
                          DropdownMenuItem<String>(
                            value: 'low',
                            child: Text(t.fwLevelLow),
                          ),
                          DropdownMenuItem<String>(
                            value: 'medium',
                            child: Text(t.fwLevelMedium),
                          ),
                          DropdownMenuItem<String>(
                            value: 'high',
                            child: Text(t.fwLevelHigh),
                          ),
                        ],
                        onChanged: busy
                            ? null
                            : (value) {
                                if (value == null) {
                                  return;
                                }
                                setState(() {
                                  _fwLevel = value;
                                });
                              },
                      ),
                      const SizedBox(height: 12),
                    ],
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        FwSwitchApplied(enabled: _fwOn, level: _fwLevel),
                      );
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
                        DmzApplied(
                          Dmz(
                            enabled: _dmzOn ? '1' : '0',
                            ip: _dmzOn ? _dmzIpController.text.trim() : '',
                          ),
                        ),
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
                    InfoRow(
                      label: t.httpProtocol,
                      value: _rawStr(state.remoteWebPort.httpType) == '2'
                          ? 'HTTPS'
                          : 'HTTP',
                    ),
                    _textField(
                      _remotePortController,
                      'remotePort',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _applyButton(busy, () async {
                      final port = _remotePortController.text.trim();
                      final portValue = int.tryParse(port);
                      if (portValue == null ||
                          portValue < 1 ||
                          portValue > 65535) {
                        context.showError(message: t.invalidNumber);
                        return;
                      }
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (dialogContext) {
                          return AlertDialog(
                            content: Text(t.confirmPortChange),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () {
                                  dialogContext.navigatorPop(false);
                                },
                                child: Text(t.cancel),
                              ),
                              FilledButton(
                                onPressed: () {
                                  dialogContext.navigatorPop(true);
                                },
                                child: Text(t.confirm),
                              ),
                            ],
                          );
                        },
                      );
                      if (confirmed != true || !context.mounted) {
                        return;
                      }
                      context.read<FirewallBloc>().add(
                        RemoteWebPortApplied(
                          data: state.remoteWebPort,
                          port: port,
                        ),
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
