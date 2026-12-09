import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/application/bloc/application_cubit.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/home/bloc/home_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  String _themeLabel(AppLocalizations t, ThemeMode mode) {
    if (mode == ThemeMode.light) {
      return t.light;
    }
    if (mode == ThemeMode.dark) {
      return t.dark;
    }
    return t.system;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final themeModes = <ThemeMode>[ThemeMode.system, ThemeMode.light, ThemeMode.dark];

    return BlocBuilder<ApplicationCubit, ApplicationState>(
      builder: (context, appState) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.settings,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      t.settingsSubtitle,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.palette_outlined),
                        const SizedBox(width: 8),
                        Text(
                          t.appearance,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(t.theme),
                    const SizedBox(height: 8),
                    SegmentedButton<ThemeMode>(
                      segments: themeModes.map((mode) {
                        return ButtonSegment<ThemeMode>(
                          value: mode,
                          label: Text(_themeLabel(t, mode)),
                          icon: Icon(
                            mode == ThemeMode.system
                                ? Icons.brightness_auto
                                : mode == ThemeMode.light
                                    ? Icons.light_mode
                                    : Icons.dark_mode,
                          ),
                        );
                      }).toList(),
                      selected: <ThemeMode>{appState.themeMode},
                      onSelectionChanged: (selection) {
                        if (selection.isEmpty) {
                          return;
                        }
                        context.read<ApplicationCubit>().changeTheme(selection.first);
                      },
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _themeLabel(t, appState.themeMode),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.language_outlined),
                        const SizedBox(width: 8),
                        Text(
                          t.appLanguage,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    RadioGroup<String>(
                      groupValue: appState.locale.languageCode,
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        context.read<ApplicationCubit>().changeLanguage(value);
                        context.read<HomeBloc>().add(HomeLanguageChanged(value));
                      },
                      child: const Column(
                        children: [
                          RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            value: 'en',
                            title: Text('English'),
                          ),
                          RadioListTile<String>(
                            contentPadding: EdgeInsets.zero,
                            value: 'fa',
                            title: Text('فارسی'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
