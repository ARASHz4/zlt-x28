part of 'radio_bloc.dart';

abstract class RadioEvent extends Equatable {
  const RadioEvent();
  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class RadioStarted extends RadioEvent {
  const RadioStarted();
}

class RadioRefreshed extends RadioEvent {
  const RadioRefreshed();
}

class RadioModeApplied extends RadioEvent {
  const RadioModeApplied(this.mode);
  final String mode;
  @override
  List<Object?> get props {
    return <Object?>[mode];
  }
}

class RadioBandLockApplied extends RadioEvent {
  const RadioBandLockApplied({
    required this.band4gEnabled,
    required this.lock4gBand,
    required this.band5gEnabled,
    required this.lock5gBand,
  });
  final bool band4gEnabled;
  final String lock4gBand;
  final bool band5gEnabled;
  final String lock5gBand;
  @override
  List<Object?> get props {
    return <Object?>[band4gEnabled, lock4gBand, band5gEnabled, lock5gBand];
  }
}

class RadioCellLockApplied extends RadioEvent {
  const RadioCellLockApplied(this.data);
  final CellLock data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RadioCellLock5gApplied extends RadioEvent {
  const RadioCellLock5gApplied(this.data);
  final CellLock5g data;
  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RadioScanRequested extends RadioEvent {
  const RadioScanRequested({this.scanAll = false});
  final bool scanAll;
  @override
  List<Object?> get props {
    return <Object?>[scanAll];
  }
}

class RadioOperatorSelected extends RadioEvent {
  const RadioOperatorSelected(this.plmn);
  final String plmn;
  @override
  List<Object?> get props {
    return <Object?>[plmn];
  }
}

class RadioAtCommandSent extends RadioEvent {
  const RadioAtCommandSent(this.command);
  final String command;
  @override
  List<Object?> get props {
    return <Object?>[command];
  }
}

class PlmnScanRequested extends RadioEvent {
  const PlmnScanRequested();
}

class PlmnSelected extends RadioEvent {
  const PlmnSelected({required this.plmn, required this.act});

  final String plmn;
  final String act;

  @override
  List<Object?> get props {
    return <Object?>[plmn, act];
  }
}

class PlmnLockApplied extends RadioEvent {
  const PlmnLockApplied({required this.enabled, required this.entries});

  final bool enabled;
  final List<String> entries;

  @override
  List<Object?> get props {
    return <Object?>[enabled, entries];
  }
}

class SimPinApplied extends RadioEvent {
  const SimPinApplied(this.data);

  final ModemPinRequest data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class UnlockSimApplied extends RadioEvent {
  const UnlockSimApplied(this.code);

  final String code;

  @override
  List<Object?> get props {
    return <Object?>[code];
  }
}

class CardTypeApplied extends RadioEvent {
  const CardTypeApplied(this.value);
  final String value;
  @override
  List<Object?> get props {
    return <Object?>[value];
  }
}

class AtResultCleared extends RadioEvent {
  const AtResultCleared();
}

class RescanRequested extends RadioEvent {
  const RescanRequested();
}
