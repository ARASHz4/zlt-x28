import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/system_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/advanced/bloc/advanced_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class AdvancedPage extends StatelessWidget {
  const AdvancedPage({super.key, required this.client});

  final BaseHttpClient client;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AdvancedBloc>(
      create: (context) {
        return AdvancedBloc(systemApi: SystemApi(client));
      },
      child: const _AdvancedView(),
    );
  }
}

class _AdvancedView extends StatefulWidget {
  const _AdvancedView();

  @override
  State<_AdvancedView> createState() {
    return _AdvancedViewState();
  }
}

class _AdvancedViewState extends State<_AdvancedView> {
  final TextEditingController _cmdController = TextEditingController(
    text: '113',
  );
  final TextEditingController _extraController = TextEditingController(
    text: '{}',
  );

  @override
  void dispose() {
    _cmdController.dispose();
    _extraController.dispose();
    super.dispose();
  }

  void _run(BuildContext context) {
    final cmd = int.tryParse(_cmdController.text.trim());
    if (cmd == null) {
      context.showError(message: 'Invalid cmd');
      return;
    }

    Map<String, dynamic> extra = <String, dynamic>{};
    final extraText = _extraController.text.trim();
    if (extraText.isNotEmpty) {
      try {
        final decoded = jsonDecode(extraText);
        if (decoded is Map<String, dynamic>) {
          extra = decoded;
        } else if (decoded is Map) {
          extra = Map<String, dynamic>.from(decoded);
        } else {
          context.showError(message: 'Extra JSON must be an object');
          return;
        }
      } catch (_) {
        context.showError(message: 'Invalid JSON');
        return;
      }
    }

    context.read<AdvancedBloc>().add(
      AdvancedCommandSent(cmd: cmd, extra: extra),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<AdvancedBloc, AdvancedState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
          context.showError(message: state.errorMessage!);
        }
      },
      builder: (context, state) {
        final resultText = state.result == null
            ? ''
            : UiHelpers.prettyJson(state.result!.toJson());
        return ListView(
          addAutomaticKeepAlives: false,
          padding: const EdgeInsets.all(16),
          children: [
            SectionCard(
              title: t.customCommand,
              subtitle: t.developerTools,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _cmdController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(labelText: t.commandId),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 140,
                        child: DropdownButtonFormField<String>(
                          initialValue: state.method,
                          decoration: InputDecoration(labelText: t.method),
                          items: const [
                            DropdownMenuItem<String>(
                              value: 'GET',
                              child: Text('GET'),
                            ),
                            DropdownMenuItem<String>(
                              value: 'POST',
                              child: Text('POST'),
                            ),
                          ],
                          onChanged: (value) {
                            if (value == null) {
                              return;
                            }
                            context.read<AdvancedBloc>().add(
                              AdvancedMethodChanged(value),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _extraController,
                    minLines: 4,
                    maxLines: 8,
                    decoration: InputDecoration(
                      labelText: t.extraJson,
                      hintText: '{"apnId":1}',
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: state.loading
                          ? null
                          : () {
                              _run(context);
                            },
                      icon: const Icon(Icons.play_arrow),
                      label: Text(state.loading ? t.loading : t.run),
                    ),
                  ),
                ],
              ),
            ),
            SectionCard(
              title: t.response,
              subtitle: t.rawJson,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SelectableText(
                  resultText.isEmpty ? t.noData : resultText,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
