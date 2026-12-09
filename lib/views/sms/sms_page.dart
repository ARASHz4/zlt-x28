import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/sms_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/sms_list_response.dart';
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

  Future<void> _confirmDelete(BuildContext context, SmsEntry entry) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.deleteMessage),
          content: Text(t.deleteMessageConfirm),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop(false);
              },
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () {
                dialogContext.navigatorPop(true);
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    if (confirm == true && context.mounted) {
      context.read<SmsBloc>().add(SmsDeleted(entry.index));
    }
  }

  Future<void> _openEntry(
    BuildContext context,
    SmsEntry entry, {
    required bool isInbox,
  }) async {
    final t = AppLocalizations.of(context)!;
    if (isInbox && entry.isUnread) {
      context.read<SmsBloc>().add(SmsOpened(entry.index));
    }
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(entry.phoneNumber.isEmpty ? '-' : entry.phoneNumber),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                InfoRow(label: t.sender, value: _txt(entry.phoneNumber)),
                InfoRow(
                  label: t.smsTime,
                  value: _txt('${entry.date} ${entry.time}').trim(),
                ),
                if (isInbox)
                  InfoRow(
                    label: t.status,
                    value: entry.isUnread ? t.smsUnread : t.smsRead,
                  ),
                const SizedBox(height: 12),
                SelectableText(entry.text.isEmpty ? '-' : entry.text),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop();
              },
              child: Text(t.confirm),
            ),
            if (isInbox)
              TextButton(
                onPressed: () {
                  _phoneController.text = entry.phoneNumber;
                  dialogContext.navigatorPop();
                },
                child: Text(t.replySms),
              ),
            TextButton(
              onPressed: () {
                _messageController.text = entry.text;
                dialogContext.navigatorPop();
              },
              child: Text(t.forwardSms),
            ),
          ],
        );
      },
    );
  }

  Widget _entryTile(
    BuildContext context,
    SmsEntry entry, {
    required bool isInbox,
  }) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final busy = context.read<SmsBloc>().state.actionLoading;
    final unread = isInbox && entry.isUnread;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        unread ? Icons.mark_chat_unread_outlined : Icons.sms_outlined,
        color: unread ? theme.colorScheme.error : null,
      ),
      title: Text(
        entry.phoneNumber.isEmpty ? '-' : entry.phoneNumber,
        style: unread ? const TextStyle(fontWeight: FontWeight.w700) : null,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(entry.text, maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text(
            '${entry.date} ${entry.time}'.trim(),
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
      trailing: IconButton(
        tooltip: t.deleteMessage,
        icon: const Icon(Icons.delete_outline),
        onPressed: busy
            ? null
            : () {
                _confirmDelete(context, entry);
              },
      ),
      onTap: () {
        _openEntry(context, entry, isInbox: isInbox);
      },
    );
  }

  Widget _messagesCard(
    BuildContext context, {
    required String title,
    required List<SmsEntry> entries,
    required bool isInbox,
  }) {
    final t = AppLocalizations.of(context)!;
    var hasUnread = false;
    for (final entry in entries) {
      if (entry.isUnread) {
        hasUnread = true;
      }
    }
    return SectionCard(
      title: title,
      trailing: isInbox && hasUnread
          ? IconButton(
              tooltip: t.markAllRead,
              icon: const Icon(Icons.done_all),
              onPressed: () {
                context.read<SmsBloc>().add(const SmsAllReadRequested());
              },
            )
          : null,
      child: entries.isEmpty
          ? Text(t.noSms)
          : Column(
              children: [
                for (final entry in entries)
                  _entryTile(context, entry, isInbox: isInbox),
              ],
            ),
    );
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
        if (state.successMessage == 'sms_deleted') {
          context.showSnackBar(message: t.smsDeleted);
        }
        if (state.successMessage == 'sms_read_all') {
          context.showSnackBar(message: t.smsMarkedRead);
        }
        if (state.successMessage == 'ussd_sent') {
          context.showSnackBar(message: 'USSD command sent');
          UiHelpers.showJsonDialog(
            context,
            title: t.ussdTitle,
            data: state.ussdResult,
          );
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
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.smsInboxInfo,
                      data: state.smsInfo,
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: t.smsUnread,
                      value: _txt(state.smsInfo['local_unread']),
                    ),
                    InfoRow(
                      label: 'Inbox Unread',
                      value: _txt(state.smsInfo['sms_unread_nums']),
                    ),
                    InfoRow(
                      label: 'Inbox Count',
                      value: _txt(state.smsInfo['sms_dev_unread_num']),
                    ),
                    InfoRow(
                      label: 'Outbox Count',
                      value: _txt(state.smsInfo['sms_dev_outbox_num']),
                    ),
                    InfoRow(
                      label: 'Drafts',
                      value: _txt(state.smsInfo['sms_dev_drafts_num']),
                    ),
                  ],
                ),
              ),
              _messagesCard(
                context,
                title: t.smsInbox,
                entries: state.inbox,
                isInbox: true,
              ),
              _messagesCard(
                context,
                title: t.smsOutbox,
                entries: state.outbox,
                isInbox: false,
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
