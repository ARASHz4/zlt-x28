import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';
import 'package:zlt_x28/models/cell_lock.dart';

class RadioCellLockScreen extends StatefulWidget {
  const RadioCellLockScreen({super.key});

  @override
  State<RadioCellLockScreen> createState() {
    return _RadioCellLockScreenState();
  }
}

class _RadioCellLockScreenState extends State<RadioCellLockScreen> {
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

  void _seedFromState(RadioState state) {
    if (_seeded || state.loading) {
      return;
    }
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
