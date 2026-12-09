import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:zlt_x28/application/bloc/application_cubit.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/database/settings_storage.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/login/login_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SessionStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ApplicationCubit>(
      create: (context) {
        return ApplicationCubit(SettingsStorage())..load();
      },
      child: const _MyAppView(),
    );
  }
}

class _MyAppView extends StatelessWidget {
  const _MyAppView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ApplicationCubit, ApplicationState>(
      builder: (context, state) {
        return MaterialApp(
          onGenerateTitle: (context) {
            return AppLocalizations.of(context)?.appTitle ?? 'ZLT X28';
          },
          debugShowCheckedModeBanner: false,
          locale: state.locale,
          themeMode: state.themeMode,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: LoginPage(
            onLocaleChanged: (locale) {
              context.read<ApplicationCubit>().changeLanguage(locale.languageCode);
            },
            onThemeModeChanged: (mode) {
              context.read<ApplicationCubit>().changeTheme(mode);
            },
          ),
        );
      },
    );
  }
}
