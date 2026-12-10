import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/system/bloc/system_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/views/login/login_page.dart';

class SystemDangerScreen extends StatefulWidget {
  const SystemDangerScreen({super.key});

  @override
  State<SystemDangerScreen> createState() {
    return _SystemDangerScreenState();
  }
}

class _SystemDangerScreenState extends State<SystemDangerScreen> {
  bool _seeded = false;
  bool _restoreRebootAsked = false;

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _confirmRestoreFactory(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.restoreFactory),
          content: Text(t.restoreWarning),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop(false);
              },
              child: Text(t.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(dialogContext).colorScheme.error,
                foregroundColor: Theme.of(dialogContext).colorScheme.onError,
              ),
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
      context.read<SystemBloc>().add(const RestoreFactoryRequested());
    }
  }

  Future<void> _confirmRestoreReboot(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          content: Text(t.restoreRebootConfirm),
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
    if (!mounted || !context.mounted) {
      return;
    }
    if (confirm == true) {
      context.read<SystemBloc>().add(
        const SystemRebootRequested(rebootType: 3),
      );
    } else {
      _goToLogin();
    }
  }

  Future<void> _goToLogin() async {
    await SessionStorage().clear();
    if (!mounted) {
      return;
    }
    context.navigatorPushAndRemoveUntil(screen: const LoginPage());
  }

  Future<void> _confirmReboot(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.rebootDevice),
          content: Text(t.rebootConfirm),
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
      context.read<SystemBloc>().add(const SystemRebootRequested());
    }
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
        if (state.successMessage == 'factory_reset') {
          context.showSnackBar(message: t.factoryResetMsg);
          if (!_restoreRebootAsked) {
            _restoreRebootAsked = true;
            _confirmRestoreReboot(context);
          }
        }
        if (state.successMessage == 'reboot') {
          context.showSnackBar(message: 'Reboot command sent');
          if (_restoreRebootAsked) {
            _goToLogin();
          }
        }
        if (state.successMessage == 'exported' && state.exportPath != null) {
          context.showSnackBar(message: '${t.exportedTo}: ${state.exportPath}');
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

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<SystemBloc>().add(const SystemRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.dangerZone,
                subtitle: t.systemTools,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.error,
                          foregroundColor: Theme.of(context)
                              .colorScheme
                              .onError,
                        ),
                        onPressed: state.actionLoading
                            ? null
                            : () {
                                _confirmReboot(context);
                              },
                        icon: const Icon(Icons.restart_alt),
                        label: Text(
                          state.actionLoading ? t.loading : t.rebootDevice,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Theme.of(context).colorScheme.error,
                      ),
                      onPressed: state.actionLoading
                          ? null
                          : () {
                              _confirmRestoreFactory(context);
                            },
                      icon: const Icon(Icons.restore_outlined),
                      label: Text(t.restoreFactory),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SectionCard(
                title: t.configExportImport,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    OutlinedButton.icon(
                      onPressed: state.actionLoading
                          ? null
                          : () {
                              context.read<SystemBloc>().add(
                                const ConfigExportRequested(),
                              );
                            },
                      icon: const Icon(Icons.download_outlined),
                      label: Text(t.exportConfig),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: state.actionLoading
                          ? null
                          : () async {
                              final picked = await FilePicker.pickFiles(
                                type: FileType.any,
                              );
                              if (picked.isEmpty) {
                                return;
                              }
                              final file = picked.first;
                              final path = file.path;
                              if (path == null || !context.mounted) {
                                return;
                              }
                              context.read<SystemBloc>().add(
                                ConfigImportRequested(
                                  path: path,
                                  name: file.name,
                                ),
                              );
                            },
                      icon: const Icon(Icons.upload_outlined),
                      label: Text(t.importConfig),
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
