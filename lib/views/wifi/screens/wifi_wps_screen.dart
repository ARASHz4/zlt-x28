import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class WifiWpsScreen extends StatefulWidget {
  const WifiWpsScreen({super.key});

  @override
  State<WifiWpsScreen> createState() {
    return _WifiWpsScreenState();
  }
}

class _WifiWpsScreenState extends State<WifiWpsScreen> {
  bool _wps24Enabled = false;
  bool _wps5gEnabled = false;
  final TextEditingController _pin24Controller = TextEditingController();
  final TextEditingController _pin5gController = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _pin24Controller.dispose();
    _pin5gController.dispose();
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
      keyboardType: TextInputType.number,
      maxLength: 8,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _bandSection(
    BuildContext context, {
    required String title,
    required bool is5g,
    required bool enabled,
    required TextEditingController pinController,
    required bool bandOpen,
    required bool busy,
    required void Function(bool) onSwitch,
  }) {
    final t = AppLocalizations.of(context)!;
    final sectionBusy = busy || !bandOpen;
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (!bandOpen)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text(
                t.wpsBandDisabled,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          _switchTile(t.wpsSettings, enabled, sectionBusy, onSwitch),
          const SizedBox(height: 12),
          _textField(pinController, t.wpsPin, enabled: !sectionBusy),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: <Widget>[
              FilledButton.icon(
                onPressed: sectionBusy
                    ? null
                    : () {
                        final pin = pinController.text.trim();
                        if (!_validWpsPin(pin)) {
                          context.showError(message: t.invalidWpsPin);
                          return;
                        }
                        context.read<WifiBloc>().add(
                          WpsPinApplied(pin, is5g: is5g),
                        );
                      },
                icon: const Icon(Icons.pin_outlined),
                label: Text(t.applyPin),
              ),
              OutlinedButton.icon(
                onPressed: sectionBusy
                    ? null
                    : () {
                        context.read<WifiBloc>().add(
                          WpsRandomPinRequested(is5g: is5g),
                        );
                      },
                icon: const Icon(Icons.casino_outlined),
                label: Text(t.generatePin),
              ),
              OutlinedButton.icon(
                onPressed: sectionBusy
                    ? null
                    : () {
                        context.read<WifiBloc>().add(
                          WpsPbcRequested(is5g: is5g),
                        );
                      },
                icon: const Icon(Icons.push_pin_outlined),
                label: Text(t.wpsPbc),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    _wps24Enabled = _isOn(state.wps.wlan2gWpsSwitch);
    _wps5gEnabled = _isOn(state.wps5g.wlan5gWpsSwitch);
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
        if (state.successMessage == 'wps_updated') {
          context.showSnackBar(message: t.wpsUpdated);
        }
        if (state.successMessage == 'wps_pin_sent') {
          context.showSnackBar(message: t.wpsPinSent);
        }
        if (state.successMessage == 'wps_pbc_done') {
          context.showSnackBar(message: t.wpsPbcDone);
        }
        if (state.successMessage == 'wps_connected') {
          context.showSnackBar(message: t.wpsConnected);
        }
        if (state.successMessage == 'wps_pin_generated' &&
            (state.wpsRandomPin ?? '').isNotEmpty) {
          showDialog<void>(
            context: context,
            builder: (dialogContext) {
              return AlertDialog(
                title: Text(t.wpsPinGenerated),
                content: SelectableText(state.wpsRandomPin!),
                actions: <Widget>[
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
        _seedFromState(state);
        final busy = state.actionLoading;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<WifiBloc>().add(const WifiRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              _bandSection(
                context,
                title: '${t.wifi24g} - ${t.wpsSettings}',
                is5g: false,
                enabled: _wps24Enabled,
                pinController: _pin24Controller,
                bandOpen: state.wireless.wifiOpen == '1',
                busy: busy,
                onSwitch: (value) {
                  setState(() {
                    _wps24Enabled = value;
                  });
                  context.read<WifiBloc>().add(
                    WpsSwitchApplied(value, is5g: false),
                  );
                },
              ),
              _bandSection(
                context,
                title: '${t.wifi5g} - ${t.wpsSettings}',
                is5g: true,
                enabled: _wps5gEnabled,
                pinController: _pin5gController,
                bandOpen: state.wifi5gMain.wifiOpen == '1',
                busy: busy,
                onSwitch: (value) {
                  setState(() {
                    _wps5gEnabled = value;
                  });
                  context.read<WifiBloc>().add(
                    WpsSwitchApplied(value, is5g: true),
                  );
                },
              ),
              if (state.wpsWaiting)
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      const SizedBox(width: 12),
                      Text(t.wpsWaiting),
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
