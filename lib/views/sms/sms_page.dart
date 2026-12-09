import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/sms_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class SmsPage extends StatelessWidget {
  const SmsPage({super.key, required this.client});

  final BaseHttpClient client;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SmsBloc>(
      create: (context) {
        return SmsBloc(smsApi: SmsApi(client))..add(const SmsStarted());
      },
      child: const _SmsView(),
    );
  }
}

class _SmsView extends StatefulWidget {
  const _SmsView();

  @override
  State<_SmsView> createState() {
    return _SmsViewState();
  }
}

class _SmsViewState extends State<_SmsView> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _ussdController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _messageController.dispose();
    _ussdController.dispose();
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

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<SmsBloc, SmsState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'sms_sent') {
          _messageController.clear();
          context.showSnackBar(message: 'SMS command sent');
        }
        if (state.successMessage == 'ussd_sent') {
          context.showSnackBar(message: 'USSD command sent');
          UiHelpers.showJsonDialog(context, title: t.ussdTitle, data: state.ussdResult);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<SmsBloc>().add(const SmsRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.smsInboxInfo,
                trailing: IconButton(
                  onPressed: () {
                    UiHelpers.showJsonDialog(context, title: t.smsInboxInfo, data: state.smsInfo);
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  children: [
                    InfoRow(label: 'Local Unread', value: _txt(state.smsInfo['local_unread'])),
                    InfoRow(label: 'Inbox Unread', value: _txt(state.smsInfo['sms_unread_nums'])),
                    InfoRow(label: 'Inbox Count', value: _txt(state.smsInfo['sms_dev_unread_num'])),
                    InfoRow(label: 'Outbox Count', value: _txt(state.smsInfo['sms_dev_outbox_num'])),
                    InfoRow(label: 'Drafts', value: _txt(state.smsInfo['sms_dev_drafts_num'])),
                  ],
                ),
              ),
              SectionCard(
                title: t.sendSmsTitle,
                subtitle: t.smsTools,
                child: Column(
                  children: [
                    TextField(
                      controller: _phoneController,
                      decoration: InputDecoration(
                        labelText: t.phoneNumber,
                        border: const OutlineInputBorder(),
                      ),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _messageController,
                      minLines: 3,
                      maxLines: 5,
                      decoration: InputDecoration(
                        labelText: t.message,
                        border: const OutlineInputBorder(),
                      ),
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
                                  context.showError(message: 'Phone and message are required');
                                  return;
                                }
                                context.read<SmsBloc>().add(SmsSent(number: number, message: message));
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
                      decoration: InputDecoration(
                        labelText: t.ussdCode,
                        border: const OutlineInputBorder(),
                      ),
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
                                  context.showError(message: 'USSD code is required');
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
