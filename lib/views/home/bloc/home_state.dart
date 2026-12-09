part of 'home_bloc.dart';

class HomeState extends Equatable {
  const HomeState({
    required this.session,
    required this.index,
    required this.loggingOut,
    this.loggedOut = false,
  });

  final SessionUser session;
  final int index;
  final bool loggingOut;
  final bool loggedOut;

  HomeState copyWith({
    SessionUser? session,
    int? index,
    bool? loggingOut,
    bool? loggedOut,
  }) {
    return HomeState(
      session: session ?? this.session,
      index: index ?? this.index,
      loggingOut: loggingOut ?? this.loggingOut,
      loggedOut: loggedOut ?? this.loggedOut,
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      session.host,
      session.username,
      session.sessionId,
      session.language,
      index,
      loggingOut,
      loggedOut,
    ];
  }
}
