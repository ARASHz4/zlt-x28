part of 'login_bloc.dart';

class LoginState extends Equatable {
  const LoginState({
    required this.loading,
    required this.host,
    required this.username,
    required this.password,
    required this.languageCode,
    required this.rememberPassword,
    required this.autoNavigateToHome,
    this.errorMessage,
    this.savedSession,
    this.result,
  });

  const LoginState.initial()
      : loading = false,
        host = '192.168.70.1',
        username = 'admin',
        password = '',
        languageCode = 'en',
        rememberPassword = false,
        autoNavigateToHome = false,
        errorMessage = null,
        savedSession = null,
        result = null;

  final bool loading;
  final String host;
  final String username;
  final String password;
  final String languageCode;
  final bool rememberPassword;
  final bool autoNavigateToHome;
  final String? errorMessage;
  final SessionUser? savedSession;
  final dynamic result;

  LoginState copyWith({
    bool? loading,
    String? host,
    String? username,
    String? password,
    String? languageCode,
    bool? rememberPassword,
    bool? autoNavigateToHome,
    String? errorMessage,
    SessionUser? savedSession,
    dynamic result,
    bool clearError = false,
    bool clearSavedSession = false,
    bool clearResult = false,
  }) {
    return LoginState(
      loading: loading ?? this.loading,
      host: host ?? this.host,
      username: username ?? this.username,
      password: password ?? this.password,
      languageCode: languageCode ?? this.languageCode,
      rememberPassword: rememberPassword ?? this.rememberPassword,
      autoNavigateToHome: autoNavigateToHome ?? this.autoNavigateToHome,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      savedSession: clearSavedSession ? null : (savedSession ?? this.savedSession),
      result: clearResult ? null : (result ?? this.result),
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      loading,
      host,
      username,
      password,
      languageCode,
      rememberPassword,
      autoNavigateToHome,
      errorMessage ?? '',
      savedSession?.updatedAtIso ?? '',
      savedSession?.sessionId ?? '',
      result?.toString() ?? '',
    ];
  }
}
