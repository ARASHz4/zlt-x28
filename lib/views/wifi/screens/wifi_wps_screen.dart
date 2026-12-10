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
  bool _wpsEnabled = false;
  final TextEditingController _wpsPinController = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _wpsPinController.dispose();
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
    _wpsEnabled = _isOn(state.wps.wlan2gWpsSwitch);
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
        if (state.successMessage == 'wps_pin_cancelled') {
          context.showSnackBar(message: t.wpsPinCancelled);
        }
        if (state.successMessage == 'wps_pin_generated' &&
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
            ],
          ),
        );
      },
    );
  }
}
