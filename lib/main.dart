import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:zlt_x28/application/bloc/application_cubit.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/database/settings_storage.dart';
import 'package:zlt_x28/http/auth_api.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/session_guard.dart';
import 'package:zlt_x28/models/session_user.dart';
import 'package:zlt_x28/views/home/home_shell.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/login/login_page.dart';

final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SessionStorage.init();
  runApp(const MyApp());
}

ThemeData _buildAppTheme(ColorScheme scheme) {
  final cardShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  );
  final fieldShape = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: scheme.outlineVariant),
  );
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    cardTheme: CardThemeData(shape: cardShape, elevation: 0),
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
      border: fieldShape,
      enabledBorder: fieldShape,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: scheme.primary, width: 1.5),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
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

  Future<SessionUser?> _tryRenewSession() async {
    try {
      final storage = SessionStorage();
      final saved = storage.read();
      if (saved == null || saved.sessionId.isEmpty) {
        return null;
      }
      final client = BaseHttpClient(host: saved.host);
      client.setSession(
        sessionId: saved.sessionId,
        language: saved.language,
        token: saved.token,
      );
      final authApi = AuthApi(client);
      final resetRes = saved.token.isEmpty
          ? null
          : await authApi.resetLoginTime();
      final resetToken = resetRes?.data?.token ?? '';
      if (resetRes != null && resetRes.isSuccess && resetToken.isNotEmpty) {
        final updated = saved.copyWith(token: resetToken);
        await storage.save(updated);
        return updated;
      }
      if (saved.password.isNotEmpty && saved.username.isNotEmpty) {
        final loginRes = await authApi.login(
          username: saved.username,
          password: saved.password,
        );
        final result = loginRes.data;
        if (loginRes.isSuccess &&
            result != null &&
            (result.sessionId ?? '').isNotEmpty) {
          final updated = SessionUser(
            host: saved.host,
            username: saved.username,
            password: saved.password,
            sessionId: result.sessionId ?? saved.sessionId,
            token: result.token ?? '',
            auth: result.auth ?? saved.auth,
            userLevel: result.userLevel ?? saved.userLevel,
            language: saved.language,
            rawLoginResponse: result.raw,
            updatedAtIso: DateTime.now().toIso8601String(),
          );
          await storage.save(updated);
          return updated;
        }
      }
    } catch (_) {
      // Silent renewal is best-effort; fall back to the login screen below.
    }
    return null;
  }

  Future<void> _handleSessionExpired() async {
    final renewed = await _tryRenewSession();
    if (!mounted) {
      return;
    }
    final navigator = appNavigatorKey.currentState;
    if (navigator == null) {
      return;
    }
    if (renewed != null) {
      SessionGuard.reset();
      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (context) {
            return HomeShell(
              sessionUser: renewed,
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
      return;
    }
    await SessionStorage().clear();
    if (!mounted) {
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
          theme: _buildAppTheme(ColorScheme.fromSeed(seedColor: Colors.teal)),
          darkTheme: _buildAppTheme(
            ColorScheme.fromSeed(
              seedColor: Colors.teal,
              brightness: Brightness.dark,
            ),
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
