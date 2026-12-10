import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class SmsSendScreen extends StatefulWidget {
  const SmsSendScreen({super.key});

  @override
  State<SmsSendScreen> createState() {
    return _SmsSendScreenState();
  }
}

class _SmsSendScreenState extends State<SmsSendScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _ussdController = TextEditingController();
  String _lastDraftPhone = '';
  String _lastDraftMessage = '';
  bool _seeded = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _messageController.dispose();
    _ussdController.dispose();
    super.dispose();
  }

  void _seedFromState(SmsState state) {
    if (_seeded || state.loading) {
      return;
    }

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
        if (state.successMessage == 'sms_sent') {
          _messageController.clear();
          context.showSnackBar(message: 'SMS command sent');
        }
        if (state.draftPhone != _lastDraftPhone) {
          _lastDraftPhone = state.draftPhone;
          _phoneController.text = state.draftPhone;
        }
        if (state.draftMessage != _lastDraftMessage) {
          _lastDraftMessage = state.draftMessage;
          _messageController.text = state.draftMessage;
        }
        if (state.successMessage == 'ussd_sent') {
          context.showSnackBar(message: 'USSD command sent');
          UiHelpers.showJsonDialog(
            context,
            title: t.ussdTitle,
            data: state.ussdResult.toJson(),
          );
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
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.sendSmsTitle,
                subtitle: t.smsTools,
                child: Column(
                  children: [
                    TextField(
                      controller: _phoneController,
                      decoration: InputDecoration(labelText: t.phoneNumber),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _messageController,
                      minLines: 3,
                      maxLines: 5,
                      decoration: InputDecoration(labelText: t.message),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: state.actionLoading
                            ? null
                            : () {
                                final number = _phoneController.text.trim();
                                final message = _messageController.text.trim();
                                if (number.isEmpty || message.isEmpty) {
                                  context.showError(
                                    message: 'Phone and message are required',
                                  );
                                  return;
                                }
                                context.read<SmsBloc>().add(
                                  SmsSent(number: number, message: message),
                                );
                              },
                        icon: const Icon(Icons.send),
                        label: Text(state.actionLoading ? t.loading : t.send),
                      ),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.ussdTitle,
                child: Column(
                  children: [
                    TextField(
                      controller: _ussdController,
                      decoration: InputDecoration(labelText: t.ussdCode),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: state.actionLoading
                            ? null
                            : () {
                                final code = _ussdController.text.trim();
                                if (code.isEmpty) {
                                  context.showError(
                                    message: 'USSD code is required',
                                  );
                                  return;
                                }
                                context.read<SmsBloc>().add(UssdSent(code));
                              },
                        child: Text(t.send),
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
