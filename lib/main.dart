import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:zlt_x28/application/bloc/application_cubit.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/database/settings_storage.dart';
import 'package:zlt_x28/http/session_guard.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/login/login_page.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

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

class _MyAppView extends StatefulWidget {
  const _MyAppView();

  @override
  State<_MyAppView> createState() {
    return _MyAppViewState();
  }
}

class _MyAppViewState extends State<_MyAppView> {
  StreamSubscription<void>? _expirySubscription;

  @override
  void initState() {
    super.initState();
    _expirySubscription = SessionGuard.onExpired.listen((_) {
      _handleSessionExpired();
    });
  }

  @override
  void dispose() {
    _expirySubscription?.cancel();
    super.dispose();
  }

  Future<void> _handleSessionExpired() async {
    await SessionStorage().clear();
    final navigator = appNavigatorKey.currentState;
    if (navigator == null || !mounted) {
      return;
    }
    navigator.pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (context) {
          return LoginPage(
            onLocaleChanged: (locale) {
              context.read<ApplicationCubit>().changeLanguage(
                locale.languageCode,
              );
            },
            onThemeModeChanged: (mode) {
              context.read<ApplicationCubit>().changeTheme(mode);
            },
          );
        },
      ),
      (route) {
        return false;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ApplicationCubit, ApplicationState>(
      builder: (context, state) {
        return MaterialApp(
          navigatorKey: appNavigatorKey,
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
              context.read<ApplicationCubit>().changeLanguage(
                locale.languageCode,
              );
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
