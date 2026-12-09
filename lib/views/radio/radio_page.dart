import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/utils/band_mask.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class RadioPage extends StatelessWidget {
  const RadioPage({super.key, required this.screenId});

  final String screenId;

  @override
  Widget build(BuildContext context) {
    return _RadioView(screenId: screenId);
  }
}

class _RadioView extends StatefulWidget {
  const _RadioView({required this.screenId});

  final String screenId;

  @override
  State<_RadioView> createState() {
    return _RadioViewState();
  }
}

class _RadioViewState extends State<_RadioView> {
  final TextEditingController _modeController = TextEditingController();
  Set<int> _band4Selected = <int>{};
  Set<int> _band5Selected = <int>{};
  Set<int> _band4Support = <int>{};
  Set<int> _band5Support = <int>{};
  final TextEditingController _cellFreqController = TextEditingController();
  final TextEditingController _cellPciController = TextEditingController();
  final TextEditingController _plmnController = TextEditingController();
  final TextEditingController _atController = TextEditingController(
    text: 'AT+COPS?',
  );
  bool _band4Enabled = false;
  bool _band5Enabled = false;
  bool _cellLockEnabled = false;
  bool _plmnLockOn = false;
  List<String> _plmnLockList = <String>[];
  final TextEditingController _unlockCodeController = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _modeController.dispose();
    _cellFreqController.dispose();
    _cellPciController.dispose();
    _plmnController.dispose();
    _atController.dispose();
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

  String _maskOf(Map<String, dynamic> band, String maskKey, String legacyKey) {
    final value = _txtRaw(band[maskKey]);
    if (value.isNotEmpty) {
      return value;
    }
    return _txtRaw(band[legacyKey]);
  }

  String _bandSummary(Set<int> selected, String prefix) {
    if (selected.isEmpty) {
      return '-';
    }
    final sorted = selected.toList()..sort();
    return sorted
        .map((index) {
          return '$prefix${index + 1}';
        })
        .join(', ');
  }

  Widget _bandChips({
    required String prefix,
    required Set<int> support,
    required Set<int> selected,
    required bool busy,
    required void Function(int, bool) onToggle,
  }) {
    final indexes = support.isEmpty ? selected : support;
    if (indexes.isEmpty) {
      return const SizedBox.shrink();
    }
    final sorted = indexes.toList()..sort();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final index in sorted)
          FilterChip(
            label: Text('$prefix${index + 1}'),
            selected: selected.contains(index),
            onSelected: busy
                ? null
                : (value) {
                    onToggle(index, value);
                  },
          ),
      ],
    );
  }

  void _seedFromState(RadioState state) {
    if (_seeded || state.loading) {
      return;
    }
    _modeController.text = _txtRaw(state.mode['networkMode']);
    _band4Enabled = _txtRaw(state.band['band_4g_switch']) == '1';
    _band5Enabled = _txtRaw(state.band['band_5g_switch']) == '1';
    _band4Support = bandIndexesFromMask(_txtRaw(state.band['all_band_4g']));
    _band5Support = bandIndexesFromMask(_txtRaw(state.band['all_band_5g']));
    _band4Selected = bandIndexesFromMask(
      _maskOf(state.band, 'band_4g_mask', 'lock_band_4g'),
    );
    _band5Selected = bandIndexesFromMask(
      _maskOf(state.band, 'band_5g_mask', 'lock_band_5g'),
    );
    _cellLockEnabled = _txtRaw(state.cellLock['lte_lock_sw']) == '1';
    _cellFreqController.text = _txtRaw(state.cellLock['lte_lock_freq']);
    _cellPciController.text = _txtRaw(state.cellLock['lte_lock_pci']);
    _plmnLockOn = _txtRaw(state.plmnLock['lockPlmn']) == '1';
    final lockListRaw = _txtRaw(state.plmnLock['lockPlmnList']);
    _plmnLockList = lockListRaw.isEmpty
        ? <String>[]
        : lockListRaw
              .split(',')
              .map((value) {
                return value.trim();
              })
              .where((value) {
                return value.isNotEmpty;
              })
              .toList();
    _seeded = true;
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
    final currentlyOn = _isOnValue(state.simStatus['lock_pin_switch']);
    final values = await _showPinDialog(
      context,
      title: t.enterPin,
      labels: <String>[t.currentPin],
    );
    if (values == null || !mounted || !context.mounted) {
      return;
    }
    final pin = values[t.currentPin] ?? '';
    if (pin.isEmpty) {
      return;
    }
    context.read<RadioBloc>().add(
      SimPinApplied(<String, dynamic>{
        'pin': pin,
        'enable': currentlyOn ? '0' : '1',
        'subcmd': '1',
      }),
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
    if (current.isEmpty || next.isEmpty || next != confirm) {
      context.showError(message: t.invalidWpsPin);
      return;
    }
    context.read<RadioBloc>().add(
      SimPinApplied(<String, dynamic>{
        'pin': current,
        'pinPasswordChange': next,
        'enable': '2',
        'subcmd': '4',
      }),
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
    if (pin.isEmpty) {
      return;
    }
    context.read<RadioBloc>().add(
      SimPinApplied(<String, dynamic>{'pin': pin, 'subcmd': '2'}),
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
    if (puk.isEmpty || next.isEmpty || next != confirm) {
      context.showError(message: t.invalidWpsPin);
      return;
    }
    context.read<RadioBloc>().add(
      SimPinApplied(<String, dynamic>{'puk': puk, 'pin': next, 'subcmd': '3'}),
    );
  }

  Future<void> _addPlmn(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.addPlmn),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(labelText: 'PLMN'),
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
                dialogContext.navigatorPop(controller.text.trim());
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    controller.dispose();
    if (result == null || result.isEmpty || !mounted) {
      return;
    }
    setState(() {
      _plmnLockList.add(result);
    });
  }

  List<Widget> _childrenFor(
    String screenId,
    BuildContext context,
    RadioState state,
    AppLocalizations t,
    bool busy,
  ) {
    final atResult = state.atResultMap != null
        ? const JsonEncoder.withIndent('  ').convert(state.atResultMap)
        : state.atResult;
    switch (screenId) {
      case 'signal':
        return <Widget>[
          SectionCard(
            title: t.radioSignal,
            subtitle: t.radioSignalSubtitle,
            trailing: IconButton(
              icon: const Icon(Icons.code),
              onPressed: () {
                UiHelpers.showJsonDialog(
                  context,
                  title: t.radioSignal,
                  data: state.signal,
                );
              },
            ),
            child: Column(
              children: [
                InfoRow(label: 'PLMN', value: _txt(state.signal['PLMN'])),
                InfoRow(
                  label: t.networkType,
                  value: _txt(state.signal['network_type_str']),
                ),
                InfoRow(
                  label: 'Band',
                  value: _txt(state.signal['currentband']),
                ),
                InfoRow(
                  label: '5G Band',
                  value: _txt(state.signal['currentband_5g']),
                ),
                InfoRow(label: 'PCI', value: _txt(state.signal['PCI'])),
                InfoRow(label: 'EARFCN', value: _txt(state.signal['FREQ'])),
                InfoRow(label: 'RSRP', value: _txt(state.signal['RSRP'])),
                InfoRow(label: 'RSRQ', value: _txt(state.signal['RSRQ'])),
                InfoRow(label: 'SINR', value: _txt(state.signal['SINR'])),
                InfoRow(label: 'CQI', value: _txt(state.signal['CQI'])),
              ],
            ),
          ),
        ];
      case 'mode':
        return <Widget>[
          SectionCard(
            title: t.networkMode,
            subtitle: t.networkModeSubtitle,
            child: Column(
              children: [
                InfoRow(
                  label: t.currentSettings,
                  value: _txt(state.mode['networkMode']),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _modeController,
                  decoration: InputDecoration(labelText: t.networkMode),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: busy
                        ? null
                        : () {
                            context.read<RadioBloc>().add(
                              RadioModeApplied(_modeController.text.trim()),
                            );
                          },
                    child: Text(busy ? t.loading : t.applyMode),
                  ),
                ),
              ],
            ),
          ),
        ];
      case 'lock':
        return <Widget>[
          SectionCard(
            title: t.bandLock,
            subtitle: t.bandLockSubtitle,
            trailing: IconButton(
              icon: const Icon(Icons.code),
              onPressed: () {
                UiHelpers.showJsonDialog(
                  context,
                  title: t.bandLock,
                  data: state.band,
                );
              },
            ),
            child: Column(
              children: [
                InfoRow(
                  label: '${t.currentSettings} (4G)',
                  value: _bandSummary(_band4Selected, 'Band'),
                ),
                InfoRow(
                  label: '${t.currentSettings} (5G)',
                  value: _bandSummary(_band5Selected, 'N'),
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(t.band4Enabled),
                  value: _band4Enabled,
                  onChanged: busy
                      ? null
                      : (value) {
                          setState(() {
                            _band4Enabled = value;
                          });
                        },
                ),
                _bandChips(
                  prefix: 'Band',
                  support: _band4Support,
                  selected: _band4Selected,
                  busy: busy,
                  onToggle: (index, value) {
                    setState(() {
                      if (value) {
                        _band4Selected.add(index);
                      } else {
                        _band4Selected.remove(index);
                      }
                    });
                  },
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(t.band5Enabled),
                  value: _band5Enabled,
                  onChanged: busy
                      ? null
                      : (value) {
                          setState(() {
                            _band5Enabled = value;
                          });
                        },
                ),
                _bandChips(
                  prefix: 'N',
                  support: _band5Support,
                  selected: _band5Selected,
                  busy: busy,
                  onToggle: (index, value) {
                    setState(() {
                      if (value) {
                        _band5Selected.add(index);
                      } else {
                        _band5Selected.remove(index);
                      }
                    });
                  },
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: busy
                        ? null
                        : () {
                            if ((_band4Enabled && _band4Selected.isEmpty) ||
                                (_band5Enabled && _band5Selected.isEmpty)) {
                              context.showError(message: t.selectBandRequired);
                              return;
                            }
                            context.read<RadioBloc>().add(
                              RadioBandLockApplied(<String, dynamic>{
                                'band4gRadio': _band4Enabled ? '1' : '0',
                                'lock4gBand': bandMaskFromIndexes(
                                  _band4Selected,
                                  preserveHex: _maskOf(
                                    state.band,
                                    'band_4g_mask',
                                    'lock_band_4g',
                                  ),
                                  supportHex: _txtRaw(
                                    state.band['all_band_4g'],
                                  ),
                                ),
                                'band5gRadio': _band5Enabled ? '1' : '0',
                                'lock5gBand': bandMaskFromIndexes(
                                  _band5Selected,
                                  preserveHex: _maskOf(
                                    state.band,
                                    'band_5g_mask',
                                    'lock_band_5g',
                                  ),
                                  supportHex: _txtRaw(
                                    state.band['all_band_5g'],
                                  ),
                                ),
                              }),
                            );
                          },
                    child: Text(busy ? t.loading : t.applyBandLock),
                  ),
                ),
              ],
            ),
          ),
          SectionCard(
            title: t.cellLockSection,
            subtitle: t.cellLockSubtitle,
            trailing: IconButton(
              icon: const Icon(Icons.code),
              onPressed: () {
                UiHelpers.showJsonDialog(
                  context,
                  title: t.neighborCells,
                  data: state.cells,
                );
              },
            ),
            child: Column(
              children: [
                InfoRow(
                  label: t.currentSettings,
                  value:
                      'sw=${_txt(state.cellLock['lte_lock_sw'])} freq=${_txt(state.cellLock['lte_lock_freq'])} pci=${_txt(state.cellLock['lte_lock_pci'])}',
                ),
                const SizedBox(height: 8),
                InfoRow(
                  label: 'LTE Info',
                  value: _txt(state.cells['lte_info']),
                ),
                InfoRow(label: 'NR Info', value: _txt(state.cells['nr_info'])),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: busy
                        ? null
                        : () {
                            context.read<RadioBloc>().add(
                              const RadioScanRequested(),
                            );
                          },
                    icon: const Icon(Icons.radar),
                    label: Text(t.scanNeighborCells),
                  ),
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(t.cellLockEnabled),
                  value: _cellLockEnabled,
                  onChanged: busy
                      ? null
                      : (value) {
                          setState(() {
                            _cellLockEnabled = value;
                          });
                        },
                ),
                TextField(
                  controller: _cellFreqController,
                  decoration: const InputDecoration(
                    labelText: 'lte_lock_freq (comma separated)',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _cellPciController,
                  decoration: const InputDecoration(
                    labelText: 'lte_lock_pci (comma separated)',
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: busy
                        ? null
                        : () {
                            context.read<RadioBloc>().add(
                              RadioCellLockApplied(<String, dynamic>{
                                'lte_lock_sw': _cellLockEnabled ? '1' : '0',
                                'lte_lock_freq': _cellFreqController.text
                                    .trim(),
                                'lte_lock_pci': _cellPciController.text.trim(),
                              }),
                            );
                          },
                    child: Text(busy ? t.loading : t.applyCellLock),
                  ),
                ),
              ],
            ),
          ),
        ];
      case 'operator':
        return <Widget>[
          SectionCard(
            title: t.operatorAt,
            subtitle: t.operatorAtSubtitle,
            child: Column(
              children: [
                TextField(
                  controller: _plmnController,
                  decoration: const InputDecoration(
                    labelText: 'PLMN (e.g. 43220)',
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: busy
                        ? null
                        : () {
                            final plmn = _plmnController.text.trim();
                            if (plmn.isEmpty) {
                              context.showError(message: t.plmnRequired);
                              return;
                            }
                            context.read<RadioBloc>().add(
                              RadioOperatorSelected(plmn),
                            );
                          },
                    child: Text(t.selectOperator),
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _atController,
                  decoration: InputDecoration(labelText: t.atCommand),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: busy
                        ? null
                        : () {
                            final cmd = _atController.text.trim();
                            if (cmd.isEmpty) {
                              context.showError(message: t.atCommandRequired);
                              return;
                            }
                            context.read<RadioBloc>().add(
                              RadioAtCommandSent(cmd),
                            );
                          },
                    child: Text(busy ? t.loading : t.runAtCommand),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SelectableText(atResult.isEmpty ? t.noData : atResult),
                ),
              ],
            ),
          ),
        ];
      case 'sim':
        return <Widget>[
          SectionCard(
            title: t.simPinSettings,
            subtitle: t.currentSettings,
            child: Builder(
              builder: (context) {
                final sim = state.simStatus;
                final pinSwitchOn = _isOnValue(sim['lock_pin_switch']);
                final pinLocked = _txtRaw(sim['lock_pin_flag']) == '1';
                final pukLocked = _txtRaw(sim['lock_puk_flag']) == '1';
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
                      value: _txt(sim['pin_left_times']),
                    ),
                    InfoRow(
                      label: t.pukAttemptsLeft,
                      value: _txt(sim['puk_left_times']),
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
          SectionCard(
            title: t.networkUnlock,
            subtitle: t.currentSettings,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                InfoRow(
                  label: t.remainAttempts,
                  value: _txt(state.unlockSim['remainCount']),
                ),
                InfoRow(
                  label: t.featureEnabled,
                  value: _isOnValue(state.unlockSim['functionSwitch'])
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
                          _txtRaw(state.unlockSim['functionSwitch']) == '0' ||
                          _txtRaw(state.unlockSim['remainCount']) == '0'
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
        ];
      case 'plmn':
        return <Widget>[
          SectionCard(
            title: t.plmnScan,
            trailing: Wrap(
              spacing: 8,
              children: [
                IconButton(
                  tooltip: t.rescanNetwork,
                  icon: const Icon(Icons.refresh),
                  onPressed: busy
                      ? null
                      : () async {
                          final confirmed = await _confirmAction(
                            context,
                            t.rescanNetwork,
                          );
                          if (confirmed && context.mounted) {
                            context.read<RadioBloc>().add(
                              const RescanRequested(),
                            );
                          }
                        },
                ),
                TextButton.icon(
                  onPressed: busy
                      ? null
                      : () {
                          context.read<RadioBloc>().add(
                            const PlmnScanRequested(),
                          );
                        },
                  icon: const Icon(Icons.radar),
                  label: Text(t.scanNetworks),
                ),
              ],
            ),
            child: state.plmnEntries.isEmpty
                ? Text(t.noData)
                : Column(
                    children: [
                      for (final entry in state.plmnEntries)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            entry.status == '2'
                                ? Icons.check_circle_outline
                                : entry.status == '1'
                                ? Icons.signal_cellular_alt
                                : Icons
                                      .signal_cellular_connected_no_internet_4_bar_outlined,
                          ),
                          title: Text(
                            entry.name.isEmpty ? entry.plmn : entry.name,
                          ),
                          subtitle: Text(
                            '${entry.plmn} - ${entry.ratLabel} - '
                            '${entry.status == '2'
                                ? t.plmnCurrent
                                : entry.status == '1'
                                ? t.plmnAvailable
                                : t.plmnUnavailable}',
                          ),
                          trailing: TextButton(
                            onPressed: busy
                                ? null
                                : () async {
                                    final confirmed = await _confirmAction(
                                      context,
                                      '${entry.name.isEmpty ? entry.plmn : entry.name} (${entry.plmn})',
                                    );
                                    if (confirmed && context.mounted) {
                                      context.read<RadioBloc>().add(
                                        PlmnSelected(
                                          plmn: entry.plmn,
                                          act: entry.act,
                                        ),
                                      );
                                    }
                                  },
                            child: Text(t.selectNetwork),
                          ),
                        ),
                    ],
                  ),
          ),
          SectionCard(
            title: t.plmnLock,
            subtitle: t.currentSettings,
            trailing: TextButton.icon(
              onPressed: busy
                  ? null
                  : () {
                      _addPlmn(context);
                    },
              icon: const Icon(Icons.add),
              label: Text(t.addPlmn),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(t.plmnLock),
                  value: _plmnLockOn,
                  onChanged: busy
                      ? null
                      : (value) {
                          setState(() {
                            _plmnLockOn = value;
                          });
                        },
                ),
                if (_plmnLockList.isEmpty)
                  Text(t.noData)
                else
                  for (var i = 0; i < _plmnLockList.length; i++)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.lock_outline),
                      title: Text(_plmnLockList[i]),
                      trailing: IconButton(
                        tooltip: t.delete,
                        icon: const Icon(Icons.delete_outline),
                        onPressed: busy
                            ? null
                            : () {
                                setState(() {
                                  _plmnLockList.removeAt(i);
                                });
                              },
                      ),
                    ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: busy
                      ? null
                      : () {
                          context.read<RadioBloc>().add(
                            PlmnLockApplied(
                              enabled: _plmnLockOn,
                              entries: List<String>.from(_plmnLockList),
                            ),
                          );
                        },
                  icon: const Icon(Icons.save_outlined),
                  label: Text(busy ? t.loading : t.applySettings),
                ),
              ],
            ),
          ),
        ];
      default:
        return const <Widget>[];
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<RadioBloc, RadioState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'mode_updated') {
          context.showSnackBar(message: t.networkModeUpdated);
          _seeded = false;
        }
        if (state.successMessage == 'band_updated') {
          context.showSnackBar(message: t.bandLockUpdated);
          _seeded = false;
        }
        if (state.successMessage == 'cell_lock_updated') {
          context.showSnackBar(message: t.cellLockUpdated);
          _seeded = false;
        }
        if (state.successMessage == 'scan_requested' &&
            state.scanResult != null) {
          context.showSnackBar(message: t.cellScanRequested);
          UiHelpers.showJsonDialog(
            context,
            title: t.scanResult,
            data: state.scanResult!,
          );
          _seeded = false;
        }
        if (state.successMessage == 'plmn_scanned') {
          context.showSnackBar(message: t.plmnScanned);
        }
        if (state.successMessage == 'plmn_lock_updated') {
          context.showSnackBar(message: t.plmnLockUpdated);
          _seeded = false;
        }
        if (state.successMessage == 'sim_pin_done') {
          context.showSnackBar(message: t.simPinDone);
          _seeded = false;
        }
        if (state.successMessage == 'unlock_done') {
          context.showSnackBar(message: t.unlockDone);
          _seeded = false;
        }
        if (state.successMessage == 'rescan_done') {
          context.showSnackBar(message: t.rescanDone);
        }
        if (state.successMessage == 'operator_selected' &&
            state.operatorResult != null) {
          context.showSnackBar(message: t.operatorSelected);
          UiHelpers.showJsonDialog(
            context,
            title: t.operator,
            data: state.operatorResult!,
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
            context.read<RadioBloc>().add(const RadioRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: _childrenFor(widget.screenId, context, state, t, busy),
          ),
        );
      },
    );
  }
}
