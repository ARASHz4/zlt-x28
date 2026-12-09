import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class SystemSecurityScreen extends StatefulWidget {
  const SystemSecurityScreen({super.key});

  @override
  State<SystemSecurityScreen> createState() {
    return _SystemSecurityScreenState();
  }
}

class _SystemSecurityScreenState extends State<SystemSecurityScreen> {
  bool _seeded = false;

  @override
  void dispose() {
    super.dispose();
  }

  Future<Map<String, String>?> _showCredDialog(
    BuildContext context, {
    required String title,
    required List<String> labels,
  }) async {
    final t = AppLocalizations.of(context)!;
    final controllers = <String, TextEditingController>{};
    for (final key in labels) {
      controllers[key] = TextEditingController();
    }
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final key in labels) ...[
                  TextField(
                    controller: controllers[key],
                    obscureText:
                        key.contains(t.oldPassword) ||
                        key.contains(t.newPassword) ||
                        key.contains(t.confirmPassword),
                    decoration: InputDecoration(labelText: key),
                  ),
                  const SizedBox(height: 12),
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
                final values = <String, String>{};
                for (final entry in controllers.entries) {
                  values[entry.key] = entry.value.text.trim();
                }
                dialogContext.navigatorPop(values);
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    for (final controller in controllers.values) {
      controller.dispose();
    }
    return result;
  }

  Future<void> _changePassword(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final values = await _showCredDialog(
      context,
      title: t.changePasswordTitle,
      labels: <String>[t.oldPassword, t.newPassword, t.confirmPassword],
    );
    if (values == null || !mounted || !context.mounted) {
      return;
    }
    final oldPass = values[t.oldPassword] ?? '';
    final newPass = values[t.newPassword] ?? '';
    final confirmPass = values[t.confirmPassword] ?? '';
    if (oldPass.isEmpty || newPass.isEmpty || newPass != confirmPass) {
      context.showError(message: t.requiredField);
      return;
    }
    context.read<SystemBloc>().add(
      PasswdChanged(<String, dynamic>{
        'old_passwd': base64Encode(utf8.encode(oldPass)),
        'newPasswd': base64Encode(utf8.encode(newPass)),
        'subcmd': 0,
      }),
    );
  }

  Future<void> _changeUsername(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final values = await _showCredDialog(
      context,
      title: t.changeUsernameTitle,
      labels: <String>[t.oldUsername, t.newUsername, t.confirmUsername],
    );
    if (values == null || !mounted || !context.mounted) {
      return;
    }
    final oldName = values[t.oldUsername] ?? '';
    final newName = values[t.newUsername] ?? '';
    final confirmName = values[t.confirmUsername] ?? '';
    if (oldName.isEmpty || newName.isEmpty || newName != confirmName) {
      context.showError(message: t.requiredField);
      return;
    }
    context.read<SystemBloc>().add(
      UsernameChanged(<String, dynamic>{
        'oldUsername': oldName,
        'newUsername': newName,
        'subcmd': 0,
      }),
    );
  }

  void _seedFromState(SystemState state) {
    if (_seeded || state.loading) {
      return;
    }

    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<SystemBloc, SystemState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'passwd_changed') {
          context.showSnackBar(message: t.passwordChangedMsg);
        }
        if (state.successMessage == 'saved') {
          context.showSnackBar(message: t.saved);
          _seeded = false;
        }
        if (!state.loading) {
          _seedFromState(state);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }
        final busy = state.actionLoading;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<SystemBloc>().add(const SystemRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.securitySettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _changePassword(context);
                            },
                      icon: const Icon(Icons.password_outlined),
                      label: Text(t.changePasswordTitle),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _changeUsername(context);
                            },
                      icon: const Icon(Icons.person_outline),
                      label: Text(t.changeUsernameTitle),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: Localizations.localeOf(context)
                          .languageCode,
                      decoration: InputDecoration(labelText: t.appLanguage),
                      items: const <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: 'en',
                          child: Text('English'),
                        ),
                        DropdownMenuItem<String>(
                          value: 'fa',
                          child: Text('فارسی'),
                        ),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              context.read<SystemBloc>().add(
                                LanguageApplied(value),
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
