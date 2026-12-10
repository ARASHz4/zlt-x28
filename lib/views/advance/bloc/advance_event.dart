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
  const PciScanRequested({this.scanAll = false});

  final bool scanAll;

  @override
  List<Object?> get props {
    return <Object?>[scanAll];
  }
}

class PciLockModeApplied extends AdvanceEvent {
  const PciLockModeApplied(this.lockMode);

  final String lockMode;

  @override
  List<Object?> get props {
    return <Object?>[lockMode];
  }
}

class AntennaDirectionApplied extends AdvanceEvent {
  const AntennaDirectionApplied(this.direction);

  final String direction;

  @override
  List<Object?> get props {
    return <Object?>[direction];
  }
}

class SliceApplied extends AdvanceEvent {
  const SliceApplied(this.data);

  final SliceConfig data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MeshApplied extends AdvanceEvent {
  const MeshApplied(this.data);

  final MeshSetting data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class EsimResetRequested extends AdvanceEvent {
  const EsimResetRequested();
}

class EsimDownloadRequested extends AdvanceEvent {
  const EsimDownloadRequested();
}

class EsimUrlApplied extends AdvanceEvent {
  const EsimUrlApplied(this.url);

  final String url;

  @override
  List<Object?> get props {
    return <Object?>[url];
  }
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

  final UeConfig data;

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

  final WarmControl data;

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

  final Snmp data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class Tr069Applied extends AdvanceEvent {
  const Tr069Applied(this.data);

  final Tr069 data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class Tr369Applied extends AdvanceEvent {
  const Tr369Applied(this.data);

  final Tr369 data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class PortalApplied extends AdvanceEvent {
  const PortalApplied(this.data);

  final Portal data;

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

  final TelecomDm data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class LinkDmApplied extends AdvanceEvent {
  const LinkDmApplied(this.data);

  final LinkDm data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MqttApplied extends AdvanceEvent {
  const MqttApplied(this.data);

  final MqttSettings data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class IpPassthroughApplied extends AdvanceEvent {
  const IpPassthroughApplied(this.data);

  final IpPassthrough data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MultiIpPassthroughApplied extends AdvanceEvent {
  const MultiIpPassthroughApplied(this.data);

  final MultiIpPassthrough data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class DdnsApplied extends AdvanceEvent {
  const DdnsApplied(this.data);

  final Ddns data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class SipAlgApplied extends AdvanceEvent {
  const SipAlgApplied(this.data);

  final SipAlg data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class PciLockApplied extends AdvanceEvent {
  const PciLockApplied(this.data);

  final PciLock data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VpnGenericApplied extends AdvanceEvent {
  const VpnGenericApplied(this.data);

  final VpnGeneric data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class L2tpv3Applied extends AdvanceEvent {
  const L2tpv3Applied(this.data);

  final L2tpv3 data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class GreApplied extends AdvanceEvent {
  const GreApplied(this.data);

  final Gre data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class IpsecApplied extends AdvanceEvent {
  const IpsecApplied(this.data);

  final Ipsec data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VxlanApplied extends AdvanceEvent {
  const VxlanApplied(this.data);

  final Vxlan data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VoiceAdvanceApplied extends AdvanceEvent {
  const VoiceAdvanceApplied(this.data);

  final VoiceAdvance data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VoiceBasicApplied extends AdvanceEvent {
  const VoiceBasicApplied(this.data);

  final VoiceBasic data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VoipAdvanceApplied extends AdvanceEvent {
  const VoipAdvanceApplied(this.data);

  final VoipAdvance data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}
