part of 'wifi_bloc.dart';

abstract class WifiEvent extends Equatable {
  const WifiEvent();

  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class WifiStarted extends WifiEvent {
  const WifiStarted();
}

class WifiRefreshed extends WifiEvent {
  const WifiRefreshed();
}

class WifiSettingsApplied extends WifiEvent {
  const WifiSettingsApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}
