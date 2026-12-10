import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class WifiPowerScreen extends StatefulWidget {
  const WifiPowerScreen({super.key});

  @override
  State<WifiPowerScreen> createState() {
    return _WifiPowerScreenState();
  }
}

class _WifiPowerScreenState extends State<WifiPowerScreen> {
  static const List<String> _options = <String>['15', '50', '100'];

  String _selected = '100';
  bool _seeded = false;

  String _txt(String? value) {
    final text = (value ?? '').trim();
    return text.isEmpty ? '-' : text;
  }

  void _seedFromState(WifiState state) {
    if (_seeded || state.loading) {
      return;
    }
    final power = (state.wifiPower.txPower ?? '').trim();
    if (_options.contains(power)) {
      _selected = power;
    }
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
        if (state.successMessage == 'power_updated') {
          context.showSnackBar(message: t.powerUpdated);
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
            context.read<WifiBloc>().add(const WifiRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              SectionCard(
                title: t.wifiPowerTitle,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    InfoRow(
                      label: '${t.wifi24g} ${t.txPower}',
                      value: _txt(state.wifiPower.txPower),
                    ),
                    InfoRow(
                      label: '${t.wifi5g} ${t.txPower}',
                      value: _txt(state.wifiPower.txPower5g),
                    ),
                    const SizedBox(height: 12),
                    RadioGroup<String>(
                      groupValue: _selected,
                      onChanged: (value) {
                        if (busy) {
                          return;
                        }
                        setState(() {
                          _selected = value ?? _selected;
                        });
                      },
                      child: Column(
                        children: <Widget>[
                          for (final option in _options)
                            RadioListTile<String>(
                              contentPadding: EdgeInsets.zero,
                              title: Text('$option%'),
                              value: option,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<WifiBloc>().add(
                                PowerApplied(_selected),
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
