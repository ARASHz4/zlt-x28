import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class SystemDatetimeScreen extends StatefulWidget {
  const SystemDatetimeScreen({super.key});

  @override
  State<SystemDatetimeScreen> createState() {
    return _SystemDatetimeScreenState();
  }
}

class _SystemDatetimeScreenState extends State<SystemDatetimeScreen> {
  DateTime _picked = DateTime.now();
  String _timezone = 'UTC-8';
  bool _ntpOn = false;
  final TextEditingController _server1 = TextEditingController();
  final TextEditingController _server2 = TextEditingController();
  final TextEditingController _server3 = TextEditingController();
  final TextEditingController _server4 = TextEditingController();
  bool _dstOn = false;
  String _dstStartMon = '1';
  String _dstStartDay = '1';
  String _dstStartHour = '1';
  String _dstEndMon = '1';
  String _dstEndDay = '1';
  String _dstEndHour = '1';
  bool _seeded = false;

  @override
  void dispose() {
    _server1.dispose();
    _server2.dispose();
    _server3.dispose();
    _server4.dispose();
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

  String _two(int value) {
    return value.toString().padLeft(2, '0');
  }

  String _formatDate(DateTime value) {
    return '${value.year}-${_two(value.month)}-${_two(value.day)}';
  }

  String _formatTime(DateTime value) {
    return '${_two(value.hour)}:${_two(value.minute)}:${_two(value.second)}';
  }

  String _formatSystime(DateTime value) {
    return '${_formatDate(value)} ${_formatTime(value)}';
  }

  String _panelDatetime(DateTime value) {
    // The web panel posts datetime as MMDDHHMMYYYY (no seconds).
    return '${_two(value.month)}${_two(value.day)}${_two(value.hour)}'
        '${_two(value.minute)}${value.year}';
  }

  DateTime _parseSystime(String? value) {
    final text = _txtRaw(value);
    if (text.isEmpty) {
      return DateTime.now();
    }
    final parsed = DateTime.tryParse(text);
    if (parsed != null) {
      return parsed;
    }
    final slashed = DateTime.tryParse(text.replaceAll('/', '-'));
    if (slashed != null) {
      return slashed;
    }
    return DateTime.now();
  }

  String _wireTimezone(int halfHours) {
    final sign = halfHours < 0 ? '-' : '';
    final absHalf = halfHours.abs();
    final hours = absHalf ~/ 2;
    final minutes = absHalf % 2 == 0 ? '' : ':30';
    return 'UTC$sign$hours$minutes';
  }

  String _gmtLabel(int halfHours) {
    final sign = halfHours < 0 ? '-' : '+';
    final absHalf = halfHours.abs();
    final hours = absHalf ~/ 2;
    final minutes = absHalf % 2 == 0 ? '' : ':30';
    return 'GMT $sign$hours$minutes';
  }

  List<DropdownMenuItem<String>> _timezoneItems(String current) {
    final items = <DropdownMenuItem<String>>[];
    var found = false;
    for (var half = -24; half <= 24; half++) {
      // Panel wire values invert the GMT sign (GMT +3:30 is sent as UTC-3:30).
      final value = _wireTimezone(-half);
      if (value == current) {
        found = true;
      }
      items.add(
        DropdownMenuItem<String>(value: value, child: Text(_gmtLabel(half))),
      );
    }
    if (current.isNotEmpty && !found) {
      items.add(DropdownMenuItem<String>(value: current, child: Text(current)));
    }
    return items;
  }

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _picked,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted || !context.mounted) {
      return;
    }
    setState(() {
      _picked = DateTime(
        picked.year,
        picked.month,
        picked.day,
        _picked.hour,
        _picked.minute,
        _picked.second,
      );
    });
  }

  Future<void> _pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _picked.hour, minute: _picked.minute),
    );
    if (picked == null || !mounted || !context.mounted) {
      return;
    }
    setState(() {
      _picked = DateTime(
        _picked.year,
        _picked.month,
        _picked.day,
        picked.hour,
        picked.minute,
        _picked.second,
      );
    });
  }

  Widget _serverField(
    AppLocalizations t,
    TextEditingController controller,
    int number,
    bool busy,
  ) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: TextField(
        controller: controller,
        enabled: !busy,
        decoration: InputDecoration(labelText: '${t.ntpServer} $number'),
      ),
    );
  }

  Widget _dateTimeCard(BuildContext context, SystemState state, bool busy) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: t.dateTimeSettings,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          InfoRow(
            label: t.systemTime,
            value: _txtRaw(state.dateTime.systime).isEmpty
                ? '-'
                : _txtRaw(state.dateTime.systime),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_today_outlined),
            title: Text(t.date),
            subtitle: Text(_formatDate(_picked)),
            trailing: const Icon(Icons.arrow_drop_down),
            onTap: busy
                ? null
                : () {
                    _pickDate(context);
                  },
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.access_time_outlined),
            title: Text(t.time),
            subtitle: Text(_formatTime(_picked)),
            trailing: const Icon(Icons.arrow_drop_down),
            onTap: busy
                ? null
                : () {
                    _pickTime(context);
                  },
          ),
          DropdownButtonFormField<String>(
            // Recreate the field when the seeded value changes so the
            // form field picks up the router timezone (initialValue alone
            // is only applied on the first build).
            key: ValueKey<String>(_timezone),
            initialValue: _timezone,
            decoration: InputDecoration(labelText: t.timezone),
            items: _timezoneItems(_timezone),
            onChanged: busy
                ? null
                : (value) {
                    if (value == null) {
                      return;
                    }
                    setState(() {
                      _timezone = value;
                    });
                  },
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(t.ntpSwitch),
            value: _ntpOn,
            onChanged: busy
                ? null
                : (value) {
                    setState(() {
                      _ntpOn = value;
                    });
                  },
          ),
          if (_ntpOn) ...<Widget>[
            _serverField(t, _server1, 1, busy),
            _serverField(t, _server2, 2, busy),
            _serverField(t, _server3, 3, busy),
            _serverField(t, _server4, 4, busy),
          ],
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: busy
                ? null
                : () {
                    context.read<SystemBloc>().add(
                      DateTimeApplied(
                        state.dateTime.copyWith(
                          systime: _formatSystime(_picked),
                          datetime: _panelDatetime(_picked),
                          timezone: _timezone,
                          timeServer: _server1.text.trim(),
                          timeServer2: _server2.text.trim(),
                          timeServer3: _server3.text.trim(),
                          timeServer4: _server4.text.trim(),
                          ntpSwitch: _ntpOn,
                        ),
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

  String _dstMonthValue(String? value) {
    final text = _rawStrData(value);
    final number = int.tryParse(text);
    if (number == null || number < 1 || number > 12) {
      return '1';
    }
    return number.toString();
  }

  int _daysInMonth(String month) {
    const days = <int>[31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
    final index = (int.tryParse(month) ?? 1) - 1;
    if (index < 0 || index >= days.length) {
      return 31;
    }
    return days[index];
  }

  Widget _dstDropdown({
    required String label,
    required String value,
    required List<String> values,
    required bool busy,
    required void Function(String) onChanged,
  }) {
    final safeValue = values.contains(value) ? value : values.first;
    return DropdownButtonFormField<String>(
      key: ValueKey<String>(safeValue),
      initialValue: safeValue,
      decoration: InputDecoration(labelText: label),
      items: values.map((item) {
        return DropdownMenuItem<String>(value: item, child: Text(item));
      }).toList(),
      onChanged: busy
          ? null
          : (selected) {
              if (selected != null) {
                onChanged(selected);
              }
            },
    );
  }

  List<String> _rangeValues(int from, int to) {
    final result = <String>[];
    for (var i = from; i <= to; i++) {
      result.add(i.toString());
    }
    return result;
  }

  Widget _dstCard(BuildContext context, SystemState state, bool busy) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: t.dstSettings,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          InfoRow(
            label: t.daylightSavingTime,
            value: _txtRaw(state.dst.daylightSavingTime).isEmpty
                ? '-'
                : _txtRaw(state.dst.daylightSavingTime),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(t.dstSwitchLabel),
            value: _dstOn,
            onChanged: busy
                ? null
                : (value) {
                    setState(() {
                      _dstOn = value;
                    });
                  },
          ),
          if (_dstOn) ...<Widget>[
            Text(
              t.dstStartLabel,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            _dstDropdown(
              label: 'dst_start_mon',
              value: _dstStartMon,
              values: _rangeValues(1, 12),
              busy: busy,
              onChanged: (value) {
                setState(() {
                  _dstStartMon = value;
                  final maxDay = _daysInMonth(value);
                  final day = int.tryParse(_dstStartDay) ?? 1;
                  if (day > maxDay) {
                    _dstStartDay = maxDay.toString();
                  }
                });
              },
            ),
            const SizedBox(height: 12),
            _dstDropdown(
              label: 'dst_start_day',
              value: _dstStartDay,
              values: _rangeValues(1, _daysInMonth(_dstStartMon)),
              busy: busy,
              onChanged: (value) {
                setState(() {
                  _dstStartDay = value;
                });
              },
            ),
            const SizedBox(height: 12),
            _dstDropdown(
              label: 'dst_start_hour',
              value: _dstStartHour,
              values: _rangeValues(1, 24),
              busy: busy,
              onChanged: (value) {
                setState(() {
                  _dstStartHour = value;
                });
              },
            ),
            const SizedBox(height: 12),
            Text(t.dstEndLabel, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            _dstDropdown(
              label: 'dst_end_mon',
              value: _dstEndMon,
              values: _rangeValues(1, 12),
              busy: busy,
              onChanged: (value) {
                setState(() {
                  _dstEndMon = value;
                  final maxDay = _daysInMonth(value);
                  final day = int.tryParse(_dstEndDay) ?? 1;
                  if (day > maxDay) {
                    _dstEndDay = maxDay.toString();
                  }
                });
              },
            ),
            const SizedBox(height: 12),
            _dstDropdown(
              label: 'dst_end_day',
              value: _dstEndDay,
              values: _rangeValues(1, _daysInMonth(_dstEndMon)),
              busy: busy,
              onChanged: (value) {
                setState(() {
                  _dstEndDay = value;
                });
              },
            ),
            const SizedBox(height: 12),
            _dstDropdown(
              label: 'dst_end_hour',
              value: _dstEndHour,
              values: _rangeValues(1, 24),
              busy: busy,
              onChanged: (value) {
                setState(() {
                  _dstEndHour = value;
                });
              },
            ),
            const SizedBox(height: 12),
          ],
          FilledButton.icon(
            onPressed: busy
                ? null
                : () {
                    context.read<SystemBloc>().add(
                      DstApplied(
                        state.dst.copyWith(
                          dstSwitch: _dstOn,
                          dstStartMon: _dstStartMon,
                          dstStartDay: _dstStartDay,
                          dstStartHour: _dstStartHour,
                          dstEndMon: _dstEndMon,
                          dstEndDay: _dstEndDay,
                          dstEndHour: _dstEndHour,
                        ),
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

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }
    _picked = _parseSystime(state.dateTime.systime);
    final timezone = _txtRaw(state.dateTime.timezone);
    _timezone = timezone.isEmpty ? 'UTC-8' : timezone;
    _ntpOn = state.dateTime.ntpSwitch ?? false;
    _server1.text = _txtRaw(state.dateTime.timeServer);
    _server2.text = _txtRaw(state.dateTime.timeServer2);
    _server3.text = _txtRaw(state.dateTime.timeServer3);
    _server4.text = _txtRaw(state.dateTime.timeServer4);
    _dstOn = state.dst.dstSwitch ?? false;
    _dstStartMon = _dstMonthValue(state.dst.dstStartMon);
    _dstStartDay = _rawStrData(state.dst.dstStartDay).isEmpty
        ? '1'
        : _rawStrData(state.dst.dstStartDay);
    _dstStartHour = _rawStrData(state.dst.dstStartHour).isEmpty
        ? '1'
        : _rawStrData(state.dst.dstStartHour);
    _dstEndMon = _dstMonthValue(state.dst.dstEndMon);
    _dstEndDay = _rawStrData(state.dst.dstEndDay).isEmpty
        ? '1'
        : _rawStrData(state.dst.dstEndDay);
    _dstEndHour = _rawStrData(state.dst.dstEndHour).isEmpty
        ? '1'
        : _rawStrData(state.dst.dstEndHour);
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
        // Seed here as well as in the listener: if the load finished
        // before this screen subscribed, the listener would miss it.
        _seedFromState(state);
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
              _dateTimeCard(context, state, busy),
              SectionCard(
                title: t.dateTimeSettings,
                child: SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: busy
                        ? null
                        : () {
                            context.read<SystemBloc>().add(
                              const SyncClientTimeRequested(),
                            );
                          },
                    icon: const Icon(Icons.sync_outlined),
                    label: Text(t.syncClientTime),
                  ),
                ),
              ),
              _dstCard(context, state, busy),
            ],
          ),
        );
      },
    );
  }
}
