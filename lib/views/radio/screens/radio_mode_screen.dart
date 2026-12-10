import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class RadioModeScreen extends StatefulWidget {
  const RadioModeScreen({super.key});

  @override
  State<RadioModeScreen> createState() {
    return _RadioModeScreenState();
  }
}

class _RadioModeScreenState extends State<RadioModeScreen> {
  final TextEditingController _modeController = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _modeController.dispose();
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
    _modeController.text = _txtRaw(state.mode.networkMode);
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
                title: t.networkMode,
                subtitle: t.networkModeSubtitle,
                child: Column(
                  children: [
                    InfoRow(
                      label: t.currentSettings,
                      value: _txt(state.mode.networkMode),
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
            ],
          ),
        );
      },
    );
  }
}
