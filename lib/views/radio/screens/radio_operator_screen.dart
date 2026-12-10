import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class RadioOperatorScreen extends StatefulWidget {
  const RadioOperatorScreen({super.key});

  @override
  State<RadioOperatorScreen> createState() {
    return _RadioOperatorScreenState();
  }
}

class _RadioOperatorScreenState extends State<RadioOperatorScreen> {
  final TextEditingController _plmnController = TextEditingController();
  final TextEditingController _atController = TextEditingController(
    text: 'AT+COPS?',
  );
  bool _seeded = false;

  @override
  void dispose() {
    _plmnController.dispose();
    _atController.dispose();
    super.dispose();
  }

  void _seedFromState(RadioState state) {
    if (_seeded || state.loading) {
      return;
    }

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
        if (state.successMessage == 'operator_selected' &&
            state.operatorResult != null) {
          context.showSnackBar(message: t.operatorSelected);
          UiHelpers.showJsonDialog(
            context,
            title: t.operator,
            data: state.operatorResult!.toJson(),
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
            ? const JsonEncoder.withIndent('  ')
                  .convert(state.atResultMap!.toJson())
            : state.atResult;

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
                title: t.operatorAt,
                subtitle: t.operatorAtSubtitle,
                child: Column(
                  children: [
                    TextField(
                      controller: _plmnController,
                      decoration: const InputDecoration(
                        labelText: 'PLMN (e.g. 43220)',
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
                                if (!RegExp(r'^\d{5,6}$').hasMatch(plmn)) {
                                  context.showError(message: t.plmnInvalid);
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
                      decoration: InputDecoration(labelText: t.atCommand),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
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
                        const SizedBox(width: 8),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<RadioBloc>().add(
                                    const AtResultCleared(),
                                  );
                                },
                          child: Text(t.clear),
                        ),
                      ],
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
