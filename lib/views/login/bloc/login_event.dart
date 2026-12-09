part of 'login_bloc.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class LoginStarted extends LoginEvent {
  const LoginStarted();
}

class LoginLanguageChanged extends LoginEvent {
  const LoginLanguageChanged(this.languageCode);

  final String languageCode;

  @override
  List<Object?> get props {
    return <Object?>[languageCode];
  }
}

class LoginSubmitted extends LoginEvent {
  const LoginSubmitted({
    required this.host,
    required this.username,
    required this.password,
    required this.rememberPassword,
    required this.languageCode,
  });

  final String host;
  final String username;
  final String password;
  final bool rememberPassword;
  final String languageCode;

  @override
  List<Object?> get props {
    return <Object?>[host, username, password, rememberPassword, languageCode];
  }
}

class LoginAutoNavigationConsumed extends LoginEvent {
  const LoginAutoNavigationConsumed();
}
