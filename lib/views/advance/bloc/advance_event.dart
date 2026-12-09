part of 'advance_bloc.dart';

abstract class AdvanceEvent extends Equatable {
  const AdvanceEvent();

  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class AdvanceStarted extends AdvanceEvent {
  const AdvanceStarted();
}

class AdvanceRefreshed extends AdvanceEvent {
  const AdvanceRefreshed();
}

class PciScanRequested extends AdvanceEvent {
  const PciScanRequested();
}

class DisplaySolutionApplied extends AdvanceEvent {
  const DisplaySolutionApplied(this.value);

  final String value;

  @override
  List<Object?> get props {
    return <Object?>[value];
  }
}

class UeConfigApplied extends AdvanceEvent {
  const UeConfigApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RsrpApplied extends AdvanceEvent {
  const RsrpApplied({required this.enabled, required this.value});

  final bool enabled;
  final String value;

  @override
  List<Object?> get props {
    return <Object?>[enabled, value];
  }
}

class WarmControlApplied extends AdvanceEvent {
  const WarmControlApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class SleepApplied extends AdvanceEvent {
  const SleepApplied(this.sleepTime);

  final String sleepTime;

  @override
  List<Object?> get props {
    return <Object?>[sleepTime];
  }
}

class SnmpApplied extends AdvanceEvent {
  const SnmpApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class Tr069Applied extends AdvanceEvent {
  const Tr069Applied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class Tr369Applied extends AdvanceEvent {
  const Tr369Applied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class PortalApplied extends AdvanceEvent {
  const PortalApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class OneNetApplied extends AdvanceEvent {
  const OneNetApplied(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class DmApplied extends AdvanceEvent {
  const DmApplied(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class TelecomDmApplied extends AdvanceEvent {
  const TelecomDmApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class LinkDmApplied extends AdvanceEvent {
  const LinkDmApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MqttApplied extends AdvanceEvent {
  const MqttApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class IpPassthroughApplied extends AdvanceEvent {
  const IpPassthroughApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MultiIpPassthroughApplied extends AdvanceEvent {
  const MultiIpPassthroughApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class DdnsApplied extends AdvanceEvent {
  const DdnsApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class SipAlgApplied extends AdvanceEvent {
  const SipAlgApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class PciLockApplied extends AdvanceEvent {
  const PciLockApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VpnGenericApplied extends AdvanceEvent {
  const VpnGenericApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class L2tpv3Applied extends AdvanceEvent {
  const L2tpv3Applied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class GreApplied extends AdvanceEvent {
  const GreApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class IpsecApplied extends AdvanceEvent {
  const IpsecApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VxlanApplied extends AdvanceEvent {
  const VxlanApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VoiceAdvanceApplied extends AdvanceEvent {
  const VoiceAdvanceApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VoiceBasicApplied extends AdvanceEvent {
  const VoiceBasicApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VoipAdvanceApplied extends AdvanceEvent {
  const VoipAdvanceApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}
