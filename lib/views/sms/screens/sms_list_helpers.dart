import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/sms_list_response.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

String smsTxt(dynamic value) {
  if (value == null) {
    return '-';
  }
  final text = value.toString().trim();
  if (text.isEmpty) {
    return '-';
  }
  return text;
}

Future<void> showSmsMessageDialog(
  BuildContext context,
  SmsEntry entry, {
  required bool isInbox,
}) async {
  final t = AppLocalizations.of(context)!;
  if (isInbox && entry.isUnread) {
    context.read<SmsBloc>().add(SmsOpened(entry.index));
  }
  await WidgetsBinding.instance.endOfFrame;
  if (!context.mounted) {
    return;
  }
  var drafted = false;
  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return SmsMessageDialog(
        entry: entry,
        isInbox: isInbox,
        onReply: () {
          drafted = true;
          context.read<SmsBloc>().add(
            SmsDraftSet(phone: entry.phoneNumber, message: ''),
          );
        },
        onForward: () {
          drafted = true;
          context.read<SmsBloc>().add(
            SmsDraftSet(phone: '', message: entry.text),
          );
        },
      );
    },
  );
  if (drafted && context.mounted) {
    context.showSnackBar(message: t.draftReady);
  }
}

Future<void> confirmDeleteSms(BuildContext context, SmsEntry entry) async {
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

Widget smsEntryTile(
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
              confirmDeleteSms(context, entry);
            },
    ),
    onTap: () {
      showSmsMessageDialog(context, entry, isInbox: isInbox);
    },
  );
}

Widget smsMessagesCard(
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
                smsEntryTile(context, entry, isInbox: isInbox),
            ],
          ),
  );
}

class SmsMessageDialog extends StatelessWidget {
  const SmsMessageDialog({
    super.key,
    required this.entry,
    required this.isInbox,
    required this.onReply,
    required this.onForward,
  });

  final SmsEntry entry;
  final bool isInbox;
  final VoidCallback onReply;
  final VoidCallback onForward;

  Widget _dialogRow(BuildContext context, String label, String value) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value.isEmpty ? '-' : value,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(entry.phoneNumber.isEmpty ? '-' : entry.phoneNumber),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _dialogRow(context, t.sender, entry.phoneNumber),
            _dialogRow(
              context,
              t.smsTime,
              '${entry.date} ${entry.time}'.trim(),
            ),
            if (isInbox)
              _dialogRow(
                context,
                t.status,
                entry.isUnread ? t.smsUnread : t.smsRead,
              ),
            const SizedBox(height: 12),
            SelectableText(entry.text.isEmpty ? '-' : entry.text),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            context.navigatorPop();
          },
          child: Text(t.confirm),
        ),
        if (isInbox)
          TextButton(
            onPressed: () {
              onReply();
              context.navigatorPop();
            },
            child: Text(t.replySms),
          ),
        TextButton(
          onPressed: () {
            onForward();
            context.navigatorPop();
          },
          child: Text(t.forwardSms),
        ),
      ],
    );
  }
}
