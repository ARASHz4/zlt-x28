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

class Wireless5gMainApplied extends WifiEvent {
  const Wireless5gMainApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class Wireless24SlotApplied extends WifiEvent {
  const Wireless24SlotApplied({required this.subcmd, required this.data});

  final int subcmd;
  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[subcmd, data];
  }
}

class Wireless5gSlotApplied extends WifiEvent {
  const Wireless5gSlotApplied({required this.subcmd, required this.data});

  final int subcmd;
  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[subcmd, data];
  }
}

class Advance24Applied extends WifiEvent {
  const Advance24Applied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class Advance5gApplied extends WifiEvent {
  const Advance5gApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class TpcApplied extends WifiEvent {
  const TpcApplied(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class WpsSwitchApplied extends WifiEvent {
  const WpsSwitchApplied(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class WpsPinApplied extends WifiEvent {
  const WpsPinApplied(this.pin);

  final String pin;

  @override
  List<Object?> get props {
    return <Object?>[pin];
  }
}

class WpsRandomPinRequested extends WifiEvent {
  const WpsRandomPinRequested();
}

class WpsPinCancelled extends WifiEvent {
  const WpsPinCancelled();
}

class MacFilterApplied extends WifiEvent {
  const MacFilterApplied({required this.subcmd, required this.datas});

  final String subcmd;
  final Map<String, dynamic> datas;

  @override
  List<Object?> get props {
    return <Object?>[subcmd, datas];
  }
}
