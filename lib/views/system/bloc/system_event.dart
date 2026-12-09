part of 'system_bloc.dart';

abstract class SystemEvent extends Equatable {
  const SystemEvent();
  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class SystemStarted extends SystemEvent {
  const SystemStarted();
}

class SystemRefreshed extends SystemEvent {
  const SystemRefreshed();
}

class SystemRebootRequested extends SystemEvent {
  const SystemRebootRequested();
}

class DataSwitchApplied extends SystemEvent {
  const DataSwitchApplied(this.data);
  final Map<String, dynamic> data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RoamingApplied extends SystemEvent {
  const RoamingApplied(this.data);
  final Map<String, dynamic> data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class ApnApplied extends SystemEvent {
  const ApnApplied(this.data);
  final Map<String, dynamic> data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}
