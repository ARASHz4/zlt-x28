import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/cell_lock_5g.dart';
import 'package:zlt_x28/models/phy_cell_entry.dart';
import 'package:zlt_x28/models/scanned_cell.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class RadioCellLockScreen extends StatefulWidget {
  const RadioCellLockScreen({super.key});

  @override
  State<RadioCellLockScreen> createState() {
    return _RadioCellLockScreenState();
  }
}

class _RadioCellLockScreenState extends State<RadioCellLockScreen> {
  bool _lock4gSpecific = false;
  bool _lock5gSpecific = false;
  List<PhyCellEntry> _list4g = <PhyCellEntry>[];
  List<PhyCellEntry> _list5g = <PhyCellEntry>[];
  bool _seeded = false;
  bool _scanInProgress = false;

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

  List<String> _splitCsv(String? value) {
    final text = _txtRaw(value);
    if (text.isEmpty) {
      return <String>[];
    }
    return text.split(',').map((part) {
      return part.trim();
    }).toList();
  }

  String _at(List<String> parts, int index) {
    if (index < parts.length) {
      return parts[index];
    }
    return '';
  }

  String _firstSegment(String? value) {
    final text = _txtRaw(value);
    if (text.isEmpty) {
      return '';
    }
    // The firmware reports current cells as a '+'-joined list; the panel
    // "Get" button uses the first (serving) entry.
    return text.split('+').first.trim();
  }

  String _lockedStatusText(AppLocalizations t, String? flag) {
    final value = _txtRaw(flag);
    if (value == '1') {
      return t.cellLocked;
    }
    if (value == '-1') {
      return t.cellLockFailed;
    }
    return t.cellUnlocked;
  }

  void _seedFromState(RadioState state) {
    if (_seeded || state.loading) {
      return;
    }
    final lock = state.phyCellLock;
    _lock4gSpecific = _txtRaw(lock.lteLockSw) == '1';
    _lock5gSpecific = _txtRaw(lock.nrLockSw) == '1';
    final freqs4g = _splitCsv(lock.lteLockFreq);
    final pcis4g = _splitCsv(lock.lteLockPci);
    final count4g = freqs4g.length > pcis4g.length
        ? freqs4g.length
        : pcis4g.length;
    _list4g = <PhyCellEntry>[];
    for (var i = 0; i < count4g; i++) {
      _list4g.add(PhyCellEntry(freq: _at(freqs4g, i), pci: _at(pcis4g, i)));
    }
    final freqs5g = _splitCsv(lock.nrLockFreq);
    final pcis5g = _splitCsv(lock.nrLockPci);
    final bands5g = _splitCsv(lock.nrLockCellBand);
    var count5g = freqs5g.length;
    if (pcis5g.length > count5g) {
      count5g = pcis5g.length;
    }
    if (bands5g.length > count5g) {
      count5g = bands5g.length;
    }
    _list5g = <PhyCellEntry>[];
    for (var i = 0; i < count5g; i++) {
      _list5g.add(
        PhyCellEntry(
          freq: _at(freqs5g, i),
          pci: _at(pcis5g, i),
          band: _at(bands5g, i),
        ),
      );
    }
    _seeded = true;
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.delete),
          content: Text(t.deleteConfirm),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              child: Text(t.delete),
            ),
          ],
        );
      },
    );
    return confirmed ?? false;
  }

  Future<void> _deleteEntry(
    BuildContext context, {
    required bool is5g,
    required int index,
  }) async {
    final confirmed = await _confirmDelete(context);
    if (!confirmed || !mounted) {
      return;
    }
    setState(() {
      if (is5g) {
        _list5g.removeAt(index);
      } else {
        _list4g.removeAt(index);
      }
    });
  }

  Future<void> _showEntryDialog(
    BuildContext context, {
    required bool is5g,
    required int? index,
  }) async {
    final t = AppLocalizations.of(context)!;
    final lock = context.read<RadioBloc>().state.phyCellLock;
    final currentList = is5g ? _list5g : _list4g;
    final existing = index == null ? null : currentList[index];
    final bandController = TextEditingController(text: existing?.band ?? '');
    final freqController = TextEditingController(text: existing?.freq ?? '');
    final pciController = TextEditingController(text: existing?.pci ?? '');
    String? errorText;

    String? validateEntry() {
      final band = bandController.text.trim();
      final freq = freqController.text.trim();
      final pci = pciController.text.trim();
      if (is5g) {
        if (band.isEmpty) {
          return t.requiredField;
        }
        if (!RegExp(r'^\d+$').hasMatch(band)) {
          return t.invalidNumber;
        }
        final bandValue = int.tryParse(band) ?? 0;
        if (bandValue < 1 || bandValue > 264) {
          return '${t.band}: 1 - 264';
        }
      }
      if (freq.isEmpty) {
        return t.requiredField;
      }
      if (!RegExp(r'^\d+$').hasMatch(freq)) {
        return t.invalidNumber;
      }
      final freqValue = int.tryParse(freq) ?? 0;
      if (is5g) {
        if (freqValue < 1 || freqValue > 2016666) {
          return '${t.freqPoint}: 1 - 2016666';
        }
      } else {
        if (freqValue < 1 || freqValue > 16777215) {
          return '${t.freqPoint}: 1 - 16777215';
        }
      }
      if (pci.isNotEmpty) {
        if (!RegExp(r'^\d+$').hasMatch(pci)) {
          return t.invalidNumber;
        }
        final pciValue = int.tryParse(pci) ?? 0;
        if (is5g) {
          if (pciValue < 1 || pciValue > 1008) {
            return '${t.phyCellId}: 1 - 1008';
          }
        } else {
          if (pciValue < 1 || pciValue > 512) {
            return '${t.phyCellId}: 1 - 512';
          }
        }
      }
      for (var i = 0; i < currentList.length; i++) {
        if (index != null && i == index) {
          continue;
        }
        final other = currentList[i];
        if (other.freq == freq && other.pci == pci) {
          if (!is5g || other.band == band) {
            return t.sameCellRecord;
          }
        }
      }
      return null;
    }

    final result = await showDialog<PhyCellEntry>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            Widget field({
              required TextEditingController controller,
              required String label,
              required String current,
            }) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: label,
                    suffixIcon: current.isEmpty
                        ? null
                        : TextButton(
                            onPressed: () {
                              controller.text = current;
                            },
                            child: Text(t.getCurrent),
                          ),
                  ),
                ),
              );
            }

            return AlertDialog(
              title: Text(is5g ? t.lockedStatus5g : t.lockedStatus4g),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    if (is5g)
                      field(
                        controller: bandController,
                        label: t.band,
                        current: _firstSegment(lock.currentBand5g),
                      ),
                    field(
                      controller: freqController,
                      label: t.freqPoint,
                      current: _firstSegment(is5g ? lock.freq5g : lock.freq),
                    ),
                    field(
                      controller: pciController,
                      label: t.phyCellId,
                      current: _firstSegment(is5g ? lock.pci5g : lock.pci),
                    ),
                    if (errorText != null)
                      Text(
                        errorText!,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop(null);
                  },
                  child: Text(t.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    final error = validateEntry();
                    if (error != null) {
                      setDialogState(() {
                        errorText = error;
                      });
                      return;
                    }
                    Navigator.of(dialogContext).pop(
                      PhyCellEntry(
                        freq: freqController.text.trim(),
                        pci: pciController.text.trim(),
                        band: bandController.text.trim(),
                      ),
                    );
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    bandController.dispose();
    freqController.dispose();
    pciController.dispose();
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    setState(() {
      final target = is5g ? _list5g : _list4g;
      if (index == null) {
        target.add(result);
      } else {
        target[index] = result;
      }
    });
  }

  void _addScanned4g(BuildContext context, ScannedCell cell) {
    final t = AppLocalizations.of(context)!;
    if (_list4g.length >= 6) {
      context.showError(message: t.cellListFull);
      return;
    }
    for (final entry in _list4g) {
      if (entry.freq == cell.earfcn && entry.pci == cell.pci) {
        context.showError(message: t.sameCellRecord);
        return;
      }
    }
    setState(() {
      _lock4gSpecific = true;
      _list4g.add(PhyCellEntry(freq: cell.earfcn, pci: cell.pci));
    });
  }

  void _addScanned5g(BuildContext context, ScannedCell cell) {
    final t = AppLocalizations.of(context)!;
    if (_list5g.length >= 6) {
      context.showError(message: t.cellListFull);
      return;
    }
    for (final entry in _list5g) {
      if (entry.freq == cell.earfcn && entry.pci == cell.pci) {
        context.showError(message: t.sameCellRecord);
        return;
      }
    }
    setState(() {
      _lock5gSpecific = true;
      _list5g.add(PhyCellEntry(freq: cell.earfcn, pci: cell.pci));
    });
  }

  void _save4g(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    if (_lock4gSpecific && _list4g.isEmpty) {
      context.showError(message: t.noData);
      return;
    }
    context.read<RadioBloc>().add(
      RadioCellLockApplied(
        CellLock(
          lteLockSw: _lock4gSpecific ? '1' : '0',
          lteLockFreq: _lock4gSpecific
              ? _list4g
                    .map((entry) {
                      return entry.freq;
                    })
                    .join(',')
              : '',
          lteLockPci: _lock4gSpecific
              ? _list4g
                    .map((entry) {
                      return entry.pci;
                    })
                    .join(',')
              : '',
        ),
      ),
    );
  }

  void _save5g(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    if (_lock5gSpecific && _list5g.isEmpty) {
      context.showError(message: t.noData);
      return;
    }
    context.read<RadioBloc>().add(
      RadioCellLock5gApplied(
        CellLock5g(
          nrLockSw: _lock5gSpecific ? '1' : '0',
          nrLockFreq: _lock5gSpecific
              ? _list5g
                    .map((entry) {
                      return entry.freq;
                    })
                    .join(',')
              : '',
          nrLockPci: _lock5gSpecific
              ? _list5g
                    .map((entry) {
                      return entry.pci;
                    })
                    .join(',')
              : '',
          nrLockCellBand: _lock5gSpecific
              ? _list5g
                    .map((entry) {
                      return entry.band;
                    })
                    .join(',')
              : '',
        ),
      ),
    );
  }

  Widget _lockModeSelector({
    required AppLocalizations t,
    required bool specific,
    required bool busy,
    required void Function(bool) onChanged,
  }) {
    return SegmentedButton<bool>(
      segments: <ButtonSegment<bool>>[
        ButtonSegment<bool>(
          value: false,
          icon: const Icon(Icons.lock_open_outlined),
          label: Text(t.phyCellUnlock),
        ),
        ButtonSegment<bool>(
          value: true,
          icon: const Icon(Icons.lock_outline),
          label: Text(t.lockSpecific),
        ),
      ],
      selected: <bool>{specific},
      onSelectionChanged: busy
          ? null
          : (selection) {
              onChanged(selection.first);
            },
    );
  }

  Widget _entryTile(
    BuildContext context,
    AppLocalizations t, {
    required bool is5g,
    required int index,
    required bool busy,
  }) {
    final entry = is5g ? _list5g[index] : _list4g[index];
    final title = is5g
        ? '${t.band} ${_txt(entry.band)} • ${t.freqPoint} ${_txt(entry.freq)} • PCI ${_txt(entry.pci)}'
        : '${t.freqPoint} ${_txt(entry.freq)} • PCI ${_txt(entry.pci)}';
    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconButton(
            tooltip: t.edit,
            icon: const Icon(Icons.edit_outlined),
            onPressed: busy
                ? null
                : () {
                    _showEntryDialog(context, is5g: is5g, index: index);
                  },
          ),
          IconButton(
            tooltip: t.delete,
            icon: const Icon(Icons.delete_outline),
            onPressed: busy
                ? null
                : () {
                    _deleteEntry(context, is5g: is5g, index: index);
                  },
          ),
        ],
      ),
    );
  }

  Widget _selectedList(
    BuildContext context,
    AppLocalizations t, {
    required bool is5g,
    required bool busy,
  }) {
    final list = is5g ? _list5g : _list4g;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                t.phyCellList,
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            OutlinedButton.icon(
              onPressed: busy || list.length >= 6
                  ? null
                  : () {
                      _showEntryDialog(context, is5g: is5g, index: null);
                    },
              icon: const Icon(Icons.add),
              label: Text(t.add),
            ),
          ],
        ),
        if (list.isEmpty)
          Text(t.noData)
        else
          for (var i = 0; i < list.length; i++)
            _entryTile(context, t, is5g: is5g, index: i, busy: busy),
      ],
    );
  }

  Widget _card4g(BuildContext context, RadioState state, bool busy) {
    final t = AppLocalizations.of(context)!;
    final lock = state.phyCellLock;
    return SectionCard(
      title: t.lockedStatus4g,
      subtitle: t.cellLockSubtitle,
      trailing: IconButton(
        icon: const Icon(Icons.code),
        onPressed: () {
          UiHelpers.showJsonDialog(
            context,
            title: t.lockedStatus4g,
            data: lock.toJson(),
          );
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          InfoRow(
            label: t.lockedStatus,
            value: _lockedStatusText(t, lock.lock4gFlag),
          ),
          InfoRow(
            label: '${t.currentSettings} (${t.freqPoint})',
            value: _txt(_firstSegment(lock.freq)),
          ),
          InfoRow(
            label: '${t.currentSettings} (PCI)',
            value: _txt(_firstSegment(lock.pci)),
          ),
          const SizedBox(height: 8),
          Text(t.lockTh, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          _lockModeSelector(
            t: t,
            specific: _lock4gSpecific,
            busy: busy,
            onChanged: (value) {
              setState(() {
                _lock4gSpecific = value;
              });
            },
          ),
          if (_lock4gSpecific) ...<Widget>[
            const SizedBox(height: 12),
            _selectedList(context, t, is5g: false, busy: busy),
          ],
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: busy
                  ? null
                  : () {
                      _save4g(context);
                    },
              child: Text(busy ? t.loading : t.applyCellLock),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card5g(BuildContext context, RadioState state, bool busy) {
    final t = AppLocalizations.of(context)!;
    final lock = state.phyCellLock;
    return SectionCard(
      title: t.lockedStatus5g,
      subtitle: t.cellLockSubtitle,
      trailing: IconButton(
        icon: const Icon(Icons.code),
        onPressed: () {
          UiHelpers.showJsonDialog(
            context,
            title: t.lockedStatus5g,
            data: lock.toJson(),
          );
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          InfoRow(
            label: t.lockedStatus,
            value: _lockedStatusText(t, lock.lock5gFlag),
          ),
          InfoRow(
            label: '${t.currentSettings} (${t.band})',
            value: _txt(_firstSegment(lock.currentBand5g)),
          ),
          InfoRow(
            label: '${t.currentSettings} (${t.freqPoint})',
            value: _txt(_firstSegment(lock.freq5g)),
          ),
          InfoRow(
            label: '${t.currentSettings} (PCI)',
            value: _txt(_firstSegment(lock.pci5g)),
          ),
          const SizedBox(height: 8),
          Text(t.lockTh, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          _lockModeSelector(
            t: t,
            specific: _lock5gSpecific,
            busy: busy,
            onChanged: (value) {
              setState(() {
                _lock5gSpecific = value;
              });
            },
          ),
          if (_lock5gSpecific) ...<Widget>[
            const SizedBox(height: 12),
            _selectedList(context, t, is5g: true, busy: busy),
          ],
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: busy
                  ? null
                  : () {
                      _save5g(context);
                    },
              child: Text(busy ? t.loading : t.applyCellLock),
            ),
          ),
        ],
      ),
    );
  }

  Widget _scanCard(BuildContext context, RadioState state, bool busy) {
    final t = AppLocalizations.of(context)!;
    final scan = state.scanResult;
    final cells4g = scan?.cells4g ?? const <ScannedCell>[];
    final cells5g = scan?.cells5g ?? const <ScannedCell>[];
    return SectionCard(
      title: t.scanNeighborCells,
      subtitle: t.cellLockSubtitle,
      trailing: IconButton(
        icon: const Icon(Icons.code),
        onPressed: scan == null
            ? null
            : () {
                UiHelpers.showJsonDialog(
                  context,
                  title: t.scanResult,
                  data: scan.toJson(),
                );
              },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          OutlinedButton.icon(
            onPressed: busy
                ? null
                : () {
                    setState(() {
                      _scanInProgress = true;
                    });
                    context.read<RadioBloc>().add(const RadioScanRequested());
                  },
            icon: const Icon(Icons.radar),
            label: Text(t.scanNeighborhood),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: busy
                ? null
                : () {
                    setState(() {
                      _scanInProgress = true;
                    });
                    context.read<RadioBloc>().add(
                      const RadioScanRequested(scanAll: true),
                    );
                  },
            icon: const Icon(Icons.wifi_find_outlined),
            label: Text(t.scanAllCells),
          ),
          if (_scanInProgress) ...<Widget>[
            const SizedBox(height: 12),
            const LinearProgressIndicator(),
          ],
          if (scan != null) ...<Widget>[
            const SizedBox(height: 12),
            Text(t.scanResult, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Text('4G', style: Theme.of(context).textTheme.titleSmall),
            if (cells4g.isEmpty)
              Text(t.noCellData)
            else
              for (final cell in cells4g)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    'PCI ${_txt(cell.pci)} • RSRP ${_txt(cell.rsrp)} • EARFCN ${_txt(cell.earfcn)}',
                  ),
                  subtitle: Text('ECI ${_txt(cell.cellId)}'),
                  trailing: TextButton(
                    onPressed: busy
                        ? null
                        : () {
                            _addScanned4g(context, cell);
                          },
                    child: Text(t.add),
                  ),
                ),
            const SizedBox(height: 8),
            Text('5G', style: Theme.of(context).textTheme.titleSmall),
            if (cells5g.isEmpty)
              Text(t.noCellData)
            else
              for (final cell in cells5g)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    'PCI ${_txt(cell.pci)} • RSRP ${_txt(cell.rsrp)} • EARFCN ${_txt(cell.earfcn)}',
                  ),
                  subtitle: Text('NCI ${_txt(cell.cellId)}'),
                  trailing: TextButton(
                    onPressed: busy
                        ? null
                        : () {
                            _addScanned5g(context, cell);
                          },
                    child: Text(t.add),
                  ),
                ),
            if (cells5g.isNotEmpty) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                t.scan5gBandHint,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _neighborCard(BuildContext context, RadioState state) {
    final t = AppLocalizations.of(context)!;
    final cells = state.cells;
    final is3g = (cells.networkTypeStr ?? '').contains('3G');
    return SectionCard(
      title: t.neighborCells,
      trailing: IconButton(
        icon: const Icon(Icons.code),
        onPressed: () {
          UiHelpers.showJsonDialog(
            context,
            title: t.neighborCells,
            data: cells.toJson(),
          );
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (is3g) ...<Widget>[
            Text('WCDMA Info', style: Theme.of(context).textTheme.titleSmall),
            if (cells.wcdmaCells.isEmpty)
              Text(t.noData)
            else
              for (final cell in cells.wcdmaCells)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    'UARFCN ${_txt(cell.uarfcn)} • PSC ${_txt(cell.psc)}',
                  ),
                  subtitle: Text(
                    'RSCP ${_txt(cell.rscp)} • EcIo ${_txt(cell.ecio)}',
                  ),
                ),
          ] else ...<Widget>[
            Text('LTE Info', style: Theme.of(context).textTheme.titleSmall),
            if (cells.lteCells.isEmpty)
              Text(t.noData)
            else
              for (final cell in cells.lteCells)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    'EARFCN ${_txt(cell.arfcn)} • PCI ${_txt(cell.pci)} • RSRP ${_txt(cell.rsrp)}',
                  ),
                  subtitle: Text(
                    'RSRQ ${_txt(cell.rsrq)} • SINR ${_txt(cell.sinr)}',
                  ),
                ),
            const SizedBox(height: 8),
            Text('NR Info', style: Theme.of(context).textTheme.titleSmall),
            if (cells.nrCells.isEmpty)
              Text(t.noData)
            else
              for (final cell in cells.nrCells)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(
                    'EARFCN ${_txt(cell.arfcn)} • PCI ${_txt(cell.pci)} • RSRP ${_txt(cell.rsrp)}',
                  ),
                  subtitle: Text(
                    'RSRQ ${_txt(cell.rsrq)} • SINR ${_txt(cell.sinr)}',
                  ),
                ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<RadioBloc, RadioState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
          if (_scanInProgress) {
            setState(() {
              _scanInProgress = false;
            });
          }
        }
        if (state.successMessage == 'cell_lock_updated') {
          context.showSnackBar(message: t.cellLockUpdated);
          _seeded = false;
        } else if (state.successMessage == 'scan_requested') {
          context.showSnackBar(message: t.cellScanRequested);
          if (_scanInProgress) {
            setState(() {
              _scanInProgress = false;
            });
          }
        } else if (!state.loading) {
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
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              _card4g(context, state, busy),
              _card5g(context, state, busy),
              _scanCard(context, state, busy),
              _neighborCard(context, state),
            ],
          ),
        );
      },
    );
  }
}
