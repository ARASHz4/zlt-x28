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

  final WirelessConfig data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class Wireless5gMainApplied extends WifiEvent {
  const Wireless5gMainApplied(this.data);

  final Wireless5gConfig data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class Wireless24SlotApplied extends WifiEvent {
  const Wireless24SlotApplied({required this.subcmd, required this.data});

  final int subcmd;
  final WirelessConfig data;

  @override
  List<Object?> get props {
    return <Object?>[subcmd, data];
  }
}

class Wireless5gSlotApplied extends WifiEvent {
  const Wireless5gSlotApplied({required this.subcmd, required this.data});

  final int subcmd;
  final Wireless5gConfig data;

  @override
  List<Object?> get props {
    return <Object?>[subcmd, data];
  }
}

class Advance24Applied extends WifiEvent {
  const Advance24Applied(this.data);

  final WirelessAdvance data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class Advance5gApplied extends WifiEvent {
  const Advance5gApplied(this.data);

  final Wireless5gAdvance data;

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
  const WpsSwitchApplied(this.enabled, {this.is5g = false});

  final bool enabled;
  final bool is5g;

  @override
  List<Object?> get props {
    return <Object?>[enabled, is5g];
  }
}

class WpsPinApplied extends WifiEvent {
  const WpsPinApplied(this.pin, {this.is5g = false});

  final String pin;
  final bool is5g;

  @override
  List<Object?> get props {
    return <Object?>[pin, is5g];
  }
}

class WpsRandomPinRequested extends WifiEvent {
  const WpsRandomPinRequested({this.is5g = false});

  final bool is5g;

  @override
  List<Object?> get props {
    return <Object?>[is5g];
  }
}

class WpsPbcRequested extends WifiEvent {
  const WpsPbcRequested({required this.is5g});

  final bool is5g;

  @override
  List<Object?> get props {
    return <Object?>[is5g];
  }
}

class PowerApplied extends WifiEvent {
  const PowerApplied(this.value);

  final String value;

  @override
  List<Object?> get props {
    return <Object?>[value];
  }
}

class MacFilterApplied extends WifiEvent {
  const MacFilterApplied({required this.subcmd, required this.data});

  final String subcmd;
  final MacFilterConfig data;

  @override
  List<Object?> get props {
    return <Object?>[subcmd, data];
  }
}
