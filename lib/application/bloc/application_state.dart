part of 'application_cubit.dart';

class ApplicationState extends Equatable {
  const ApplicationState({
    required this.locale,
    required this.themeMode,
  });

  const ApplicationState.initial()
      : locale = const Locale('en'),
        themeMode = ThemeMode.system;

  final Locale locale;
  final ThemeMode themeMode;

  ApplicationState copyWith({
    Locale? locale,
    ThemeMode? themeMode,
  }) {
    return ApplicationState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[locale, themeMode];
  }
}
