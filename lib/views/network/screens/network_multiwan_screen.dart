import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/multi_wan_config.dart';

class NetworkMultiWanScreen extends StatefulWidget {
  const NetworkMultiWanScreen({super.key});

  @override
  State<NetworkMultiWanScreen> createState() {
    return _NetworkMultiWanScreenState();
  }
}

class _NetworkMultiWanScreenState extends State<NetworkMultiWanScreen> {
  final Map<String, TextEditingController> _mwControllers =
      <String, TextEditingController>{};
  final Map<String, bool> _mwSwitches = <String, bool>{};
  List<String> _mwFields = <String>[];
  bool _seeded = false;

  @override
  void dispose() {
    for (final controller in _mwControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  String _rawStr(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  bool _isOn(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = _rawStr(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  Map<String, dynamic> _withoutMeta(Map<String, dynamic> data) {
    final result = <String, dynamic>{};
    for (final entry in data.entries) {
      if (entry.key == 'success' ||
          entry.key == 'cmd' ||
          entry.key == 'message') {
        continue;
      }
      result[entry.key] = entry.value;
    }
    return result;
  }

  void _seedMultiWan(Map<String, dynamic> raw) {
    for (final controller in _mwControllers.values) {
      controller.dispose();
    }
    _mwControllers.clear();
    _mwSwitches.clear();
    _mwFields = <String>[];
    final keys = raw.keys.toList()..sort();
    for (final key in keys) {
      if (key == 'success' || key == 'cmd' || key == 'message') {
        continue;
      }
      _mwFields.add(key);
      if (key.contains('_sw_')) {
        _mwSwitches[key] = _isOn(raw[key]);
      } else {
        _mwControllers[key] = TextEditingController(text: _rawStr(raw[key]));
      }
    }
  }

  Widget _genericConfigSection(
    BuildContext context, {
    required String title,
    required Map<String, TextEditingController> controllers,
    required List<String> fields,
    required Map<String, bool> switches,
    required void Function(String, bool) onSwitch,
    required VoidCallback onApply,
    required bool busy,
    Widget? header,
  }) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) ...[header, const SizedBox(height: 12)],
          for (final field in fields) ...[
            if (switches.containsKey(field))
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(field),
                value: switches[field] ?? false,
                onChanged: busy
                    ? null
                    : (value) {
                        onSwitch(field, value);
                      },
              )
            else
              TextField(
                controller: controllers[field],
                enabled: !busy,
                obscureText: field.toLowerCase().contains('passwd'),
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

  void _applyMultiWan(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.multiWan.toJson());
    for (final entry in _mwControllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    for (final entry in _mwSwitches.entries) {
      data[entry.key] = entry.value ? '1' : '0';
    }
    context.read<NetworkBloc>().add(
      MultiWanApplied(MultiWanConfig.fromJson(data)),
    );
  }

  void _seedFromState(NetworkState state) {
    if (_seeded || state.loading) {
      return;
    }
    _seedMultiWan(state.multiWan.toJson());
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<NetworkBloc, NetworkState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'multiwan_updated') {
          context.showSnackBar(message: t.multiWanUpdated);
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
            context.read<NetworkBloc>().add(const NetworkRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              _genericConfigSection(
                context,
                title: t.multiWanSettings,
                controllers: _mwControllers,
                fields: _mwFields,
                switches: _mwSwitches,
                onSwitch: (key, value) {
                  setState(() {
                    _mwSwitches[key] = value;
                  });
                },
                onApply: () {
                  _applyMultiWan(context, state);
                },
                busy: busy,
              ),
            ],
          ),
        );
      },
    );
  }
}
