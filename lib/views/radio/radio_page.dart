import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/radio_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class RadioPage extends StatelessWidget {
  const RadioPage({super.key, required this.client});

  final BaseHttpClient client;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RadioBloc>(
      create: (context) {
        return RadioBloc(radioApi: RadioApi(client))..add(const RadioStarted());
      },
      child: const _RadioView(),
    );
  }
}

class _RadioView extends StatefulWidget {
  const _RadioView();

  @override
  State<_RadioView> createState() {
    return _RadioViewState();
  }
}

class _RadioViewState extends State<_RadioView> {
  final TextEditingController _modeController = TextEditingController();
  final TextEditingController _band4Controller = TextEditingController();
  final TextEditingController _band5Controller = TextEditingController();
  final TextEditingController _cellFreqController = TextEditingController();
  final TextEditingController _cellPciController = TextEditingController();
  final TextEditingController _plmnController = TextEditingController();
  final TextEditingController _atController = TextEditingController(
    text: 'AT+COPS?',
  );
  bool _band4Enabled = false;
  bool _band5Enabled = false;
  bool _cellLockEnabled = false;
  bool _seeded = false;

  @override
  void dispose() {
    _modeController.dispose();
    _band4Controller.dispose();
    _band5Controller.dispose();
    _cellFreqController.dispose();
    _cellPciController.dispose();
    _plmnController.dispose();
    _atController.dispose();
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

  void _seedFromState(RadioState state) {
    if (_seeded || state.loading) {
      return;
    }
    _modeController.text = _txtRaw(state.mode['networkMode']);
    _band4Enabled = _txtRaw(state.band['band_4g_switch']) == '1';
    _band5Enabled = _txtRaw(state.band['band_5g_switch']) == '1';
    _band4Controller.text = _txtRaw(state.band['lock_band_4g']);
    _band5Controller.text = _txtRaw(state.band['lock_band_5g']);
    _cellLockEnabled = _txtRaw(state.cellLock['lte_lock_sw']) == '1';
    _cellFreqController.text = _txtRaw(state.cellLock['lte_lock_freq']);
    _cellPciController.text = _txtRaw(state.cellLock['lte_lock_pci']);
    _seeded = true;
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
        final atResult = state.atResultMap != null
            ? const JsonEncoder.withIndent('  ').convert(state.atResultMap)
            : state.atResult;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<RadioBloc>().add(const RadioRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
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
                      decoration: InputDecoration(
                        labelText: t.networkMode,
                        border: const OutlineInputBorder(),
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
                                  RadioModeApplied(_modeController.text.trim()),
                                );
                              },
                        child: Text(busy ? t.loading : t.applyMode),
                      ),
                    ),
                  ],
                ),
              ),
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
                      value: _txt(state.band['lock_band_4g']),
                    ),
                    InfoRow(
                      label: '${t.currentSettings} (5G)',
                      value: _txt(state.band['lock_band_5g']),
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
                    TextField(
                      controller: _band4Controller,
                      decoration: const InputDecoration(
                        labelText: 'lock4gBand (hex)',
                        border: OutlineInputBorder(),
                      ),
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
                    TextField(
                      controller: _band5Controller,
                      decoration: const InputDecoration(
                        labelText: 'lock5gBand (hex)',
                        border: OutlineInputBorder(),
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
                                  RadioBandLockApplied(<String, dynamic>{
                                    'band4gRadio': _band4Enabled ? '1' : '0',
                                    'lock4gBand': _band4Controller.text.trim(),
                                    'band5gRadio': _band5Enabled ? '1' : '0',
                                    'lock5gBand': _band5Controller.text.trim(),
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
                    InfoRow(
                      label: 'NR Info',
                      value: _txt(state.cells['nr_info']),
                    ),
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
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _cellPciController,
                      decoration: const InputDecoration(
                        labelText: 'lte_lock_pci (comma separated)',
                        border: OutlineInputBorder(),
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
                                    'lte_lock_pci': _cellPciController.text
                                        .trim(),
                                  }),
                                );
                              },
                        child: Text(busy ? t.loading : t.applyCellLock),
                      ),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.operatorAt,
                subtitle: t.operatorAtSubtitle,
                child: Column(
                  children: [
                    TextField(
                      controller: _plmnController,
                      decoration: const InputDecoration(
                        labelText: 'PLMN (e.g. 43220)',
                        border: OutlineInputBorder(),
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
                      decoration: InputDecoration(
                        labelText: t.atCommand,
                        border: const OutlineInputBorder(),
                      ),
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
                                  context.showError(
                                    message: t.atCommandRequired,
                                  );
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
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest
                            .withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: SelectableText(
                        atResult.isEmpty ? t.noData : atResult,
                      ),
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
