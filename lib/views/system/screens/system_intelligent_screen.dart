import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/lights_out.dart';
import 'package:zlt_x28/models/wifi_schedule.dart';
import 'package:zlt_x28/models/restart_timer.dart';

class SystemIntelligentScreen extends StatefulWidget {
  const SystemIntelligentScreen({super.key});

  @override
  State<SystemIntelligentScreen> createState() {
    return _SystemIntelligentScreenState();
  }
}

class _SystemIntelligentScreenState extends State<SystemIntelligentScreen> {
  bool _lightsOn = false;
  final TextEditingController _lightsStartController = TextEditingController();
  final TextEditingController _lightsEndController = TextEditingController();
  bool _wifiSchedOn = false;
  final TextEditingController _wifiOnTimeController = TextEditingController();
  final TextEditingController _wifiOffTimeController = TextEditingController();
  bool _restartOn = false;
  final TextEditingController _restartTimeController = TextEditingController();
  final TextEditingController _restartWeekController = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _lightsStartController.dispose();
    _lightsEndController.dispose();
    _wifiOnTimeController.dispose();
    _wifiOffTimeController.dispose();
    _restartTimeController.dispose();
    _restartWeekController.dispose();
    super.dispose();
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

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }
    _lightsOn = _isOn(state.lightsOut.lightsOutSw);
    _lightsStartController.text =
        '${_rawStrData(state.lightsOut.lightsOutStartHour)}:${_rawStrData(state.lightsOut.lightsOutStartMin)}';
    _lightsEndController.text =
        '${_rawStrData(state.lightsOut.lightsOutEndHour)}:${_rawStrData(state.lightsOut.lightsOutEndMin)}';
    _wifiSchedOn = _isOn(state.wifiSchedule.wifiSwitch);
    _wifiOnTimeController.text =
        '${_rawStrData(state.wifiSchedule.wifiOnStartHour)}:${_rawStrData(state.wifiSchedule.wifiOnStartMin)}';
    _wifiOffTimeController.text =
        '${_rawStrData(state.wifiSchedule.wifiOffStartHour)}:${_rawStrData(state.wifiSchedule.wifiOffStartMin)}';
    _restartOn = _isOn(state.restartTimer.timrRestartSwitch);
    _restartTimeController.text =
        '${_rawStrData(state.restartTimer.restartHour)}:${_rawStrData(state.restartTimer.restartMinute)}:${_rawStrData(state.restartTimer.restartSecond)}';
    _restartWeekController.text = _rawStrData(state.restartTimer.restartWeek);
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
                title: t.lightsOut,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.lightsOut),
                      value: _lightsOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _lightsOn = value;
                              });
                            },
                    ),
                    _textField(
                      _lightsStartController,
                      t.startTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _lightsEndController,
                      t.endTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(
                                state.lightsOut.toJson(),
                              );
                              final startParts = _lightsStartController.text
                                  .trim()
                                  .split(':');
                              final endParts = _lightsEndController.text
                                  .trim()
                                  .split(':');
                              data['lights_out_sw'] = _lightsOn ? '1' : '0';
                              data['lights_out_start_hour'] =
                                  startParts.isNotEmpty ? startParts[0] : '';
                              data['lights_out_start_min'] =
                                  startParts.length > 1 ? startParts[1] : '';
                              data['lights_out_end_hour'] = endParts.isNotEmpty
                                  ? endParts[0]
                                  : '';
                              data['lights_out_end_min'] = endParts.length > 1
                                  ? endParts[1]
                                  : '';
                              context.read<SystemBloc>().add(
                                LightsOutApplied(LightsOut.fromJson(data)),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.wifiSchedule,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.wifiSchedule),
                      value: _wifiSchedOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _wifiSchedOn = value;
                              });
                            },
                    ),
                    _textField(
                      _wifiOnTimeController,
                      t.startTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _wifiOffTimeController,
                      t.endTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(
                                state.wifiSchedule.toJson(),
                              );
                              final onParts = _wifiOnTimeController.text
                                  .trim()
                                  .split(':');
                              final offParts = _wifiOffTimeController.text
                                  .trim()
                                  .split(':');
                              data['wifiSwitch'] = _wifiSchedOn ? '1' : '0';
                              data['wifi_on_start_hour'] = onParts.isNotEmpty
                                  ? onParts[0]
                                  : '';
                              data['wifi_on_start_min'] = onParts.length > 1
                                  ? onParts[1]
                                  : '';
                              data['wifi_off_start_hour'] = offParts.isNotEmpty
                                  ? offParts[0]
                                  : '';
                              data['wifi_off_start_min'] = offParts.length > 1
                                  ? offParts[1]
                                  : '';
                              context.read<SystemBloc>().add(
                                WifiScheduleApplied(
                                  WifiSchedule.fromJson(data),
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
                title: t.scheduledRestart,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.scheduledRestart),
                      value: _restartOn,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _restartOn = value;
                              });
                            },
                    ),
                    _textField(
                      _restartTimeController,
                      t.restartTimeLabel,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _restartWeekController,
                      t.restartWeek,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final data = _withoutMeta(
                                state.restartTimer.toJson(),
                              );
                              final parts = _restartTimeController.text
                                  .trim()
                                  .split(':');
                              data['timrRestartSwitch'] = _restartOn
                                  ? '1'
                                  : '0';
                              data['restartHour'] = parts.isNotEmpty
                                  ? parts[0]
                                  : '';
                              data['restartMinute'] = parts.length > 1
                                  ? parts[1]
                                  : '';
                              data['restartSecond'] = parts.length > 2
                                  ? parts[2]
                                  : '0';
                              data['restartWeek'] = _restartWeekController.text
                                  .trim();
                              data['restartMode'] = _rawStrData(
                                state.restartTimer.restartMode,
                              );
                              context.read<SystemBloc>().add(
                                RestartTimerApplied(
                                  RestartTimer.fromJson(data),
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
