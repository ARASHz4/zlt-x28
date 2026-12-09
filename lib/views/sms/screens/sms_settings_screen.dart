import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class SmsSettingsScreen extends StatefulWidget {
  const SmsSettingsScreen({super.key});

  @override
  State<SmsSettingsScreen> createState() {
    return _SmsSettingsScreenState();
  }
}

class _SmsSettingsScreenState extends State<SmsSettingsScreen> {
  final TextEditingController _dmCscaController = TextEditingController();
  final TextEditingController _maxSizeController = TextEditingController();
  final TextEditingController _redirectPhoneController =
      TextEditingController();
  bool _smsSwOn = false;
  bool _smscEnabled = false;
  bool _redirectSwOn = false;
  bool _settingSeeded = false;
  bool _seeded = false;

  @override
  void dispose() {
    _dmCscaController.dispose();
    _maxSizeController.dispose();
    _redirectPhoneController.dispose();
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

  void _seedSetting(SmsState state) {
    if (_settingSeeded || state.loading) {
      return;
    }
    final setting = state.smsSetting;
    _smsSwOn = _isOn(setting['smsSw']);
    _smscEnabled = _rawStr(setting['smscSw']) == '1';
    _redirectSwOn = _isOn(setting['redirect_sw']);
    _dmCscaController.text = _rawStr(setting['dmCsca']);
    _maxSizeController.text = _rawStr(setting['maxSize']);
    _redirectPhoneController.text = _rawStr(setting['redirect_phone']);
    _settingSeeded = true;
  }

  Widget _settingTextField(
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

  void _seedFromState(SmsState state) {
    if (_seeded || state.loading) {
      return;
    }
    _seedSetting(state);
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<SmsBloc, SmsState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'sms_setting_updated') {
          context.showSnackBar(message: t.smsSettingUpdated);
        }
        if (!state.loading) {
          _seedFromState(state);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<SmsBloc>().add(const SmsRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.smsSettings,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.smsSettings,
                      data: state.smsSetting,
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.smsFunctionSwitch),
                      value: _smsSwOn,
                      onChanged: state.actionLoading
                          ? null
                          : (value) {
                              setState(() {
                                _smsSwOn = value;
                              });
                            },
                    ),
                    _settingTextField(
                      _dmCscaController,
                      t.smsCenterNumber,
                      enabled: _smscEnabled && !state.actionLoading,
                    ),
                    const SizedBox(height: 12),
                    _settingTextField(
                      _maxSizeController,
                      t.smsMaxSize,
                      enabled: !state.actionLoading,
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('redirect_sw'),
                      value: _redirectSwOn,
                      onChanged: state.actionLoading
                          ? null
                          : (value) {
                              setState(() {
                                _redirectSwOn = value;
                              });
                            },
                    ),
                    _settingTextField(
                      _redirectPhoneController,
                      t.redirectPhone,
                      enabled: !state.actionLoading,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: state.actionLoading
                          ? null
                          : () {
                              final setting =
                                  Map<String, dynamic>.from(state.smsSetting)
                                    ..remove('success')
                                    ..remove('cmd')
                                    ..remove('message');
                              setting['smsSw'] = _smsSwOn ? '1' : '0';
                              if (_smscEnabled) {
                                setting['dmCsca'] = _dmCscaController.text
                                    .trim();
                              }
                              setting['maxSize'] = _maxSizeController.text
                                  .trim();
                              setting['redirect_sw'] = _redirectSwOn
                                  ? '1'
                                  : '0';
                              setting['redirect_phone'] =
                                  _redirectPhoneController.text.trim();
                              context.read<SmsBloc>().add(
                                SmsSettingApplied(setting),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(
                        state.actionLoading ? t.loading : t.applySettings,
                      ),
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
