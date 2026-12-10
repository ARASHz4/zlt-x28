import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/date_time_settings.dart';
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
  bool _seeded = false;

  @override
  void dispose() {
    _disposeGenControllers();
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

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }
    _disposeGenControllers();
    _seedGenSection(
      'dateTime',
      state.dateTime.toJson(),
      <String>[
        'systime',
        'timezone',
        'timeServer',
        'timeServer2',
        'timeServer3',
        'timeServer4',
      ],
      <String>['ntpSwitch'],
    );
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
              _genSectionCard(
                context,
                title: t.dateTimeSettings,
                id: 'dateTime',
                fields: const <String>[
                  'systime',
                  'timezone',
                  'timeServer',
                  'timeServer2',
                  'timeServer3',
                  'timeServer4',
                ],
                switchKeys: const <String>['ntpSwitch'],
                busy: busy,
                onApply: () {
                  final data = _buildGenData(
                    'dateTime',
                    state.dateTime.toJson(),
                  );
                  data['ntpSwitch'] =
                      (_genSwitches['dateTime:ntpSwitch'] ?? false) ? '1' : '0';
                  context.read<SystemBloc>().add(
                    DateTimeApplied(DateTimeSettings.fromJson(data)),
                  );
                },
              ),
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
