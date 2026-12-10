import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/log_info.dart';

class SystemLogsScreen extends StatefulWidget {
  const SystemLogsScreen({super.key});

  @override
  State<SystemLogsScreen> createState() {
    return _SystemLogsScreenState();
  }
}

class _SystemLogsScreenState extends State<SystemLogsScreen> {
  final Map<String, Map<String, TextEditingController>> _genControllers =
      <String, Map<String, TextEditingController>>{};
  final TextEditingController _logSizeController = TextEditingController();
  String _logGrade = '0';
  bool _seeded = false;

  @override
  void dispose() {
    _disposeGenControllers();
    _logSizeController.dispose();
    super.dispose();
  }

  void _disposeGenControllers() {
    for (final section in _genControllers.values) {
      for (final controller in section.values) {
        controller.dispose();
      }
    }
    _genControllers.clear();
  }

  String _rawStrData(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(labelText: label),
    );
  }

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }
    _disposeGenControllers();
    _logGrade = _rawStrData(state.logInfo.logGrade).isEmpty
        ? '0'
        : _rawStrData(state.logInfo.logGrade);
    final logSizeRaw = int.tryParse(_rawStrData(state.logInfo.logSize)) ?? 0;
    _logSizeController.text = (logSizeRaw / 1000).toString();
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<SystemBloc, SystemState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'saved') {
          context.showSnackBar(message: t.saved);
          _seeded = false;
        }
        if (state.successMessage == 'exported' && state.exportPath != null) {
          context.showSnackBar(message: '${t.exportedTo}: ${state.exportPath}');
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
            context.read<SystemBloc>().add(const SystemRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.systemLog,
                trailing: Wrap(
                  spacing: 4,
                  children: <Widget>[
                    IconButton(
                      tooltip: t.clearLog,
                      icon: const Icon(Icons.delete_sweep_outlined),
                      onPressed: busy
                          ? null
                          : () async {
                              final confirmed = await showDialog<bool>(
                                context: context,
                                builder: (dialogContext) {
                                  return AlertDialog(
                                    title: Text(t.clearLog),
                                    content: Text(t.deleteMessageConfirm),
                                    actions: <Widget>[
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
                              if (confirmed == true && context.mounted) {
                                context.read<SystemBloc>().add(
                                  const SysLogClearRequested(),
                                );
                              }
                            },
                    ),
                    IconButton(
                      tooltip: t.refreshLog,
                      icon: const Icon(Icons.refresh),
                      onPressed: busy
                          ? null
                          : () {
                              context.read<SystemBloc>().add(
                                const SysLogRequested(),
                              );
                            },
                    ),
                  ],
                ),
                child: Container(
                  width: double.infinity,
                  height: 260,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SingleChildScrollView(
                    child: SelectableText(
                      state.sysLogText.isEmpty
                          ? t.noData
                          : state.sysLogText
                                .trimRight()
                                .split('\n')
                                .reversed
                                .join('\n'),
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11,
                      ),
                    ),
                  ),
                ),
              ),
              SectionCard(
                title: t.logSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      key: ValueKey<String>(_logGrade),
                      initialValue: _logGrade,
                      decoration: InputDecoration(labelText: t.logGrade),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '0',
                          child: Text(t.logGradeDefault),
                        ),
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text(t.logGradeError),
                        ),
                        DropdownMenuItem<String>(
                          value: '2',
                          child: Text(t.logGradeWarn),
                        ),
                        DropdownMenuItem<String>(
                          value: '3',
                          child: Text(t.logGradeDebug),
                        ),
                        DropdownMenuItem<String>(
                          value: '4',
                          child: Text(t.logGradeInfo),
                        ),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _logGrade = value;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    _textField(_logSizeController, t.logSizeKb, enabled: !busy),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final grade = _logGrade;
                              final kb =
                                  double.tryParse(
                                    _logSizeController.text.trim(),
                                  ) ??
                                  0;
                              context.read<SystemBloc>().add(
                                LogInfoApplied(
                                  LogInfo(
                                    logGrade: grade,
                                    logSize: (kb * 1000).toInt().toString(),
                                  ),
                                ),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        OutlinedButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const LogExportRequested(hwSecurity: false),
                                  );
                                },
                          icon: const Icon(Icons.download_outlined),
                          label: Text(t.exportLogFile),
                        ),
                        OutlinedButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const LogExportRequested(hwSecurity: true),
                                  );
                                },
                          icon: const Icon(Icons.download_outlined),
                          label: Text(t.exportHwLog),
                        ),
                      ],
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
