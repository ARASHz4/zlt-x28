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

class DhcpApplied extends NetworkEvent {
  const DhcpApplied(this.data);

  final DhcpConfig data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MultiDhcpApplied extends NetworkEvent {
  const MultiDhcpApplied(this.data);

  final MultiDhcpConfig data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VlanApplied extends NetworkEvent {
  const VlanApplied(this.data);

  final VlanConfig data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RouteTableApplied extends NetworkEvent {
  const RouteTableApplied(this.datas);

  final List<RouteEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class LeaseApplied extends NetworkEvent {
  const LeaseApplied({required this.reserveDatas, required this.bindingDatas});

  final List<StaticLeaseEntry> reserveDatas;
  final List<IpMacBindingEntry> bindingDatas;

  @override
  List<Object?> get props {
    return <Object?>[reserveDatas, bindingDatas];
  }
}

class MobileNetworkApplied extends NetworkEvent {
  const MobileNetworkApplied({
    required this.dialMode,
    required this.flightMode,
    required this.lteCA,
    required this.nrCA,
  });

  final String dialMode;
  final String flightMode;
  final String lteCA;
  final String nrCA;

  @override
  List<Object?> get props {
    return <Object?>[dialMode, flightMode, lteCA, nrCA];
  }
}

class TrafficLimitApplied extends NetworkEvent {
  const TrafficLimitApplied(this.data);

  final TrafficLimit data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class TrafficResetApplied extends NetworkEvent {
  const TrafficResetApplied(this.data);

  final TrafficLimit data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class BroadbandApplied extends NetworkEvent {
  const BroadbandApplied(this.data);

  final BroadbandConfig data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MultiWanApplied extends NetworkEvent {
  const MultiWanApplied(this.data);

  final MultiWanConfig data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class NetModeSwitchApplied extends NetworkEvent {
  const NetModeSwitchApplied(this.data);

  final NetworkModeSwitch data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class WanLinkDetectApplied extends NetworkEvent {
  const WanLinkDetectApplied(this.data);

  final WanLinkDetect data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class ArpAgingApplied extends NetworkEvent {
  const ArpAgingApplied(this.arpTime);

  final String arpTime;

  @override
  List<Object?> get props {
    return <Object?>[arpTime];
  }
}

class RoamingApplied extends NetworkEvent {
  const RoamingApplied(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class RescanRequested extends NetworkEvent {
  const RescanRequested();
}

class WlanWanModeApplied extends NetworkEvent {
  const WlanWanModeApplied(this.data);

  final WlanWanMode data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}
