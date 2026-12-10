import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/modem_pin_request.dart';

class RadioSimScreen extends StatefulWidget {
  const RadioSimScreen({super.key});

  @override
  State<RadioSimScreen> createState() {
    return _RadioSimScreenState();
  }
}

class _RadioSimScreenState extends State<RadioSimScreen> {
  final TextEditingController _unlockCodeController = TextEditingController();
  String _cardTypeSelected = '0';
  bool _seeded = false;

  @override
  void dispose() {
    _unlockCodeController.dispose();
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

  bool _isOnValue(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = _txtRaw(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  Future<bool> _confirmAction(BuildContext context, String message) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          content: Text(message),
          actions: [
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
    return confirm == true;
  }

  Future<Map<String, String>?> _showPinDialog(
    BuildContext context, {
    required String title,
    required List<String> labels,
  }) async {
    final t = AppLocalizations.of(context)!;
    final controllers = <String, TextEditingController>{};
    for (final key in labels) {
      controllers[key] = TextEditingController();
    }
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(t.pinWarning),
                const SizedBox(height: 12),
                for (final key in labels) ...[
                  TextField(
                    controller: controllers[key],
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: key),
                  ),
                  const SizedBox(height: 12),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop();
              },
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () {
                final values = <String, String>{};
                for (final entry in controllers.entries) {
                  values[entry.key] = entry.value.text.trim();
                }
                dialogContext.navigatorPop(values);
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    for (final controller in controllers.values) {
      controller.dispose();
    }
    return result;
  }

  Future<void> _togglePin(BuildContext context, RadioState state) async {
    final t = AppLocalizations.of(context)!;
    final currentlyOn = _isOnValue(state.simStatus.lockPinSwitch);
    final values = await _showPinDialog(
      context,
      title: t.enterPin,
      labels: <String>[t.currentPin],
    );
    if (values == null || !mounted || !context.mounted) {
      return;
    }
    final pin = values[t.currentPin] ?? '';
    if (!_isPin(pin)) {
      context.showError(message: t.pinInvalid);
      return;
    }
    context.read<RadioBloc>().add(
      SimPinApplied(
        ModemPinRequest(pin: pin, enable: currentlyOn ? '0' : '1', subcmd: '1'),
      ),
    );
  }

  Future<void> _changePin(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final values = await _showPinDialog(
      context,
      title: t.changePin,
      labels: <String>[t.currentPin, t.newPinLabel, t.confirmNewPin],
    );
    if (values == null || !mounted || !context.mounted) {
      return;
    }
    final current = values[t.currentPin] ?? '';
    final next = values[t.newPinLabel] ?? '';
    final confirm = values[t.confirmNewPin] ?? '';
    if (!_isPin(current) || !_isPin(next)) {
      context.showError(message: t.pinInvalid);
      return;
    }
    if (next != confirm) {
      context.showError(message: t.invalidWpsPin);
      return;
    }
    context.read<RadioBloc>().add(
      SimPinApplied(
        ModemPinRequest(
          pin: current,
          pinPasswordChange: next,
          enable: '2',
          subcmd: '4',
        ),
      ),
    );
  }

  Future<void> _verifyPin(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final values = await _showPinDialog(
      context,
      title: t.enterPin,
      labels: <String>[t.currentPin],
    );
    if (values == null || !mounted || !context.mounted) {
      return;
    }
    final pin = values[t.currentPin] ?? '';
    if (!_isPin(pin)) {
      context.showError(message: t.pinInvalid);
      return;
    }
    context.read<RadioBloc>().add(
      SimPinApplied(ModemPinRequest(pin: pin, subcmd: '2')),
    );
  }

  Future<void> _pukUnlock(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final values = await _showPinDialog(
      context,
      title: t.pukUnlock,
      labels: <String>[t.pukCode, t.newPinLabel, t.confirmNewPin],
    );
    if (values == null || !mounted || !context.mounted) {
      return;
    }
    final puk = values[t.pukCode] ?? '';
    final next = values[t.newPinLabel] ?? '';
    final confirm = values[t.confirmNewPin] ?? '';
    if (!_isPuk(puk)) {
      context.showError(message: t.pukInvalid);
      return;
    }
    if (!_isPin(next)) {
      context.showError(message: t.pinInvalid);
      return;
    }
    if (next != confirm) {
      context.showError(message: t.invalidWpsPin);
      return;
    }
    context.read<RadioBloc>().add(
      SimPinApplied(ModemPinRequest(puk: puk, pin: next, subcmd: '3')),
    );
  }

  void _seedFromState(RadioState state) {
    if (_seeded || state.loading) {
      return;
    }
    _cardTypeSelected = _txtRaw(state.currentCardType) == '1' ? '1' : '0';
    _seeded = true;
  }

  bool _isPin(String value) {
    return RegExp(r'^\d{4,8}$').hasMatch(value);
  }

  bool _isPuk(String value) {
    return RegExp(r'^\d{8}$').hasMatch(value);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<RadioBloc, RadioState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'sim_pin_done') {
          context.showSnackBar(message: t.simPinDone);
        }
        if (state.successMessage == 'unlock_done') {
          context.showSnackBar(message: t.unlockDone);
        }
        if (state.successMessage == 'card_type_updated') {
          context.showSnackBar(message: t.cardTypeUpdated);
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
        _seedFromState(state);
        final busy = state.actionLoading;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<RadioBloc>().add(const RadioRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.simPinSettings,
                subtitle: t.currentSettings,
                child: Builder(
                  builder: (context) {
                    final sim = state.simStatus;
                    final pinSwitchOn = _isOnValue(sim.lockPinSwitch);
                    final pinLocked = _txtRaw(sim.lockPinFlag) == '1';
                    final pukLocked = _txtRaw(sim.lockPukFlag) == '1';
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        InfoRow(
                          label: t.pinLockedLabel,
                          value: pinLocked ? t.yes : t.no,
                        ),
                        InfoRow(
                          label: t.pukLockedLabel,
                          value: pukLocked ? t.yes : t.no,
                        ),
                        InfoRow(
                          label: t.pinAttemptsLeft,
                          value: _txt(sim.pinLeftTimes),
                        ),
                        InfoRow(
                          label: t.pukAttemptsLeft,
                          value: _txt(sim.pukLeftTimes),
                        ),
                        const SizedBox(height: 12),
                        if (pukLocked)
                          FilledButton.icon(
                            onPressed: busy
                                ? null
                                : () {
                                    _pukUnlock(context);
                                  },
                            icon: const Icon(Icons.lock_open_outlined),
                            label: Text(t.pukUnlock),
                          )
                        else if (pinLocked)
                          FilledButton.icon(
                            onPressed: busy
                                ? null
                                : () {
                                    _verifyPin(context);
                                  },
                            icon: const Icon(Icons.pin_outlined),
                            label: Text(t.enterPin),
                          )
                        else ...[
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              FilledButton.icon(
                                onPressed: busy
                                    ? null
                                    : () {
                                        _togglePin(context, state);
                                      },
                                icon: const Icon(Icons.lock_outline),
                                label: Text(
                                  pinSwitchOn ? t.disablePin : t.enablePin,
                                ),
                              ),
                              if (pinSwitchOn)
                                OutlinedButton.icon(
                                  onPressed: busy
                                      ? null
                                      : () {
                                          _changePin(context);
                                        },
                                  icon: const Icon(Icons.vpn_key_outlined),
                                  label: Text(t.changePin),
                                ),
                            ],
                          ),
                        ],
                      ],
                    );
                  },
                ),
              ),
              if (state.currentCardType != null)
                SectionCard(
                  title: t.simCardType,
                  subtitle: t.currentSettings,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SegmentedButton<String>(
                        segments: <ButtonSegment<String>>[
                          ButtonSegment<String>(
                            value: '0',
                            icon: const Icon(Icons.sim_card_outlined),
                            label: Text(t.storageSim),
                          ),
                          ButtonSegment<String>(
                            value: '1',
                            icon: const Icon(Icons.sim_card_download_outlined),
                            label: const Text('eSIM'),
                          ),
                        ],
                        selected: <String>{_cardTypeSelected},
                        onSelectionChanged: busy
                            ? null
                            : (selection) {
                                setState(() {
                                  _cardTypeSelected = selection.first;
                                });
                              },
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed:
                            busy ||
                                _cardTypeSelected ==
                                    _txtRaw(state.currentCardType)
                            ? null
                            : () {
                                context.read<RadioBloc>().add(
                                  CardTypeApplied(_cardTypeSelected),
                                );
                              },
                        icon: const Icon(Icons.save_outlined),
                        label: Text(busy ? t.loading : t.applySettings),
                      ),
                    ],
                  ),
                ),
              SectionCard(
                title: t.networkUnlock,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: t.remainAttempts,
                      value: _txt(state.unlockSim.remainCount),
                    ),
                    InfoRow(
                      label: t.featureEnabled,
                      value: _isOnValue(state.unlockSim.functionSwitch)
                          ? t.yes
                          : t.no,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _unlockCodeController,
                      enabled: !busy,
                      decoration: InputDecoration(labelText: t.unlockCode),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed:
                          busy ||
                              _txtRaw(state.unlockSim.functionSwitch) == '0' ||
                              _txtRaw(state.unlockSim.remainCount) == '0'
                          ? null
                          : () async {
                              final code = _unlockCodeController.text.trim();
                              if (code.isEmpty) {
                                return;
                              }
                              final confirmed = await _confirmAction(
                                context,
                                t.pinWarning,
                              );
                              if (confirmed && context.mounted) {
                                context.read<RadioBloc>().add(
                                  UnlockSimApplied(code),
                                );
                              }
                            },
                      icon: const Icon(Icons.lock_open_outlined),
                      label: Text(t.networkUnlock),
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
