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

class _SmsView extends StatefulWidget {
  const _SmsView();

  @override
  State<_SmsView> createState() {
    return _SmsViewState();
  }
}

class _SmsViewState extends State<_SmsView> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _dmCscaController = TextEditingController();
  final TextEditingController _maxSizeController = TextEditingController();
  final TextEditingController _redirectPhoneController =
      TextEditingController();
  bool _smsSwOn = false;
  bool _smscEnabled = false;
  bool _redirectSwOn = false;
  bool _settingSeeded = false;
  final TextEditingController _messageController = TextEditingController();
  final TextEditingController _ussdController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _dmCscaController.dispose();
    _maxSizeController.dispose();
    _redirectPhoneController.dispose();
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

  Future<void> _showContactDialog(
    BuildContext context,
    Map<String, dynamic>? initial,
  ) async {
    final t = AppLocalizations.of(context)!;
    final nameController = TextEditingController(
      text: _rawStr(initial?['name']),
    );
    final mobileController = TextEditingController(
      text: _rawStr(initial?['mobilNumber']),
    );
    final homeController = TextEditingController(
      text: _rawStr(initial?['homeNumber']),
    );
    final officeController = TextEditingController(
      text: _rawStr(initial?['officeNumber']),
    );
    final emailController = TextEditingController(
      text: _rawStr(initial?['email']),
    );
    var groupValue = _rawStr(initial?['group']);
    if (!<String>[
      'common',
      'family',
      'friend',
      'colleague',
    ].contains(groupValue)) {
      groupValue = 'common';
    }
    var locationValue = _rawStr(initial?['location']);
    if (locationValue != '0' && locationValue != '1') {
      locationValue = '1';
    }
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(initial == null ? t.addContact : t.edit),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _settingTextField(nameController, t.contactName),
                    const SizedBox(height: 12),
                    _settingTextField(mobileController, t.mobileNumberLabel),
                    const SizedBox(height: 12),
                    _settingTextField(homeController, t.homeNumber),
                    const SizedBox(height: 12),
                    _settingTextField(officeController, t.officeNumber),
                    const SizedBox(height: 12),
                    _settingTextField(emailController, t.emailLabel),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: groupValue,
                      decoration: InputDecoration(labelText: 'group'),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: 'common',
                          child: Text(t.groupCommon),
                        ),
                        DropdownMenuItem<String>(
                          value: 'family',
                          child: Text(t.groupFamily),
                        ),
                        DropdownMenuItem<String>(
                          value: 'friend',
                          child: Text(t.groupFriend),
                        ),
                        DropdownMenuItem<String>(
                          value: 'colleague',
                          child: Text(t.groupColleague),
                        ),
                      ],
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setDialogState(() {
                          groupValue = value;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: locationValue,
                      decoration: InputDecoration(labelText: 'location'),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text(t.storageDevice),
                        ),
                        DropdownMenuItem<String>(
                          value: '0',
                          child: Text(t.storageSim),
                        ),
                      ],
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setDialogState(() {
                          locationValue = value;
                        });
                      },
                    ),
                  ],
                ),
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
                    dialogContext.navigatorPop(<String, dynamic>{
                      'name': nameController.text.trim(),
                      'mobilNumber': mobileController.text.trim(),
                      'homeNumber': homeController.text.trim(),
                      'officeNumber': officeController.text.trim(),
                      'email': emailController.text.trim(),
                      'group': groupValue,
                      'location': locationValue,
                    });
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    nameController.dispose();
    mobileController.dispose();
    homeController.dispose();
    officeController.dispose();
    emailController.dispose();
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final data = <String, dynamic>{...result};
    if (initial != null && initial['Id'] != null) {
      data['Id'] = initial['Id'];
    }
    context.read<SmsBloc>().add(
      PhoneBookSaved(subcmd: initial == null ? 0 : 1, data: data),
    );
  }

  Future<void> _confirmDeleteContact(
    BuildContext context,
    dynamic entry,
  ) async {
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
    if (confirm == true && context.mounted && entry is Map) {
      final id = entry['Id']?.toString() ?? '';
      if (id.isNotEmpty) {
        context.read<SmsBloc>().add(PhoneBookDeleted(id));
      }
    }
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
    if (isInbox && entry.isUnread) {
      context.read<SmsBloc>().add(SmsOpened(entry.index));
    }
    // Let the tap gesture finish its hit-test pass before inserting the
    // dialog route, otherwise the new route can be hit-tested before its
    // first layout ("Cannot hit test a render box with no size").
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted || !context.mounted) {
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return SmsMessageDialog(
          entry: entry,
          isInbox: isInbox,
          onReply: () {
            _phoneController.text = entry.phoneNumber;
          },
          onForward: () {
            _messageController.text = entry.text;
          },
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
        if (state.successMessage == 'sms_setting_updated') {
          context.showSnackBar(message: t.smsSettingUpdated);
          _settingSeeded = false;
        }
        if (state.successMessage == 'phonebook_saved') {
          context.showSnackBar(message: t.phoneBookUpdated);
        }
        if (state.successMessage == 'phonebook_deleted') {
          context.showSnackBar(message: t.contactDeleted);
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

        if (!_settingSeeded) {
          _seedSetting(state);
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
                title: t.phoneBook,
                subtitle: '${state.phoneBookTotal}',
                trailing: TextButton.icon(
                  onPressed: state.actionLoading
                      ? null
                      : () {
                          _showContactDialog(context, null);
                        },
                  icon: const Icon(Icons.person_add_outlined),
                  label: Text(t.addContact),
                ),
                child: state.phoneBook.isEmpty
                    ? Text(t.noData)
                    : Column(
                        children: [
                          for (final entry in state.phoneBook)
                            if (entry is Map)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: const Icon(Icons.person_outline),
                                title: Text(_txt(entry['name'])),
                                subtitle: Text(
                                  '${_rawStr(entry['mobilNumber'])} ${_rawStr(entry['group'])}',
                                ),
                                trailing: Wrap(
                                  spacing: 4,
                                  children: [
                                    IconButton(
                                      tooltip: t.edit,
                                      icon: const Icon(Icons.edit_outlined),
                                      onPressed: state.actionLoading
                                          ? null
                                          : () {
                                              _showContactDialog(
                                                context,
                                                Map<String, dynamic>.from(
                                                  entry,
                                                ),
                                              );
                                            },
                                    ),
                                    IconButton(
                                      tooltip: t.delete,
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: state.actionLoading
                                          ? null
                                          : () {
                                              _confirmDeleteContact(
                                                context,
                                                entry,
                                              );
                                            },
                                    ),
                                  ],
                                ),
                                onTap: state.actionLoading
                                    ? null
                                    : () {
                                        _showContactDialog(
                                          context,
                                          Map<String, dynamic>.from(entry),
                                        );
                                      },
                              ),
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
