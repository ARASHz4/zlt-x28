part of 'network_bloc.dart';

abstract class NetworkEvent extends Equatable {
  const NetworkEvent();

  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class NetworkStarted extends NetworkEvent {
  const NetworkStarted();
}

class NetworkRefreshed extends NetworkEvent {
  const NetworkRefreshed();
}

class NetworkConnectRequested extends NetworkEvent {
  const NetworkConnectRequested();
}

class NetworkDisconnectRequested extends NetworkEvent {
  const NetworkDisconnectRequested();
}
