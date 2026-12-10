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
  final Set<String> _selectedDays = <String>{};
  bool _seeded = false;

  @override
  void dispose() {
    _lightsStartController.dispose();
    _lightsEndController.dispose();
    _wifiOnTimeController.dispose();
    _wifiOffTimeController.dispose();
    _restartTimeController.dispose();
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

  Future<void> _pickTime(
    BuildContext context,
    TextEditingController controller, {
    bool withSeconds = false,
  }) async {
    final parts = controller.text.trim().split(':');
    final hour = parts.isNotEmpty ? int.tryParse(parts[0]) ?? 0 : 0;
    final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
    var second = 0;
    if (withSeconds && parts.length > 2) {
      second = int.tryParse(parts[2]) ?? 0;
    }
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: hour, minute: minute),
    );
    if (picked == null || !mounted || !context.mounted) {
      return;
    }
    final hh = picked.hour.toString().padLeft(2, '0');
    final mm = picked.minute.toString().padLeft(2, '0');
    setState(() {
      controller.text = withSeconds
          ? '$hh:$mm:${second.toString().padLeft(2, '0')}'
          : '$hh:$mm';
    });
  }

  Widget _timeTile(
    BuildContext context,
    String label,
    TextEditingController controller,
    bool busy, {
    bool withSeconds = false,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.schedule_outlined),
      title: Text(label),
      subtitle: Text(controller.text.isEmpty ? '-' : controller.text),
      trailing: const Icon(Icons.arrow_drop_down),
      onTap: busy
          ? null
          : () {
              _pickTime(context, controller, withSeconds: withSeconds);
            },
    );
  }

  String _dayLabel(AppLocalizations t, String value) {
    if (value == '1') {
      return t.weekdayMon;
    }
    if (value == '2') {
      return t.weekdayTue;
    }
    if (value == '3') {
      return t.weekdayWed;
    }
    if (value == '4') {
      return t.weekdayThu;
    }
    if (value == '5') {
      return t.weekdayFri;
    }
    if (value == '6') {
      return t.weekdaySat;
    }
    return t.weekdaySun;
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
    _selectedDays.clear();
    for (final day in _rawStrData(state.restartTimer.restartWeek).split(',')) {
      final trimmed = day.trim();
      if (trimmed.isNotEmpty) {
        _selectedDays.add(trimmed);
      }
    }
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
                    _timeTile(
                      context,
                      t.startTimeLabel,
                      _lightsStartController,
                      busy,
                    ),
                    _timeTile(
                      context,
                      t.endTimeLabel,
                      _lightsEndController,
                      busy,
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
                    _timeTile(
                      context,
                      t.startTimeLabel,
                      _wifiOnTimeController,
                      busy,
                    ),
                    _timeTile(
                      context,
                      t.endTimeLabel,
                      _wifiOffTimeController,
                      busy,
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
                    _timeTile(
                      context,
                      t.restartTimeLabel,
                      _restartTimeController,
                      busy,
                      withSeconds: true,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      t.scheduleDays,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        for (final day in <String>[
                          '1',
                          '2',
                          '3',
                          '4',
                          '5',
                          '6',
                          '0',
                        ])
                          FilterChip(
                            label: Text(_dayLabel(t, day)),
                            selected: _selectedDays.contains(day),
                            onSelected: busy
                                ? null
                                : (value) {
                                    setState(() {
                                      if (value) {
                                        _selectedDays.add(day);
                                      } else {
                                        _selectedDays.remove(day);
                                      }
                                    });
                                  },
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              if (_restartOn && _selectedDays.isEmpty) {
                                context.showError(message: t.requiredField);
                                return;
                              }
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
                              data['restartWeek'] = <String>[
                                for (final day in <String>[
                                  '1',
                                  '2',
                                  '3',
                                  '4',
                                  '5',
                                  '6',
                                  '0',
                                ])
                                  if (_selectedDays.contains(day)) day,
                              ].join(',');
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
