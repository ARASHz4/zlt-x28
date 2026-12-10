import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/sms_list.dart';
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

bool smsPhoneValid(String value) {
  return RegExp(r'^[\d\+]\d{1,30}$').hasMatch(value.trim());
}

int smsWeightedLength(String value) {
  var length = 0;
  for (final rune in value.runes) {
    length += rune <= 127 ? 1 : 2;
  }
  return length;
}

bool smsHasEmoji(String value) {
  for (final rune in value.runes) {
    if (rune > 0xFFFF) {
      return true;
    }
  }
  return false;
}

String? smsComposeError(AppLocalizations t, String phone, String message) {
  if (!smsPhoneValid(phone)) {
    return t.smsPhoneInvalid;
  }
  if (smsHasEmoji(message)) {
    return t.smsEmojiNotAllowed;
  }
  if (smsWeightedLength(message) > 4096) {
    return t.smsTooLong;
  }
  return null;
}

Future<void> showSmsComposeDialog(
  BuildContext context, {
  required String initialPhone,
  required String initialMessage,
}) async {
  final t = AppLocalizations.of(context)!;
  final phoneController = TextEditingController(text: initialPhone);
  final messageController = TextEditingController(text: initialMessage);
  String? errorText;
  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(t.sendSmsTitle),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(labelText: t.phoneNumber),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: messageController,
                    minLines: 3,
                    maxLines: 5,
                    decoration: InputDecoration(labelText: t.message),
                  ),
                  if (errorText != null) ...<Widget>[
                    const SizedBox(height: 8),
                    Text(
                      errorText!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  dialogContext.navigatorPop();
                },
                child: Text(t.cancel),
              ),
              FilledButton(
                onPressed: () {
                  final phone = phoneController.text.trim();
                  final message = messageController.text.trim();
                  final error = smsComposeError(t, phone, message);
                  if (error != null) {
                    setDialogState(() {
                      errorText = error;
                    });
                    return;
                  }
                  context.read<SmsBloc>().add(
                    SmsSent(number: phone, message: message),
                  );
                  dialogContext.navigatorPop();
                },
                child: Text(t.send),
              ),
            ],
          );
        },
      );
    },
  );
  phoneController.dispose();
  messageController.dispose();
}

Future<void> showSmsMessageDialog(
  BuildContext context,
  SmsEntry entry, {
  required bool isInbox,
}) async {
  final t = AppLocalizations.of(context)!;
  final bloc = context.read<SmsBloc>();
  if (isInbox && entry.isUnread) {
    bloc.add(SmsOpened(entry.index));
  }
  await WidgetsBinding.instance.endOfFrame;
  if (!context.mounted) {
    return;
  }
  var drafted = false;
  var editRequested = false;
  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return SmsMessageDialog(
        entry: entry,
        isInbox: isInbox,
        sendFull: bloc.state.sendFull,
        onReply: () {
          drafted = true;
          bloc.add(SmsDraftSet(phone: entry.phoneNumber, message: ''));
        },
        onForward: () {
          drafted = true;
          bloc.add(SmsDraftSet(phone: '', message: entry.text));
        },
        onEdit: () {
          editRequested = true;
        },
      );
    },
  );
  if (!context.mounted) {
    return;
  }
  if (editRequested) {
    if (bloc.state.sendFull) {
      context.showError(message: t.smsOutboxFull);
      return;
    }
    await showSmsComposeDialog(
      context,
      initialPhone: entry.phoneNumber,
      initialMessage: entry.text,
    );
    return;
  }
  if (drafted && context.mounted) {
    context.showSnackBar(message: t.draftReady);
  }
}

Future<bool> confirmSmsAction(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  final t = AppLocalizations.of(context)!;
  final confirm = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: Text(title),
        content: Text(message),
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
  return confirm ?? false;
}

Future<void> confirmDeleteSms(
  BuildContext context,
  SmsEntry entry, {
  required int subcmd,
}) async {
  final t = AppLocalizations.of(context)!;
  final confirm = await confirmSmsAction(
    context,
    title: t.deleteMessage,
    message: t.deleteMessageConfirm,
  );
  if (confirm && context.mounted) {
    context.read<SmsBloc>().add(SmsDeleted(entry.index, subcmd: subcmd));
  }
}

Widget smsEntryTile(
  BuildContext context,
  SmsEntry entry, {
  required bool isInbox,
  required int subcmd,
  bool selecting = false,
  bool selected = false,
  VoidCallback? onToggleSelect,
}) {
  final t = AppLocalizations.of(context)!;
  final theme = Theme.of(context);
  final busy = context.read<SmsBloc>().state.actionLoading;
  final unread = isInbox && entry.isUnread;
  return ListTile(
    contentPadding: EdgeInsets.zero,
    leading: selecting
        ? Checkbox(
            value: selected,
            onChanged: busy
                ? null
                : (value) {
                    if (onToggleSelect != null) {
                      onToggleSelect();
                    }
                  },
          )
        : Icon(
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
        if (!isInbox && entry.flag != '1')
          Text(
            t.smsSendFailed,
            style: TextStyle(color: theme.colorScheme.error),
          ),
      ],
    ),
    trailing: selecting
        ? null
        : IconButton(
            tooltip: t.deleteMessage,
            icon: const Icon(Icons.delete_outline),
            onPressed: busy
                ? null
                : () {
                    confirmDeleteSms(context, entry, subcmd: subcmd);
                  },
          ),
    onTap: () {
      if (selecting) {
        if (onToggleSelect != null) {
          onToggleSelect();
        }
        return;
      }
      showSmsMessageDialog(context, entry, isInbox: isInbox);
    },
  );
}

class SmsMessagesCard extends StatefulWidget {
  const SmsMessagesCard({
    super.key,
    required this.title,
    required this.entries,
    required this.isInbox,
    this.bannerText,
  });

  final String title;
  final List<SmsEntry> entries;
  final bool isInbox;
  final String? bannerText;

  @override
  State<SmsMessagesCard> createState() {
    return _SmsMessagesCardState();
  }
}

class _SmsMessagesCardState extends State<SmsMessagesCard> {
  final Set<String> _selected = <String>{};
  bool _selecting = false;

  int get _subcmd {
    return widget.isInbox ? 0 : 1;
  }

  void _toggleSelect(String index) {
    setState(() {
      if (_selected.contains(index)) {
        _selected.remove(index);
      } else {
        _selected.add(index);
      }
    });
  }

  Future<void> _deleteSelected(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final joined = _selected.join(',');
    final confirm = await confirmSmsAction(
      context,
      title: t.deleteSelectedSms,
      message: t.deleteMessageConfirm,
    );
    if (!confirm || !context.mounted) {
      return;
    }
    setState(() {
      _selected.clear();
      _selecting = false;
    });
    context.read<SmsBloc>().add(SmsDeleted(joined, subcmd: _subcmd));
  }

  Future<void> _deleteAll(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await confirmSmsAction(
      context,
      title: t.deleteAllSms,
      message: t.deleteAllSmsConfirm,
    );
    if (!confirm || !context.mounted) {
      return;
    }
    setState(() {
      _selected.clear();
      _selecting = false;
    });
    context.read<SmsBloc>().add(SmsDeleted('DELETE ALL', subcmd: _subcmd));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final busy = context.read<SmsBloc>().state.actionLoading;
    var hasUnread = false;
    for (final entry in widget.entries) {
      if (entry.isUnread) {
        hasUnread = true;
      }
    }
    final allSelected =
        widget.entries.isNotEmpty && _selected.length == widget.entries.length;
    return SectionCard(
      title: widget.title,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (widget.entries.isNotEmpty)
            IconButton(
              tooltip: t.selectMessages,
              icon: Icon(_selecting ? Icons.close : Icons.checklist_outlined),
              onPressed: busy
                  ? null
                  : () {
                      setState(() {
                        _selecting = !_selecting;
                        _selected.clear();
                      });
                    },
            ),
          if (widget.entries.isNotEmpty)
            IconButton(
              tooltip: t.deleteAllSms,
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: busy
                  ? null
                  : () {
                      _deleteAll(context);
                    },
            ),
          if (widget.isInbox && hasUnread)
            IconButton(
              tooltip: t.markAllRead,
              icon: const Icon(Icons.done_all),
              onPressed: busy
                  ? null
                  : () {
                      context.read<SmsBloc>().add(const SmsAllReadRequested());
                    },
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (widget.bannerText != null && widget.bannerText!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: <Widget>[
                  Icon(
                    Icons.warning_amber_outlined,
                    color: theme.colorScheme.error,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.bannerText!,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                ],
              ),
            ),
          if (_selecting && widget.entries.isNotEmpty)
            Row(
              children: <Widget>[
                Checkbox(
                  value: allSelected,
                  onChanged: busy
                      ? null
                      : (value) {
                          setState(() {
                            if (value ?? false) {
                              _selected.clear();
                              for (final entry in widget.entries) {
                                _selected.add(entry.index);
                              }
                            } else {
                              _selected.clear();
                            }
                          });
                        },
                ),
                Text('${_selected.length}/${widget.entries.length}'),
                const Spacer(),
                if (widget.isInbox)
                  IconButton(
                    tooltip: t.markSelectedRead,
                    icon: const Icon(Icons.mark_email_read_outlined),
                    onPressed: busy || _selected.isEmpty
                        ? null
                        : () {
                            context.read<SmsBloc>().add(
                              SmsMarkReadRequested(_selected.join(',')),
                            );
                            setState(() {
                              _selected.clear();
                              _selecting = false;
                            });
                          },
                  ),
                IconButton(
                  tooltip: t.deleteSelectedSms,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: busy || _selected.isEmpty
                      ? null
                      : () {
                          _deleteSelected(context);
                        },
                ),
              ],
            ),
          if (widget.entries.isEmpty)
            Text(t.noSms)
          else
            for (final entry in widget.entries)
              smsEntryTile(
                context,
                entry,
                isInbox: widget.isInbox,
                subcmd: _subcmd,
                selecting: _selecting,
                selected: _selected.contains(entry.index),
                onToggleSelect: () {
                  _toggleSelect(entry.index);
                },
              ),
        ],
      ),
    );
  }
}

class SmsMessageDialog extends StatelessWidget {
  const SmsMessageDialog({
    super.key,
    required this.entry,
    required this.isInbox,
    required this.sendFull,
    required this.onReply,
    required this.onForward,
    required this.onEdit,
  });

  final SmsEntry entry;
  final bool isInbox;
  final bool sendFull;
  final VoidCallback onReply;
  final VoidCallback onForward;
  final VoidCallback onEdit;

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
              )
            else
              _dialogRow(
                context,
                t.status,
                entry.flag == '1' ? t.smsSentOk : t.smsSendFailed,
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
        if (isInbox)
          TextButton(
            onPressed: () {
              onForward();
              context.navigatorPop();
            },
            child: Text(t.forwardSms),
          ),
        if (!isInbox)
          TextButton(
            onPressed: () {
              onEdit();
              context.navigatorPop();
            },
            child: Text(t.editSms),
          ),
      ],
    );
  }
}
