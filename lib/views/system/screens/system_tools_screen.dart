import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/remote_capture.dart';

class SystemToolsScreen extends StatefulWidget {
  const SystemToolsScreen({super.key});

  @override
  State<SystemToolsScreen> createState() {
    return _SystemToolsScreenState();
  }
}

class _SystemToolsScreenState extends State<SystemToolsScreen> {
  final TextEditingController _pingHostController = TextEditingController();
  final TextEditingController _pingTimesController = TextEditingController(
    text: '20',
  );
  bool _pingCycle = false;
  final TextEditingController _traceHostController = TextEditingController();
  final TextEditingController _tracePortController = TextEditingController(
    text: '-1',
  );
  final TextEditingController _tcpdumpIfaceController = TextEditingController();
  bool _remoteCapOn = false;
  final TextEditingController _remoteCapPortController =
      TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _pingHostController.dispose();
    _pingTimesController.dispose();
    _traceHostController.dispose();
    _tracePortController.dispose();
    _tcpdumpIfaceController.dispose();
    _remoteCapPortController.dispose();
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

  String _rawStrData(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  String _txtRaw(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  bool _isOn(dynamic value) {
    if (value == true) {
      return true;
    }
    final text = _txtRaw(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  bool _isMetaKey(String key) {
    return key == 'success' || key == 'cmd' || key == 'message';
  }

  Map<String, dynamic> _withoutMeta(Map<String, dynamic> data) {
    final result = <String, dynamic>{};
    for (final entry in data.entries) {
      if (_isMetaKey(entry.key)) {
        continue;
      }
      result[entry.key] = entry.value;
    }
    return result;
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

  Widget _resultBox(String text) {
    return Container(
      width: double.infinity,
      height: 180,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest
            .withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        child: SelectableText(
          text.isEmpty ? '-' : text,
          style: const TextStyle(fontFamily: 'monospace', fontSize: 11),
        ),
      ),
    );
  }

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }
    _remoteCapOn = _isOn(state.remoteCapture.rpcapdEnable);
    _remoteCapPortController.text = _rawStrData(state.remoteCapture.rpcapdPort);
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
                title: t.networkTools,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      t.pingTool,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    _textField(_pingHostController, t.pingHost, enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(
                      _pingTimesController,
                      t.pingTimes,
                      enabled: !busy && !_pingCycle,
                    ),
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      title: Text(t.pingCycle),
                      value: _pingCycle,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _pingCycle = value ?? false;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    PingRunRequested(
                                      url: _pingHostController.text.trim(),
                                      times: _pingTimesController.text.trim(),
                                      cycle: _pingCycle,
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.play_arrow),
                          label: Text(t.runTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const PingStopRequested(),
                                  );
                                },
                          child: Text(t.stopTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const PingResultCleared(),
                                  );
                                },
                          child: Text(t.clearResult),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _resultBox(state.pingResult),
                    const Divider(height: 24),
                    Text(
                      t.traceTool,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    _textField(
                      _traceHostController,
                      t.pingHost,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(_tracePortController, 'port', enabled: !busy),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    TraceRunRequested(
                                      url: _traceHostController.text.trim(),
                                      port: _tracePortController.text.trim(),
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.play_arrow),
                          label: Text(t.runTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const TraceStopRequested(),
                                  );
                                },
                          child: Text(t.stopTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const TraceResultCleared(),
                                  );
                                },
                          child: Text(t.clearResult),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _resultBox(state.traceResult),
                    const Divider(height: 24),
                    Text(
                      t.tcpdumpTool,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    _textField(
                      _tcpdumpIfaceController,
                      'interface',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.icon(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    TcpdumpStartRequested(
                                      _tcpdumpIfaceController.text.trim(),
                                    ),
                                  );
                                },
                          icon: const Icon(Icons.play_arrow),
                          label: Text(t.runTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    const TcpdumpStopRequested(),
                                  );
                                },
                          child: Text(t.stopTool),
                        ),
                        OutlinedButton(
                          onPressed: busy
                              ? null
                              : () {
                                  context.read<SystemBloc>().add(
                                    TcpdumpStatusRequested(
                                      _tcpdumpIfaceController.text.trim(),
                                    ),
                                  );
                                },
                          child: Text(t.getStatus),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    InfoRow(
                      label: t.getStatus,
                      value: _txt(state.tcpdumpStatus),
                    ),
                    const Divider(height: 24),
                    Text(
                      t.remoteCapture,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.remoteCapture),
                      value: _remoteCapOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _remoteCapOn = value;
                              });
                            },
                    ),
                    _textField(
                      _remoteCapPortController,
                      'rpcapd_port',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              if (_remoteCapOn) {
                                final port = int.tryParse(
                                  _remoteCapPortController.text.trim(),
                                );
                                if (port == null || port < 1 || port > 65535) {
                                  context.showError(message: t.invalidNumber);
                                  return;
                                }
                              }
                              final data = _withoutMeta(
                                state.remoteCapture.toJson(),
                              );
                              data['rpcapd_enable'] = _remoteCapOn ? '1' : '0';
                              data['rpcapd_port'] = _remoteCapPortController
                                  .text
                                  .trim();
                              context.read<SystemBloc>().add(
                                RemoteCaptureApplied(
                                  RemoteCapture.fromJson(data),
                                ),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.selfCheck,
                trailing: IconButton(
                  tooltip: t.refreshData,
                  icon: const Icon(Icons.refresh),
                  onPressed: busy
                      ? null
                      : () {
                          context.read<SystemBloc>().add(
                            const SystemRefreshed(),
                          );
                        },
                ),
                child: state.selfCheck.isEmpty
                    ? Text(t.noData)
                    : Column(
                        children: [
                          for (final item in state.selfCheck.items)
                            InfoRow(
                              label: item.key,
                              value: item.abnormal == null
                                  ? _txt(item.value)
                                  : item.abnormal == true
                                  ? t.abnormal
                                  : t.normal,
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
