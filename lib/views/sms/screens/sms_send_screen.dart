import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/views/sms/screens/sms_list_helpers.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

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
  final TextEditingController _ussdReplyController = TextEditingController();
  String _lastDraftPhone = '';
  String _lastDraftMessage = '';
  bool _seeded = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _messageController.dispose();
    _ussdController.dispose();
    _ussdReplyController.dispose();
    super.dispose();
  }

  void _seedFromState(SmsState state) {
    if (_seeded || state.loading) {
      return;
    }
    _seeded = true;
  }

  void _sendSms(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final number = _phoneController.text.trim();
    final message = _messageController.text.trim();
    if (number.isEmpty || message.isEmpty) {
      context.showError(message: t.requiredField);
      return;
    }
    final error = smsComposeError(t, number, message);
    if (error != null) {
      context.showError(message: error);
      return;
    }
    context.read<SmsBloc>().add(SmsSent(number: number, message: message));
  }

  void _sendUssd(BuildContext context, String code) {
    final t = AppLocalizations.of(context)!;
    final trimmed = code.trim();
    if (trimmed.isEmpty) {
      context.showError(message: t.requiredField);
      return;
    }
    if (!RegExp(r'^[0-9*#]+$').hasMatch(trimmed)) {
      context.showError(message: t.ussdContentInvalid);
      return;
    }
    context.read<SmsBloc>().add(UssdSent(trimmed));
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
          _phoneController.clear();
          _messageController.clear();
          context.showSnackBar(message: t.smsSentOk);
        }
        if (state.draftPhone != _lastDraftPhone) {
          _lastDraftPhone = state.draftPhone;
          _phoneController.text = state.draftPhone;
        }
        if (state.draftMessage != _lastDraftMessage) {
          _lastDraftMessage = state.draftMessage;
          _messageController.text = state.draftMessage;
        }
        if (state.successMessage == 'ussd_cancelled') {
          _ussdController.clear();
          _ussdReplyController.clear();
        }
        if (!state.loading) {
          _seedFromState(state);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }
        _seedFromState(state);
        final busy = state.actionLoading;
        final maxLenText = state.smsSetting.maxLen?.trim() ?? '';
        final maxLen = int.tryParse(maxLenText) ?? 0;
        final inputMaxLength = maxLen > 0 ? maxLen : 640;
        final ussd = state.ussdResult;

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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _phoneController,
                      decoration: InputDecoration(labelText: t.phoneNumber),
                      keyboardType: TextInputType.phone,
                      maxLength: 32,
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _messageController,
                      minLines: 3,
                      maxLines: 5,
                      maxLength: inputMaxLength,
                      decoration: InputDecoration(labelText: t.message),
                      onChanged: (value) {
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${smsWeightedLength(_messageController.text)} / 4096',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _sendSms(context);
                            },
                      icon: const Icon(Icons.send),
                      label: Text(busy ? t.loading : t.send),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.ussdTitle,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _ussdController,
                      maxLength: 99,
                      decoration: InputDecoration(labelText: t.ussdCode),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: busy
                            ? null
                            : () {
                                _sendUssd(context, _ussdController.text);
                              },
                        child: Text(t.send),
                      ),
                    ),
                    if (ussd != null) ...<Widget>[
                      const SizedBox(height: 12),
                      if (ussd.content.isEmpty)
                        Text(
                          t.ussdEmptyNotice,
                          style: Theme.of(context).textTheme.bodySmall,
                        )
                      else
                        SelectableText(ussd.content),
                      if (ussd.needReply) ...<Widget>[
                        const SizedBox(height: 12),
                        TextField(
                          controller: _ussdReplyController,
                          maxLength: 99,
                          decoration: InputDecoration(
                            labelText: t.ussdReplyLabel,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: FilledButton(
                                onPressed: busy
                                    ? null
                                    : () {
                                        _sendUssd(
                                          context,
                                          _ussdReplyController.text,
                                        );
                                      },
                                child: Text(t.replySms),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: busy
                                    ? null
                                    : () {
                                        context.read<SmsBloc>().add(
                                          const UssdCancelRequested(),
                                        );
                                      },
                                child: Text(t.ussdCancel),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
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
