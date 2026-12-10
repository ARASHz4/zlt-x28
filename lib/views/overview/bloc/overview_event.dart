part of 'overview_bloc.dart';

abstract class OverviewEvent extends Equatable {
  const OverviewEvent();

  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class OverviewStarted extends OverviewEvent {
  const OverviewStarted();
}

class OverviewRefreshed extends OverviewEvent {
  const OverviewRefreshed();
}

class OverviewDialToggled extends OverviewEvent {
  const OverviewDialToggled(this.connect);

  final bool connect;

  @override
  List<Object?> get props {
    return <Object?>[connect];
  }
}
