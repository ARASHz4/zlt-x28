import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class SmsPhonebookScreen extends StatefulWidget {
  const SmsPhonebookScreen({super.key});

  @override
  State<SmsPhonebookScreen> createState() {
    return _SmsPhonebookScreenState();
  }
}

class _SmsPhonebookScreenState extends State<SmsPhonebookScreen> {
  bool _seeded = false;

  @override
  void dispose() {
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
        if (state.successMessage == 'phonebook_saved') {
          context.showSnackBar(message: t.phoneBookUpdated);
        }
        if (state.successMessage == 'phonebook_deleted') {
          context.showSnackBar(message: t.contactDeleted);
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
            ],
          ),
        );
      },
    );
  }
}
