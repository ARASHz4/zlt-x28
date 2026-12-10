import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/mac_filter_config.dart';

class WifiMacFilterScreen extends StatefulWidget {
  const WifiMacFilterScreen({super.key});

  @override
  State<WifiMacFilterScreen> createState() {
    return _WifiMacFilterScreenState();
  }
}

class _WifiMacFilterScreenState extends State<WifiMacFilterScreen> {
  String _macMode24 = 'close';
  List<MacFilterEntry> _macList24 = <MacFilterEntry>[];
  String _macMode5g = 'close';
  List<MacFilterEntry> _macList5g = <MacFilterEntry>[];
  List<MacFilterEntry> _macTargetList = <MacFilterEntry>[];
  bool _seeded = false;

  @override
  void dispose() {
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

  String _rawStr(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  String _normalizeMac(String value) {
    final pairs = RegExp(r'[0-9a-fA-F]{2}').allMatches(value).map((m) {
      return m.group(0)!;
    }).toList();
    if (pairs.length != 6) {
      return '';
    }
    return pairs.join(':').toUpperCase();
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

  Future<void> _showMacDialog(
    BuildContext context, {
    MacFilterEntry? initial,
  }) async {
    final t = AppLocalizations.of(context)!;
    final macController = TextEditingController(text: _rawStr(initial?.mac));
    final remarksController = TextEditingController(
      text: _rawStr(initial?.remarks),
    );
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.macFilter),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _textField(macController, t.macAddress),
              const SizedBox(height: 12),
              _textField(remarksController, t.remarks),
            ],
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
                dialogContext.navigatorPop(<String, String>{
                  'mac': macController.text.trim(),
                  'remarks': remarksController.text.trim(),
                });
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    macController.dispose();
    remarksController.dispose();
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final mac = _normalizeMac(result['mac'] ?? '');
    if (mac.isEmpty) {
      context.showError(message: t.invalidMac);
      return;
    }
    final entry = MacFilterEntry(mac: mac, remarks: result['remarks'] ?? '');
    setState(() {
      if (initial == null) {
        _macTargetList.add(entry);
      } else {
        final index = _macTargetList.indexOf(initial);
        if (index >= 0) {
          _macTargetList[index] = entry;
        }
      }
    });
  }

  Widget _macFilterSection(
    BuildContext context, {
    required String title,
    required String mode,
    required List<MacFilterEntry> entries,
    required bool is24,
    required bool busy,
  }) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      trailing: TextButton.icon(
        onPressed: busy
            ? null
            : () {
                _macTargetList = entries;
                _showMacDialog(context);
              },
        icon: const Icon(Icons.add),
        label: Text(t.add),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String>(
            initialValue: mode,
            decoration: InputDecoration(labelText: t.macFilter),
            items: <DropdownMenuItem<String>>[
              DropdownMenuItem<String>(
                value: 'close',
                child: Text(t.macFilterClose),
              ),
              DropdownMenuItem<String>(
                value: 'allow',
                child: Text(t.macFilterAllow),
              ),
              DropdownMenuItem<String>(
                value: 'deny',
                child: Text(t.macFilterDeny),
              ),
            ],
            onChanged: busy
                ? null
                : (value) {
                    if (value == null) {
                      return;
                    }
                    setState(() {
                      if (is24) {
                        _macMode24 = value;
                      } else {
                        _macMode5g = value;
                      }
                    });
                  },
          ),
          const SizedBox(height: 8),
          if (entries.isEmpty)
            Text(t.noData)
          else
            for (var i = 0; i < entries.length; i++)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.badge_outlined),
                title: Text(_txt(entries[i].mac)),
                subtitle: Text(_rawStr(entries[i].remarks)),
                trailing: Wrap(
                  spacing: 4,
                  children: [
                    IconButton(
                      tooltip: t.edit,
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: busy
                          ? null
                          : () {
                              _macTargetList = entries;
                              _showMacDialog(context, initial: entries[i]);
                            },
                    ),
                    IconButton(
                      tooltip: t.delete,
                      icon: const Icon(Icons.delete_outline),
                      onPressed: busy
                          ? null
                          : () {
                              setState(() {
                                entries.removeAt(i);
                              });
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
                    context.read<WifiBloc>().add(
                      MacFilterApplied(
                        subcmd: is24 ? '1' : '0',
                        datas: <String, dynamic>{
                          'macfilter': is24 ? _macMode24 : _macMode5g,
                          'maclist': entries.map((entry) {
                            return entry.toJson();
                          }).toList(),
                        },
                      ),
                    );
                  },
            icon: const Icon(Icons.save_outlined),
            label: Text(busy ? t.loading : t.applySettings),
          ),
        ],
      ),
    );
  }

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    _macMode24 = _rawStr(state.macFilter24.macfilter).isEmpty
        ? 'close'
        : _rawStr(state.macFilter24.macfilter);
    _macList24 = List<MacFilterEntry>.from(state.macFilter24.maclist);
    _macMode5g = _rawStr(state.macFilter5g.macfilter).isEmpty
        ? 'close'
        : _rawStr(state.macFilter5g.macfilter);
    _macList5g = List<MacFilterEntry>.from(state.macFilter5g.maclist);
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
        if (state.successMessage == 'macfilter_updated') {
          context.showSnackBar(message: t.macFilterUpdated);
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
            padding: const EdgeInsets.all(16),
            children: [
              _macFilterSection(
                context,
                title: '${t.wifi24g} - ${t.macFilter}',
                mode: _macMode24,
                entries: _macList24,
                is24: true,
                busy: busy,
              ),
              _macFilterSection(
                context,
                title: '${t.wifi5g} - ${t.macFilter}',
                mode: _macMode5g,
                entries: _macList5g,
                is24: false,
                busy: busy,
              ),
            ],
          ),
        );
      },
    );
  }
}
