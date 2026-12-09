part of 'radio_bloc.dart';

abstract class RadioEvent extends Equatable {
  const RadioEvent();
  @override
  List<Object?> get props { return <Object?>[]; }
}

class RadioStarted extends RadioEvent { const RadioStarted(); }
class RadioRefreshed extends RadioEvent { const RadioRefreshed(); }

class RadioModeApplied extends RadioEvent {
  const RadioModeApplied(this.mode);
  final String mode;
  @override
  List<Object?> get props { return <Object?>[mode]; }
}

class RadioBandLockApplied extends RadioEvent {
  const RadioBandLockApplied(this.data);
  final Map<String, dynamic> data;
  @override
  List<Object?> get props { return <Object?>[data]; }
}

class RadioCellLockApplied extends RadioEvent {
  const RadioCellLockApplied(this.data);
  final Map<String, dynamic> data;
  @override
  List<Object?> get props { return <Object?>[data]; }
}

class RadioScanRequested extends RadioEvent { const RadioScanRequested(); }

class RadioOperatorSelected extends RadioEvent {
  const RadioOperatorSelected(this.plmn);
  final String plmn;
  @override
  List<Object?> get props { return <Object?>[plmn]; }
}

class RadioAtCommandSent extends RadioEvent {
  const RadioAtCommandSent(this.command);
  final String command;
  @override
  List<Object?> get props { return <Object?>[command]; }
}
