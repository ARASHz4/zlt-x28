import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class RadioPlmnScreen extends StatefulWidget {
  const RadioPlmnScreen({super.key});

  @override
  State<RadioPlmnScreen> createState() {
    return _RadioPlmnScreenState();
  }
}

class _RadioPlmnScreenState extends State<RadioPlmnScreen> {
  bool _plmnLockOn = false;
  List<String> _plmnLockList = <String>[];
  final TextEditingController _unlockCodeController = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _unlockCodeController.dispose();
    super.dispose();
  }

  String _txtRaw(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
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

  Future<void> _showPlmnDialog(BuildContext context, {int? editIndex}) async {
    final t = AppLocalizations.of(context)!;
    final controller = TextEditingController(
      text: editIndex == null ? '' : _plmnLockList[editIndex],
    );
    String? errorText;
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(editIndex == null ? t.addPlmn : t.edit),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    TextField(
                      controller: controller,
                      maxLength: 6,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: 'PLMN'),
                    ),
                    if (errorText != null) ...<Widget>[
                      const SizedBox(height: 8),
                      Text(
                        errorText!,
                        style: TextStyle(
                          color: Theme.of(context2).colorScheme.error,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    dialogContext.navigatorPop();
                  },
                  child: Text(t.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    final value = controller.text.trim();
                    String? error;
                    if (!RegExp(r'^\d{5,6}$').hasMatch(value)) {
                      error = t.plmnInvalid;
                    } else if (_plmnLockList.contains(value) &&
                        (editIndex == null ||
                            _plmnLockList[editIndex] != value)) {
                      error = t.plmnDuplicate;
                    } else if (editIndex == null &&
                        _plmnLockList.length >= 64) {
                      error = t.plmnListFull;
                    }
                    if (error != null) {
                      setDialogState(() {
                        errorText = error;
                      });
                      return;
                    }
                    dialogContext.navigatorPop(value);
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    controller.dispose();
    if (result == null || result.isEmpty || !mounted) {
      return;
    }
    setState(() {
      if (editIndex == null) {
        _plmnLockList.add(result);
      } else {
        _plmnLockList[editIndex] = result;
      }
    });
  }

  void _seedFromState(RadioState state) {
    if (_seeded || state.loading) {
      return;
    }
    _plmnLockOn = _txtRaw(state.plmnLock.lockPlmn) == '1';
    final lockListRaw = _txtRaw(state.plmnLock.lockPlmnList);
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

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<RadioBloc, RadioState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'plmn_scanned') {
          context.showSnackBar(message: t.plmnScanned);
        }
        if (state.successMessage == 'plmn_lock_updated') {
          context.showSnackBar(message: t.plmnLockUpdated);
        }
        if (state.successMessage == 'operator_selected') {
          context.showSnackBar(message: t.operatorSelected);
        }
        if (state.successMessage == 'rescan_done') {
          context.showSnackBar(message: t.rescanDone);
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
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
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
                          : () async {
                              final confirmed = await _confirmAction(
                                context,
                                t.plmnSearchConfirm,
                              );
                              if (confirmed && context.mounted) {
                                context.read<RadioBloc>().add(
                                  const PlmnScanRequested(),
                                );
                              }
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
                                '${entry.field2.isEmpty ? '' : '${entry.field2} - '}'
                                '${entry.plmn} - ${entry.ratLabel} - '
                                '${entry.status == '2'
                                    ? t.plmnCurrent
                                    : entry.status == '1'
                                    ? t.plmnAvailable
                                    : t.plmnUnavailable}',
                              ),
                              trailing: TextButton(
                                onPressed: busy || entry.status != '1'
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
                trailing: _plmnLockOn
                    ? TextButton.icon(
                        onPressed: busy
                            ? null
                            : () {
                                _showPlmnDialog(context);
                              },
                        icon: const Icon(Icons.add),
                        label: Text(t.addPlmn),
                      )
                    : null,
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
                    if (_plmnLockOn && _plmnLockList.isEmpty)
                      Text(t.noData)
                    else if (_plmnLockOn)
                      for (var i = 0; i < _plmnLockList.length; i++)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.lock_outline),
                          title: Text(_plmnLockList[i]),
                          trailing: Wrap(
                            spacing: 4,
                            children: <Widget>[
                              IconButton(
                                tooltip: t.edit,
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: busy
                                    ? null
                                    : () {
                                        _showPlmnDialog(context, editIndex: i);
                                      },
                              ),
                              IconButton(
                                tooltip: t.delete,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: busy
                                    ? null
                                    : () async {
                                        final confirmed = await _confirmAction(
                                          context,
                                          t.deleteMessageConfirm,
                                        );
                                        if (confirmed && context.mounted) {
                                          setState(() {
                                            _plmnLockList.removeAt(i);
                                          });
                                        }
                                      },
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              if (_plmnLockOn && _plmnLockList.isEmpty) {
                                context.showError(message: t.plmnListEmpty);
                                return;
                              }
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
            ],
          ),
        );
      },
    );
  }
}
