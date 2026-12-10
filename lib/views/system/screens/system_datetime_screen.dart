import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/dst_settings.dart';

class SystemDatetimeScreen extends StatefulWidget {
  const SystemDatetimeScreen({super.key});

  @override
  State<SystemDatetimeScreen> createState() {
    return _SystemDatetimeScreenState();
  }
}

class _SystemDatetimeScreenState extends State<SystemDatetimeScreen> {
  final Map<String, Map<String, TextEditingController>> _genControllers =
      <String, Map<String, TextEditingController>>{};
  final Map<String, bool> _genSwitches = <String, bool>{};
  DateTime _picked = DateTime.now();
  String _timezone = 'UTC-8';
  bool _ntpOn = false;
  final TextEditingController _server1 = TextEditingController();
  final TextEditingController _server2 = TextEditingController();
  final TextEditingController _server3 = TextEditingController();
  final TextEditingController _server4 = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _disposeGenControllers();
    _server1.dispose();
    _server2.dispose();
    _server3.dispose();
    _server4.dispose();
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

  void _seedGenSection(
    String id,
    Map<String, dynamic> raw,
    List<String> fields,
    List<String> switchKeys,
  ) {
    final section = <String, TextEditingController>{};
    for (final field in fields) {
      section[field] = TextEditingController(text: _rawStrData(raw[field]));
    }
    _genControllers[id] = section;
    for (final key in switchKeys) {
      _genSwitches['$id:$key'] = _isOn(raw[key]);
    }
  }

  String _rawStrData(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  Map<String, dynamic> _buildGenData(String id, Map<String, dynamic> raw) {
    final data = _withoutMeta(raw);
    final section = _genControllers[id] ?? <String, TextEditingController>{};
    for (final entry in section.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    return data;
  }

  Widget _genSectionCard(
    BuildContext context, {
    required String title,
    required String id,
    required List<String> fields,
    required List<String> switchKeys,
    required bool busy,
    required VoidCallback onApply,
  }) {
    final t = AppLocalizations.of(context)!;
    final section = _genControllers[id] ?? <String, TextEditingController>{};
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final key in switchKeys)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(key),
              value: _genSwitches['$id:$key'] ?? false,
              onChanged: busy
                  ? null
                  : (value) {
                      setState(() {
                        _genSwitches['$id:$key'] = value;
                      });
                    },
            ),
          for (final field in fields) ...[
            TextField(
              controller: section[field],
              enabled: !busy,
              obscureText: field.toLowerCase().contains('pass'),
              decoration: InputDecoration(labelText: field),
            ),
            const SizedBox(height: 12),
          ],
          FilledButton.icon(
            onPressed: busy ? null : onApply,
            icon: const Icon(Icons.save_outlined),
            label: Text(busy ? t.loading : t.applySettings),
          ),
        ],
      ),
    );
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

  bool _isOn(dynamic value) {
    if (value == true) {
      return true;
    }
    final text = _txtRaw(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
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

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }
    _disposeGenControllers();
    _picked = _parseSystime(state.dateTime.systime);
    final timezone = _txtRaw(state.dateTime.timezone);
    _timezone = timezone.isEmpty ? 'UTC-8' : timezone;
    _ntpOn = state.dateTime.ntpSwitch ?? false;
    _server1.text = _txtRaw(state.dateTime.timeServer);
    _server2.text = _txtRaw(state.dateTime.timeServer2);
    _server3.text = _txtRaw(state.dateTime.timeServer3);
    _server4.text = _txtRaw(state.dateTime.timeServer4);
    _seedGenSection(
      'dst',
      state.dst.toJson(),
      <String>[
        'dst_start_mon',
        'dst_start_day',
        'dst_start_hour',
        'dst_end_mon',
        'dst_end_day',
        'dst_end_hour',
      ],
      <String>['dst_switch'],
    );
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
              _genSectionCard(
                context,
                title: t.dstSettings,
                id: 'dst',
                fields: const <String>[
                  'dst_start_mon',
                  'dst_start_day',
                  'dst_start_hour',
                  'dst_end_mon',
                  'dst_end_day',
                  'dst_end_hour',
                ],
                switchKeys: const <String>['dst_switch'],
                busy: busy,
                onApply: () {
                  final data = _buildGenData('dst', state.dst.toJson());
                  data['dst_switch'] = (_genSwitches['dst:dst_switch'] ?? false)
                      ? '1'
                      : '0';
                  context.read<SystemBloc>().add(
                    DstApplied(DstSettings.fromJson(data)),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
