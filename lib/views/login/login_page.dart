import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/database/settings_storage.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/home/home_shell.dart';
import 'package:zlt_x28/views/login/bloc/login_bloc.dart';
import 'package:zlt_x28/widgets/status_card.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key, this.onLocaleChanged, this.onThemeModeChanged});

  final ValueChanged<Locale>? onLocaleChanged;
  final ValueChanged<ThemeMode>? onThemeModeChanged;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginBloc>(
      create: (context) {
        return LoginBloc(
          settingsStorage: SettingsStorage(),
          sessionStorage: SessionStorage(),
        )..add(const LoginStarted());
      },
      child: _LoginView(
        onLocaleChanged: onLocaleChanged,
        onThemeModeChanged: onThemeModeChanged,
      ),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView({this.onLocaleChanged, this.onThemeModeChanged});

  final ValueChanged<Locale>? onLocaleChanged;
  final ValueChanged<ThemeMode>? onThemeModeChanged;

  @override
  State<_LoginView> createState() {
    return _LoginViewState();
  }
}

class _LoginViewState extends State<_LoginView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _ipController = TextEditingController();
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  bool _obscure = true;
  bool _rememberPassword = false;
  final FocusNode _userFocus = FocusNode();
  final FocusNode _passFocus = FocusNode();
  bool _didSyncControllers = false;

  @override
  void dispose() {
    _ipController.dispose();
    _userController.dispose();
    _passController.dispose();
    _userFocus.dispose();
    _passFocus.dispose();
    super.dispose();
  }

  void _syncControllers(LoginState state) {
    if (_didSyncControllers) {
      return;
    }
    _ipController.text = state.host;
    _userController.text = state.username;
    _passController.text = state.password;
    _rememberPassword = state.rememberPassword;
    _didSyncControllers = true;
  }

  void _submit(BuildContext context, LoginState state) {
    context.dismissKeyboard();
    if (!_formKey.currentState!.validate()) {
      return;
    }
    context.read<LoginBloc>().add(
      LoginSubmitted(
        host: _ipController.text.trim(),
        username: _userController.text.trim(),
        password: _passController.text,
        rememberPassword: _rememberPassword,
        languageCode: state.languageCode,
      ),
    );
  }

  InputDecoration _fieldDecoration(
    String label,
    IconData icon, {
    String? hint,
    Widget? suffix,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: Theme.of(context).colorScheme.surfaceContainerHighest
          .withValues(alpha: 0.45),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.primary,
          width: 1.5,
        ),
      ),
      prefixIcon: Icon(icon),
      suffixIcon: suffix,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocConsumer<LoginBloc, LoginState>(
      listener: (context, state) {
        if (!_didSyncControllers && !state.loading) {
          _syncControllers(state);
          widget.onLocaleChanged?.call(Locale(state.languageCode));
          setState(() {});
        }
        if (state.autoNavigateToHome && state.savedSession != null) {
          context.read<LoginBloc>().add(const LoginAutoNavigationConsumed());
          context.navigatorPushReplacement(
            screen: HomeShell(
              sessionUser: state.savedSession!,
              onLocaleChanged: widget.onLocaleChanged,
              onThemeModeChanged: widget.onThemeModeChanged,
            ),
          );
        }
      },
      builder: (context, state) {
        if (!_didSyncControllers && state.host.isNotEmpty) {
          _syncControllers(state);
        }

        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  theme.colorScheme.primaryContainer.withValues(alpha: 0.55),
                  theme.colorScheme.surface,
                ],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                    shrinkWrap: true,
                    children: [
                      Align(
                        alignment: Alignment.centerRight,
                        child: PopupMenuButton<String>(
                          tooltip: t.language,
                          initialValue: state.languageCode,
                          onSelected: (v) {
                            widget.onLocaleChanged?.call(Locale(v));
                            context.read<LoginBloc>().add(
                              LoginLanguageChanged(v),
                            );
                          },
                          itemBuilder: (context) {
                            return const [
                              PopupMenuItem<String>(
                                value: 'en',
                                child: Text('English'),
                              ),
                              PopupMenuItem<String>(
                                value: 'fa',
                                child: Text('فارسی'),
                              ),
                            ];
                          },
                          icon: const Icon(Icons.language),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primaryContainer,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Icon(
                            Icons.router_rounded,
                            size: 40,
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        t.appTitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        t.homeSubtitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 350),
                        curve: Curves.easeOut,
                        builder: (context, value, child) {
                          return Opacity(
                            opacity: value,
                            child: Transform.translate(
                              offset: Offset(0, (1 - value) * 14),
                              child: child,
                            ),
                          );
                        },
                        child: Card(
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                            side: BorderSide(
                              color: theme.colorScheme.outlineVariant,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    t.loginTitle,
                                    style: theme.textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  TextFormField(
                                    controller: _ipController,
                                    decoration: _fieldDecoration(
                                      t.hostLabel,
                                      Icons.lan_outlined,
                                      hint: t.hostHint,
                                    ),
                                    keyboardType: TextInputType.url,
                                    textInputAction: TextInputAction.next,
                                    autofillHints: const <String>[
                                      AutofillHints.url,
                                    ],
                                    onFieldSubmitted: (_) {
                                      _userFocus.requestFocus();
                                    },
                                    validator: (v) {
                                      if (v == null || v.trim().isEmpty) {
                                        return t.requiredField;
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 14),
                                  TextFormField(
                                    controller: _userController,
                                    focusNode: _userFocus,
                                    decoration: _fieldDecoration(
                                      t.usernameLabel,
                                      Icons.person_outline,
                                    ),
                                    textInputAction: TextInputAction.next,
                                    autofillHints: const <String>[
                                      AutofillHints.username,
                                    ],
                                    onFieldSubmitted: (_) {
                                      _passFocus.requestFocus();
                                    },
                                    validator: (v) {
                                      if (v == null || v.trim().isEmpty) {
                                        return t.requiredField;
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 14),
                                  TextFormField(
                                    controller: _passController,
                                    focusNode: _passFocus,
                                    obscureText: _obscure,
                                    decoration: _fieldDecoration(
                                      t.passwordLabel,
                                      Icons.lock_outline,
                                      suffix: IconButton(
                                        tooltip: _obscure
                                            ? t.viewPassword
                                            : t.hidePassword,
                                        onPressed: () {
                                          setState(() {
                                            _obscure = !_obscure;
                                          });
                                        },
                                        icon: Icon(
                                          _obscure
                                              ? Icons.visibility
                                              : Icons.visibility_off,
                                        ),
                                      ),
                                    ),
                                    textInputAction: TextInputAction.done,
                                    autofillHints: const <String>[
                                      AutofillHints.password,
                                    ],
                                    onFieldSubmitted: (_) {
                                      if (!state.loading) {
                                        _submit(context, state);
                                      }
                                    },
                                    validator: (v) {
                                      if (v == null || v.isEmpty) {
                                        return t.requiredField;
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 4),
                                  CheckboxListTile(
                                    contentPadding: EdgeInsets.zero,
                                    visualDensity: VisualDensity.compact,
                                    value: _rememberPassword,
                                    onChanged: (v) {
                                      setState(() {
                                        _rememberPassword = v ?? false;
                                      });
                                    },
                                    title: Text(t.rememberPassword),
                                    controlAffinity:
                                        ListTileControlAffinity.leading,
                                  ),
                                  const SizedBox(height: 12),
                                  FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      minimumSize: const Size.fromHeight(52),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                    ),
                                    onPressed: state.loading
                                        ? null
                                        : () {
                                            _submit(context, state);
                                          },
                                    icon: state.loading
                                        ? const SizedBox(
                                            width: 18,
                                            height: 18,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : const Icon(Icons.login),
                                    label: Text(
                                      state.loading ? t.loading : t.loginButton,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (state.errorMessage != null) ...[
                        const SizedBox(height: 16),
                        StatusCard(
                          color: Colors.red,
                          title: t.errorTitle,
                          message: state.errorMessage!,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
