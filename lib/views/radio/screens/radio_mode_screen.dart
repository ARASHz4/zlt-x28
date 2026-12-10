import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class _ModeOption {
  const _ModeOption(this.value, this.labelKey, this.hideKey);

  final String value;
  final String labelKey;
  final String hideKey;
}

class RadioModeScreen extends StatefulWidget {
  const RadioModeScreen({super.key});

  @override
  State<RadioModeScreen> createState() {
    return _RadioModeScreenState();
  }
}

class _RadioModeScreenState extends State<RadioModeScreen> {
  String _selected = '1C';
  bool _seeded = false;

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

  String _labelFor(AppLocalizations t, String key) {
    if (key == '1') {
      return t.netMode2g;
    }
    if (key == '2') {
      return t.netMode3g;
    }
    if (key == '3') {
      return t.netMode3g2g;
    }
    if (key == '4') {
      return t.netMode4g;
    }
    if (key == '40') {
      return t.netMode4gTdd;
    }
    if (key == '20') {
      return t.netMode4gFdd;
    }
    if (key == '6') {
      return t.netMode4g3g;
    }
    if (key == '7') {
      return t.netMode4g3g2g;
    }
    if (key == 'C') {
      return t.netMode5gNsa;
    }
    if (key == '10') {
      return t.netMode5gSa;
    }
    if (key == '1C') {
      return t.netMode5gSaNsa4g;
    }
    if (key == 'E') {
      return t.netMode5gNsa4g3g;
    }
    if (key == 'F') {
      return t.netMode5gNsa4g3g2g;
    }
    if (key == '1E') {
      return t.netMode5gSaNsa4g3g;
    }
    if (key == '1F') {
      return t.netMode5gSaNsa4g3g2g;
    }
    return key;
  }

  // Mirrors the web panel networkSet page: display_mode is a hex support
  // mask; bits 1/2 of the expanded mask gate the TDD/FDD entries and are
  // then cleared before looking up the allowed value groups. The largest
  // supported value is labelled Auto.
  List<_ModeOption> _optionsFor(AppLocalizations t, String? displayMode) {
    var support = _txtRaw(displayMode).toUpperCase();
    if (support.isEmpty) {
      support = '1C';
    }
    var showTdd = false;
    var showFdd = false;
    if (support.length > 1) {
      final bits = <String>[];
      for (final unit in support.codeUnits) {
        final digit = int.tryParse(String.fromCharCode(unit), radix: 16);
        if (digit == null) {
          continue;
        }
        bits.add(digit.toRadixString(2).padLeft(4, '0'));
      }
      final flat = bits.join().split('');
      if (flat.length > 2) {
        showTdd = flat[1] == '1';
        showFdd = flat[2] == '1';
        flat[1] = '0';
        flat[2] = '0';
        final value = int.tryParse(flat.join(), radix: 2);
        support = (value ?? 0).toRadixString(16).toUpperCase();
      }
    }
    final groups = <String, List<String>>{
      '3': <String>['1', '2', '3'],
      '6': <String>['2', '4', '6'],
      '7': <String>['1', '2', '3', '4', '7'],
      'C': <String>['4', 'C'],
      '1C': <String>['4', 'C', '10', '1C'],
      'E': <String>['2', '4', '6', 'C', 'E'],
      '1E': <String>['2', '4', '6', 'C', '10', '1C', '1E'],
      'F': <String>['4', '7', 'C', 'F'],
      '1F': <String>['4', '7', 'C', '10', '1C', '1F'],
    };
    final allowed = groups[support] ?? groups['1C']!;
    var autoValue = '';
    var autoNumber = -1;
    for (final value in allowed) {
      final number = int.tryParse(value, radix: 16) ?? -1;
      if (number > autoNumber) {
        autoNumber = number;
        autoValue = value;
      }
    }
    final base = <_ModeOption>[
      const _ModeOption('1', '1', '1'),
      const _ModeOption('2', '2', '2'),
      const _ModeOption('3', '3', '3'),
      const _ModeOption('4', '4', '4'),
      _ModeOption('40', '40', showTdd ? 'TDD' : ''),
      _ModeOption('20', '20', showFdd ? 'FDD' : ''),
      const _ModeOption('6', '6', '6'),
      const _ModeOption('7', '7', '7'),
      const _ModeOption('C', 'C', 'C'),
      const _ModeOption('10', '10', '10'),
      const _ModeOption('1C', '1C', '1C'),
      const _ModeOption('E', 'E', 'E'),
      const _ModeOption('F', 'F', 'F'),
      const _ModeOption('1E', '1E', '1E'),
      const _ModeOption('1F', '1F', '1F'),
    ];
    final result = <_ModeOption>[];
    for (final option in base) {
      final visible =
          option.hideKey == 'TDD' ||
          option.hideKey == 'FDD' ||
          allowed.contains(option.hideKey);
      if (!visible) {
        continue;
      }
      final label = option.value == autoValue
          ? t.autoMode
          : _labelFor(t, option.labelKey);
      result.add(_ModeOption(option.value, label, option.hideKey));
    }
    return result;
  }

  void _seedFromState(RadioState state) {
    if (_seeded || state.loading) {
      return;
    }
    final current = _txtRaw(state.mode.networkMode).toUpperCase();
    _selected = current.isEmpty ? '1C' : current;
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
        if (state.successMessage == 'mode_updated') {
          context.showSnackBar(message: t.networkModeUpdated);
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
        final options = _optionsFor(t, state.mode.displayMode);
        final values = options.map((option) {
          return option.value;
        }).toList();
        if (!values.contains(_selected) && _selected.isNotEmpty) {
          options.add(_ModeOption(_selected, _selected, _selected));
        }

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
                title: t.networkMode,
                subtitle: t.networkModeSubtitle,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: t.currentSettings,
                      value: _txt(state.mode.networkMode),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      key: ValueKey<String>(_selected),
                      initialValue: _selected,
                      decoration: InputDecoration(labelText: t.networkMode),
                      items: options.map((option) {
                        return DropdownMenuItem<String>(
                          value: option.value,
                          child: Text(option.labelKey),
                        );
                      }).toList(),
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _selected = value;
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
                                context.read<RadioBloc>().add(
                                  RadioModeApplied(_selected),
                                );
                              },
                        child: Text(busy ? t.loading : t.applyMode),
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
