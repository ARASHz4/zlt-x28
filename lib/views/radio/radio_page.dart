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
          context.showSnackBar(message: 'Network mode updated');
          _seeded = false;
        }
        if (state.successMessage == 'band_updated') {
          context.showSnackBar(message: 'Band lock updated');
          _seeded = false;
        }
        if (state.successMessage == 'cell_lock_updated') {
          context.showSnackBar(message: 'Cell lock updated');
          _seeded = false;
        }
        if (state.successMessage == 'scan_requested' &&
            state.scanResult != null) {
          context.showSnackBar(message: 'Cell scan requested');
          UiHelpers.showJsonDialog(
            context,
            title: 'Scan result',
            data: state.scanResult!,
          );
          _seeded = false;
        }
        if (state.successMessage == 'operator_selected' &&
            state.operatorResult != null) {
          context.showSnackBar(message: 'Operator selection command sent');
          UiHelpers.showJsonDialog(
            context,
            title: 'Operator',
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
                title: 'Radio Signal',
                subtitle: 'Live modem/radio details (cmd 205)',
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: 'Radio Signal',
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
                title: 'Network Mode',
                subtitle: 'Get/set mode (cmd 256). Example: 1C, 4, 40',
                child: Column(
                  children: [
                    InfoRow(
                      label: t.currentSettings,
                      value: _txt(state.mode['networkMode']),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _modeController,
                      decoration: const InputDecoration(
                        labelText: 'networkMode',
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
                                  RadioModeApplied(_modeController.text.trim()),
                                );
                              },
                        child: Text(busy ? t.loading : 'Apply Mode'),
                      ),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: 'Band Lock',
                subtitle: '4G/5G band mask lock (cmd 161). Hex mask format used by router.',
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: 'Band Lock',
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
                      title: const Text('4G Band Lock Enabled'),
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
                      title: const Text('5G Band Lock Enabled'),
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
                        child: Text(busy ? t.loading : 'Apply Band Lock'),
                      ),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: 'Cell Lock / Neighbor Cells',
                subtitle:
                    'Scan neighbors (cmd 282/342) and lock LTE cell (cmd 160)',
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: 'Neighbor Cells',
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
                        label: const Text('Scan Neighbor Cells'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('LTE Cell Lock Enabled'),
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
                        child: Text(busy ? t.loading : 'Apply Cell Lock'),
                      ),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: 'Operator / AT',
                subtitle:
                    'Manual operator select (cmd 228) and AT command (cmd 270)',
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
                                  context.showError(
                                    message: 'PLMN is required',
                                  );
                                  return;
                                }
                                context.read<RadioBloc>().add(
                                  RadioOperatorSelected(plmn),
                                );
                              },
                        child: const Text('Select Operator'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _atController,
                      decoration: const InputDecoration(
                        labelText: 'AT command',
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
                                final cmd = _atController.text.trim();
                                if (cmd.isEmpty) {
                                  context.showError(
                                    message: 'AT command is required',
                                  );
                                  return;
                                }
                                context.read<RadioBloc>().add(
                                  RadioAtCommandSent(cmd),
                                );
                              },
                        child: Text(busy ? t.loading : 'Run AT Command'),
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
