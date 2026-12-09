import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/database/settings_storage.dart';
import 'package:zlt_x28/http/auth_api.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/session_guard.dart';
import 'package:zlt_x28/models/session_user.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc({required this._settingsStorage, required this._sessionStorage})
    : super(const LoginState.initial()) {
    on<LoginStarted>(_onStarted);
    on<LoginLanguageChanged>(_onLanguageChanged);
    on<LoginSubmitted>(_onSubmitted);
    on<LoginAutoNavigationConsumed>(_onAutoNavigationConsumed);
  }

  final SettingsStorage _settingsStorage;
  final SessionStorage _sessionStorage;

  Future<void> _onStarted(LoginStarted event, Emitter<LoginState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearResult: true));
    final settings = await _settingsStorage.load();
    final savedSession = _sessionStorage.read();

    final host = (savedSession?.host.isNotEmpty ?? false)
        ? savedSession!.host
        : settings.host;
    final username = (savedSession?.username.isNotEmpty ?? false)
        ? savedSession!.username
        : settings.username;
    final password =
        (settings.rememberPassword &&
            (savedSession?.password.isNotEmpty ?? false))
        ? savedSession!.password
        : '';

    emit(
      state.copyWith(
        loading: false,
        host: host,
        username: username,
        password: password,
        languageCode: settings.language,
        rememberPassword: settings.rememberPassword,
        savedSession: savedSession,
        clearSavedSession: savedSession == null,
        autoNavigateToHome:
            savedSession != null && savedSession.sessionId.isNotEmpty,
        clearError: true,
      ),
    );
  }

  Future<void> _onLanguageChanged(
    LoginLanguageChanged event,
    Emitter<LoginState> emit,
  ) async {
    await _settingsStorage.saveLanguage(event.languageCode);
    emit(state.copyWith(languageCode: event.languageCode));
  }

  Future<void> _onSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    emit(
      state.copyWith(
        loading: true,
        clearError: true,
        clearResult: true,
        autoNavigateToHome: false,
      ),
    );

    final client = BaseHttpClient(host: event.host);
    client.setSession(language: event.languageCode.toUpperCase());
    final authApi = AuthApi(client);
    final res = await authApi.login(
      username: event.username,
      password: event.password,
    );

    if (res.isFailure) {
      emit(
        state.copyWith(
          loading: false,
          errorMessage: res.error?.displayMessage() ?? 'Login failed',
        ),
      );
      return;
    }

    final result = res.data!;
    await _settingsStorage.saveLastHost(event.host);
    await _settingsStorage.saveLastUsername(event.username);
    await _settingsStorage.saveRememberPassword(event.rememberPassword);
    await _settingsStorage.saveLanguage(event.languageCode);

    final session = SessionUser(
      host: event.host,
      username: event.username,
      password: event.rememberPassword ? event.password : '',
      sessionId: result.sessionId ?? '',
      token: result.token ?? '',
      auth: result.auth ?? '',
      userLevel: result.userLevel ?? '',
      language: event.languageCode.toUpperCase(),
      rawLoginResponse: result.raw,
      updatedAtIso: DateTime.now().toIso8601String(),
    );
    await _sessionStorage.save(session);
    SessionGuard.reset();

    emit(
      state.copyWith(
        loading: false,
        host: event.host,
        username: event.username,
        password: event.rememberPassword ? event.password : '',
        rememberPassword: event.rememberPassword,
        languageCode: event.languageCode,
        savedSession: session,
        result: result,
        autoNavigateToHome: true,
        clearError: true,
      ),
    );
  }

  void _onAutoNavigationConsumed(
    LoginAutoNavigationConsumed event,
    Emitter<LoginState> emit,
  ) {
    emit(state.copyWith(autoNavigateToHome: false));
  }
}
