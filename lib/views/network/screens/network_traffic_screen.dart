import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class NetworkTrafficScreen extends StatefulWidget {
  const NetworkTrafficScreen({super.key});

  @override
  State<NetworkTrafficScreen> createState() {
    return _NetworkTrafficScreenState();
  }
}

class _NetworkTrafficScreenState extends State<NetworkTrafficScreen> {
  bool _limitSwitch = false;
  bool _flowSmsSwitch = false;
  bool _natFlowSmsSwitch = false;
  bool _intlFlowSmsSwitch = false;
  String _flowUnit = '0';
  final TextEditingController _limitSizeController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _warnPercentageController =
      TextEditingController();
  final TextEditingController _nationLimitController = TextEditingController();
  final TextEditingController _nationWarnController = TextEditingController();
  final TextEditingController _intlLimitController = TextEditingController();
  final TextEditingController _intlWarnController = TextEditingController();
  final TextEditingController _flowNoticeNumberController =
      TextEditingController();
  final TextEditingController _flowNoticeTextController =
      TextEditingController();
  final TextEditingController _nationNoticeNumberController =
      TextEditingController();
  final TextEditingController _nationNoticeTextController =
      TextEditingController();
  final TextEditingController _intlNoticeNumberController =
      TextEditingController();
  final TextEditingController _intlNoticeTextController =
      TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _limitSizeController.dispose();
    _startDateController.dispose();
    _warnPercentageController.dispose();
    _nationLimitController.dispose();
    _nationWarnController.dispose();
    _intlLimitController.dispose();
    _intlWarnController.dispose();
    _flowNoticeNumberController.dispose();
    _flowNoticeTextController.dispose();
    _nationNoticeNumberController.dispose();
    _nationNoticeTextController.dispose();
    _intlNoticeNumberController.dispose();
    _intlNoticeTextController.dispose();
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

  void _applyTraffic(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.trafficLimit);
    data['limitSwitch'] = _limitSwitch ? '1' : '0';
    data['limitSize'] = _limitSizeController.text.trim();
    data['flow_limit_unit'] = _flowUnit;
    data['startDate'] = _startDateController.text.trim();
    data['warn_percentage'] = _warnPercentageController.text.trim();
    data['nation_limit_size'] = _nationLimitController.text.trim();
    data['nation_warn_percentage'] = _nationWarnController.text.trim();
    data['internation_limit_size'] = _intlLimitController.text.trim();
    data['internation_warn_percentage'] = _intlWarnController.text.trim();
    data['flow_notice_number'] = _flowNoticeNumberController.text.trim();
    data['flow_notice_text'] = _flowNoticeTextController.text.trim();
    data['nation_flow_notice_number'] = _nationNoticeNumberController.text
        .trim();
    data['nation_flow_notice_text'] = _nationNoticeTextController.text.trim();
    data['internation_flow_notice_number'] = _intlNoticeNumberController.text
        .trim();
    data['internation_flow_notice_text'] = _intlNoticeTextController.text
        .trim();
    data['flow_sms_notice_sw'] = _flowSmsSwitch ? '1' : '0';
    data['national_flow_sms_notice_sw'] = _natFlowSmsSwitch ? '1' : '0';
    data['international_flow_sms_notice_sw'] = _intlFlowSmsSwitch ? '1' : '0';
    context.read<NetworkBloc>().add(TrafficLimitApplied(data));
  }

  Future<void> _showTrafficReset(
    BuildContext context,
    NetworkState state,
  ) async {
    final t = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    var unit = '1';
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(t.resetFlow),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _textField(controller, t.usedFlow),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: unit,
                    decoration: InputDecoration(labelText: t.limitSize),
                    items: const <DropdownMenuItem<String>>[
                      DropdownMenuItem<String>(value: '1', child: Text('MB')),
                      DropdownMenuItem<String>(value: '2', child: Text('GB')),
                    ],
                    onChanged: (value) {
                      if (value == null) {
                        return;
                      }
                      setDialogState(() {
                        unit = value;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    dialogContext.navigatorPop();
                  },
                  child: Text(t.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    dialogContext.navigatorPop(
                      '${controller.text.trim()}|$unit',
                    );
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    controller.dispose();
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final parts = result.split('|');
    final value = double.tryParse(parts.isEmpty ? '' : parts[0].trim());
    if (value == null) {
      context.showError(message: t.requiredField);
      return;
    }
    final isGb = parts.length > 1 && parts[1] == '2';
    final used = (value * (isGb ? 1048576 : 1024)).toString();
    final data = _withoutMeta(state.trafficLimit);
    data['usedFlow'] = used;
    context.read<NetworkBloc>().add(TrafficResetApplied(data));
  }

  void _seedFromState(NetworkState state) {
    if (_seeded || state.loading) {
      return;
    }
    final traffic = state.trafficLimit;
    _limitSwitch = _isOn(traffic['limitSwitch']);
    _flowSmsSwitch = _isOn(traffic['flow_sms_notice_sw']);
    _natFlowSmsSwitch = _isOn(traffic['national_flow_sms_notice_sw']);
    _intlFlowSmsSwitch = _isOn(traffic['international_flow_sms_notice_sw']);
    final unit = _rawStr(traffic['flow_limit_unit']);
    _flowUnit = (unit == '1' || unit == '2') ? unit : '0';
    _limitSizeController.text = _rawStr(traffic['limitSize']);
    _startDateController.text = _rawStr(traffic['startDate']);
    _warnPercentageController.text = _rawStr(traffic['warn_percentage']);
    _nationLimitController.text = _rawStr(traffic['nation_limit_size']);
    _nationWarnController.text = _rawStr(traffic['nation_warn_percentage']);
    _intlLimitController.text = _rawStr(traffic['internation_limit_size']);
    _intlWarnController.text = _rawStr(traffic['internation_warn_percentage']);
    _flowNoticeNumberController.text = _rawStr(traffic['flow_notice_number']);
    _flowNoticeTextController.text = _rawStr(traffic['flow_notice_text']);
    _nationNoticeNumberController.text = _rawStr(
      traffic['nation_flow_notice_number'],
    );
    _nationNoticeTextController.text = _rawStr(
      traffic['nation_flow_notice_text'],
    );
    _intlNoticeNumberController.text = _rawStr(
      traffic['internation_flow_notice_number'],
    );
    _intlNoticeTextController.text = _rawStr(
      traffic['internation_flow_notice_text'],
    );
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
        if (state.successMessage == 'traffic_updated') {
          context.showSnackBar(message: t.trafficUpdated);
          _seeded = false;
        }
        if (state.successMessage == 'traffic_reset') {
          context.showSnackBar(message: t.trafficResetDone);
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
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.trafficLimit,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.trafficLimit,
                      data: state.trafficLimit,
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: t.monthDownloadFlow,
                      value: _txt(state.trafficLimit['mon_download_flow']),
                    ),
                    InfoRow(
                      label: t.monthUploadFlow,
                      value: _txt(state.trafficLimit['ul_mon_flow']),
                    ),
                    InfoRow(
                      label: t.usedFlow,
                      value: _txt(state.trafficLimit['dl_mon_flow']),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.trafficLimit),
                      value: _limitSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _limitSwitch = value;
                              });
                            },
                    ),
                    _textField(
                      _limitSizeController,
                      t.limitSize,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _flowUnit,
                      decoration: InputDecoration(labelText: t.limitSize),
                      items: const <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(value: '0', child: Text('MB')),
                        DropdownMenuItem<String>(value: '1', child: Text('GB')),
                        DropdownMenuItem<String>(value: '2', child: Text('TB')),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _flowUnit = value;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _startDateController,
                      'startDate',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _warnPercentageController,
                      t.warnPercentage,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _nationLimitController,
                      'nation_limit_size',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _nationWarnController,
                      'nation_warn_percentage',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _intlLimitController,
                      'internation_limit_size',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _intlWarnController,
                      'internation_warn_percentage',
                      enabled: !busy,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('flow_sms_notice_sw'),
                      value: _flowSmsSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _flowSmsSwitch = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('national_flow_sms_notice_sw'),
                      value: _natFlowSmsSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _natFlowSmsSwitch = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('international_flow_sms_notice_sw'),
                      value: _intlFlowSmsSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _intlFlowSmsSwitch = value;
                              });
                            },
                    ),
                    _textField(
                      _flowNoticeNumberController,
                      'flow_notice_number',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _flowNoticeTextController,
                      'flow_notice_text',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _nationNoticeNumberController,
                      'nation_flow_notice_number',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _nationNoticeTextController,
                      'nation_flow_notice_text',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _intlNoticeNumberController,
                      'internation_flow_notice_number',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _intlNoticeTextController,
                      'internation_flow_notice_text',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _showTrafficReset(context, state);
                            },
                      icon: const Icon(Icons.restart_alt),
                      label: Text(t.resetFlow),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _applyTraffic(context, state);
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
