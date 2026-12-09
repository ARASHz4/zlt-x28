part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class HomeTabChanged extends HomeEvent {
  const HomeTabChanged(this.index);

  final int index;

  @override
  List<Object?> get props {
    return <Object?>[index];
  }
}

class HomeLanguageChanged extends HomeEvent {
  const HomeLanguageChanged(this.languageCode);

  final String languageCode;

  @override
  List<Object?> get props {
    return <Object?>[languageCode];
  }
}

class HomeLogoutRequested extends HomeEvent {
  const HomeLogoutRequested();
}
