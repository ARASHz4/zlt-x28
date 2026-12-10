import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/phone_book.dart';

class SmsPhonebookScreen extends StatefulWidget {
  const SmsPhonebookScreen({super.key});

  @override
  State<SmsPhonebookScreen> createState() {
    return _SmsPhonebookScreenState();
  }
}

class _SmsPhonebookScreenState extends State<SmsPhonebookScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _selectedIds = <String>{};
  String _query = '';
  bool _selecting = false;
  bool _seeded = false;

  @override
  void dispose() {
    _searchController.dispose();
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
    int? maxLength,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      maxLength: maxLength,
      decoration: InputDecoration(labelText: label),
    );
  }

  String _groupLabel(AppLocalizations t, String? value) {
    if (value == 'family') {
      return t.groupFamily;
    }
    if (value == 'friend') {
      return t.groupFriend;
    }
    if (value == 'colleague') {
      return t.groupColleague;
    }
    if (value == 'common') {
      return t.groupCommon;
    }
    return _rawStr(value);
  }

  bool _phoneLike(String value) {
    return RegExp(r'^[\+\d][\d\s\-*#]{0,24}$').hasMatch(value);
  }

  Future<void> _showContactDialog(
    BuildContext context,
    PhoneBookEntry? initial,
  ) async {
    final t = AppLocalizations.of(context)!;
    final nameController = TextEditingController(text: _rawStr(initial?.name));
    final mobileController = TextEditingController(
      text: _rawStr(initial?.mobilNumber),
    );
    final homeController = TextEditingController(
      text: _rawStr(initial?.homeNumber),
    );
    final officeController = TextEditingController(
      text: _rawStr(initial?.officeNumber),
    );
    final emailController = TextEditingController(
      text: _rawStr(initial?.email),
    );
    var groupValue = _rawStr(initial?.group);
    if (!<String>[
      'common',
      'family',
      'friend',
      'colleague',
    ].contains(groupValue)) {
      groupValue = 'common';
    }
    String? errorText;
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
                    _settingTextField(
                      nameController,
                      t.contactName,
                      maxLength: 23,
                    ),
                    const SizedBox(height: 12),
                    _settingTextField(
                      mobileController,
                      t.mobileNumberLabel,
                      maxLength: 25,
                    ),
                    const SizedBox(height: 12),
                    _settingTextField(
                      homeController,
                      t.homeNumber,
                      maxLength: 25,
                    ),
                    const SizedBox(height: 12),
                    _settingTextField(
                      officeController,
                      t.officeNumber,
                      maxLength: 25,
                    ),
                    const SizedBox(height: 12),
                    _settingTextField(
                      emailController,
                      t.emailLabel,
                      maxLength: 99,
                    ),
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
                      initialValue: '1',
                      decoration: InputDecoration(labelText: 'location'),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text(t.storageDevice),
                        ),
                      ],
                      onChanged: null,
                    ),
                    if (errorText != null) ...<Widget>[
                      const SizedBox(height: 8),
                      Text(
                        errorText!,
                        style: TextStyle(
                          color: Theme.of(context2).colorScheme.error,
                        ),
                      ),
                    ],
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
                    final name = nameController.text.trim();
                    final mobile = mobileController.text.trim();
                    final home = homeController.text.trim();
                    final office = officeController.text.trim();
                    final email = emailController.text.trim();
                    String? error;
                    if (name.isEmpty) {
                      error = t.requiredField;
                    } else if (mobile.isEmpty || !_phoneLike(mobile)) {
                      error = t.smsPhoneInvalid;
                    } else if (home.isNotEmpty && !_phoneLike(home)) {
                      error = t.smsPhoneInvalid;
                    } else if (office.isNotEmpty && !_phoneLike(office)) {
                      error = t.smsPhoneInvalid;
                    } else if (email.isNotEmpty && !email.contains('@')) {
                      error = t.invalidNumber;
                    }
                    if (error != null) {
                      setDialogState(() {
                        errorText = error;
                      });
                      return;
                    }
                    dialogContext.navigatorPop(<String, dynamic>{
                      'name': name,
                      'mobilNumber': mobile,
                      'homeNumber': home,
                      'officeNumber': office,
                      'email': email,
                      'group': groupValue,
                      'location': '1',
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
    context.read<SmsBloc>().add(
      PhoneBookSaved(
        subcmd: initial == null ? 0 : 1,
        data: PhoneBookEntry(
          id: initial?.id,
          name: result['name'] ?? '',
          mobilNumber: result['mobilNumber'] ?? '',
          homeNumber: result['homeNumber'] ?? '',
          officeNumber: result['officeNumber'] ?? '',
          email: result['email'] ?? '',
          group: result['group'] ?? '',
          location: result['location'] ?? '',
        ),
      ),
    );
  }

  Future<bool> _confirmAction(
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
          actions: <Widget>[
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

  Future<void> _confirmDeleteContact(
    BuildContext context,
    PhoneBookEntry entry,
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
    if (confirm == true && context.mounted) {
      final id = entry.id ?? '';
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
        _seedFromState(state);
        final busy = state.actionLoading;
        final visible = <PhoneBookEntry>[];
        for (final entry in state.phoneBook) {
          final name = _rawStr(entry.name).toLowerCase();
          final mobile = _rawStr(entry.mobilNumber).toLowerCase();
          if (_query.isEmpty ||
              name.contains(_query) ||
              mobile.contains(_query)) {
            visible.add(entry);
          }
        }
        final allSelected =
            visible.isNotEmpty && _selectedIds.length == visible.length;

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
                title: t.phoneBook,
                subtitle: state.phoneBookMax > 0
                    ? '${state.phoneBookTotal}/${state.phoneBookMax}'
                    : '${state.phoneBookTotal}',
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (state.phoneBook.isNotEmpty)
                      IconButton(
                        tooltip: t.deleteAllSms,
                        icon: const Icon(Icons.delete_sweep_outlined),
                        onPressed: busy
                            ? null
                            : () async {
                                final confirm = await _confirmAction(
                                  context,
                                  title: t.deleteAllSms,
                                  message: t.deleteAllContactsConfirm,
                                );
                                if (!confirm || !context.mounted) {
                                  return;
                                }
                                setState(() {
                                  _selectedIds.clear();
                                  _selecting = false;
                                });
                                context.read<SmsBloc>().add(
                                  PhoneBookAllDeleted(
                                    group: state.phoneBookGroup,
                                  ),
                                );
                              },
                      ),
                    TextButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _showContactDialog(context, null);
                            },
                      icon: const Icon(Icons.person_add_outlined),
                      label: Text(t.addContact),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        labelText: t.searchContacts,
                        prefixIcon: const Icon(Icons.search),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _query = value.trim().toLowerCase();
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      key: ValueKey<String>(
                        'group-${state.phoneBookGroup ?? ''}',
                      ),
                      initialValue: state.phoneBookGroup ?? '',
                      decoration: InputDecoration(labelText: t.group),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '',
                          child: Text(t.groupAll),
                        ),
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
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _selectedIds.clear();
                                _selecting = false;
                              });
                              context.read<SmsBloc>().add(
                                PhoneBookGroupChanged(
                                  value.isEmpty ? null : value,
                                ),
                              );
                            },
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: <Widget>[
                        IconButton(
                          tooltip: t.selectMessages,
                          icon: Icon(
                            _selecting ? Icons.close : Icons.checklist_outlined,
                          ),
                          onPressed: busy || visible.isEmpty
                              ? null
                              : () {
                                  setState(() {
                                    _selecting = !_selecting;
                                    _selectedIds.clear();
                                  });
                                },
                        ),
                        if (_selecting) ...<Widget>[
                          Checkbox(
                            value: allSelected,
                            onChanged: busy
                                ? null
                                : (value) {
                                    setState(() {
                                      _selectedIds.clear();
                                      if (value ?? false) {
                                        for (final entry in visible) {
                                          final id = _rawStr(entry.id);
                                          if (id.isNotEmpty) {
                                            _selectedIds.add(id);
                                          }
                                        }
                                      }
                                    });
                                  },
                          ),
                          Text('${_selectedIds.length}/${visible.length}'),
                          const Spacer(),
                          IconButton(
                            tooltip: t.deleteSelectedSms,
                            icon: const Icon(Icons.delete_outline),
                            onPressed: busy || _selectedIds.isEmpty
                                ? null
                                : () async {
                                    final confirm = await _confirmAction(
                                      context,
                                      title: t.deleteSelectedSms,
                                      message: t.deleteMessageConfirm,
                                    );
                                    if (!confirm || !context.mounted) {
                                      return;
                                    }
                                    final joined = _selectedIds.join(',');
                                    setState(() {
                                      _selectedIds.clear();
                                      _selecting = false;
                                    });
                                    context.read<SmsBloc>().add(
                                      PhoneBookDeleted(joined),
                                    );
                                  },
                          ),
                        ],
                      ],
                    ),
                    if (visible.isEmpty)
                      Text(t.noData)
                    else
                      for (final entry in visible)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: _selecting
                              ? Checkbox(
                                  value: _selectedIds.contains(
                                    _rawStr(entry.id),
                                  ),
                                  onChanged: busy
                                      ? null
                                      : (value) {
                                          setState(() {
                                            final id = _rawStr(entry.id);
                                            if (value ?? false) {
                                              _selectedIds.add(id);
                                            } else {
                                              _selectedIds.remove(id);
                                            }
                                          });
                                        },
                                )
                              : Icon(
                                  _rawStr(entry.location) == '0'
                                      ? Icons.sim_card_outlined
                                      : Icons.person_outline,
                                ),
                          title: Text(_txt(entry.name)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                '${_rawStr(entry.mobilNumber)} • ${_groupLabel(t, entry.group)}',
                              ),
                              if (_rawStr(entry.homeNumber).isNotEmpty ||
                                  _rawStr(entry.officeNumber).isNotEmpty ||
                                  _rawStr(entry.email).isNotEmpty)
                                Text(
                                  <String>[
                                        _rawStr(entry.homeNumber),
                                        _rawStr(entry.officeNumber),
                                        _rawStr(entry.email),
                                      ]
                                      .where((part) {
                                        return part.isNotEmpty;
                                      })
                                      .join(' • '),
                                ),
                            ],
                          ),
                          trailing: _selecting
                              ? null
                              : Wrap(
                                  spacing: 4,
                                  children: <Widget>[
                                    IconButton(
                                      tooltip: t.edit,
                                      icon: const Icon(Icons.edit_outlined),
                                      onPressed: busy
                                          ? null
                                          : () {
                                              _showContactDialog(
                                                context,
                                                entry,
                                              );
                                            },
                                    ),
                                    IconButton(
                                      tooltip: t.delete,
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: busy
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
                          onTap: busy
                              ? null
                              : () {
                                  if (_selecting) {
                                    setState(() {
                                      final id = _rawStr(entry.id);
                                      if (_selectedIds.contains(id)) {
                                        _selectedIds.remove(id);
                                      } else {
                                        _selectedIds.add(id);
                                      }
                                    });
                                    return;
                                  }
                                  _showContactDialog(context, entry);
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
