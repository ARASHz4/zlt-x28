import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';
import 'package:zlt_x28/utils/band_mask.dart';
import 'package:zlt_x28/models/cell_lock.dart';

class RadioLockScreen extends StatefulWidget {
  const RadioLockScreen({super.key});

  @override
  State<RadioLockScreen> createState() {
    return _RadioLockScreenState();
  }
}

class _RadioLockScreenState extends State<RadioLockScreen> {
  bool _band4Enabled = false;
  bool _band5Enabled = false;
  Set<int> _band4Selected = <int>{};
  Set<int> _band5Selected = <int>{};
  Set<int> _band4Support = <int>{};
  Set<int> _band5Support = <int>{};
  bool _cellLockEnabled = false;
  final TextEditingController _cellFreqController = TextEditingController();
  final TextEditingController _cellPciController = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _cellFreqController.dispose();
    _cellPciController.dispose();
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
    _band4Enabled = _txtRaw(state.band.band4gSwitch) == '1';
    _band5Enabled = _txtRaw(state.band.band5gSwitch) == '1';
    _band4Support = bandIndexesFromMask(_txtRaw(state.band.allBand4g));
    _band5Support = bandIndexesFromMask(_txtRaw(state.band.allBand5g));
    _band4Selected = bandIndexesFromMask(
      _txtRaw(state.band.band4gMask).isNotEmpty
          ? _txtRaw(state.band.band4gMask)
          : _txtRaw(state.band.lockBand4g),
    );
    _band5Selected = bandIndexesFromMask(
      _txtRaw(state.band.band5gMask).isNotEmpty
          ? _txtRaw(state.band.band5gMask)
          : _txtRaw(state.band.lockBand5g),
    );
    _cellLockEnabled = _txtRaw(state.cellLock.lteLockSw) == '1';
    _cellFreqController.text = _txtRaw(state.cellLock.lteLockFreq);
    _cellPciController.text = _txtRaw(state.cellLock.lteLockPci);
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<RadioBloc, RadioState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'band_updated') {
          context.showSnackBar(message: t.bandLockUpdated);
        }
        if (state.successMessage == 'cell_lock_updated') {
          context.showSnackBar(message: t.cellLockUpdated);
        }
        if (state.successMessage == 'scan_requested' &&
            state.scanResult != null) {
          context.showSnackBar(message: t.cellScanRequested);
          UiHelpers.showJsonDialog(
            context,
            title: t.scanResult,
            data: state.scanResult!.toJson(),
          );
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

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<RadioBloc>().add(const RadioRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.bandLock,
                subtitle: t.bandLockSubtitle,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.bandLock,
                      data: state.band.toJson(),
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
                                  context.showError(
                                    message: t.selectBandRequired,
                                  );
                                  return;
                                }
                                context.read<RadioBloc>().add(
                                  RadioBandLockApplied(
                                    band4gEnabled: _band4Enabled,
                                    lock4gBand: bandMaskFromIndexes(
                                      _band4Selected,
                                      preserveHex:
                                          _txtRaw(state.band.band4gMask)
                                              .isNotEmpty
                                          ? _txtRaw(state.band.band4gMask)
                                          : _txtRaw(state.band.lockBand4g),
                                      supportHex: _txtRaw(state.band.allBand4g),
                                    ),
                                    band5gEnabled: _band5Enabled,
                                    lock5gBand: bandMaskFromIndexes(
                                      _band5Selected,
                                      preserveHex:
                                          _txtRaw(state.band.band5gMask)
                                              .isNotEmpty
                                          ? _txtRaw(state.band.band5gMask)
                                          : _txtRaw(state.band.lockBand5g),
                                      supportHex: _txtRaw(state.band.allBand5g),
                                    ),
                                  ),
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
                      data: state.cells.toJson(),
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: t.currentSettings,
                      value:
                          'sw=${_txt(state.cellLock.lteLockSw)} freq=${_txt(state.cellLock.lteLockFreq)} pci=${_txt(state.cellLock.lteLockPci)}',
                    ),
                    const SizedBox(height: 8),
                    InfoRow(
                      label: 'LTE Info',
                      value: _txt(state.cells.lteInfo),
                    ),
                    InfoRow(label: 'NR Info', value: _txt(state.cells.nrInfo)),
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
                                  RadioCellLockApplied(
                                    CellLock(
                                      lteLockSw: _cellLockEnabled ? '1' : '0',
                                      lteLockFreq: _cellFreqController.text
                                          .trim(),
                                      lteLockPci: _cellPciController.text
                                          .trim(),
                                    ),
                                  ),
                                );
                              },
                        child: Text(busy ? t.loading : t.applyCellLock),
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
