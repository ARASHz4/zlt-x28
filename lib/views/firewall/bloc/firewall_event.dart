part of 'firewall_bloc.dart';

abstract class FirewallEvent extends Equatable {
  const FirewallEvent();

  @override
  List<Object?> get props {
    return <Object?>[];
  }
}

class FirewallStarted extends FirewallEvent {
  const FirewallStarted();
}

class FirewallRefreshed extends FirewallEvent {
  const FirewallRefreshed();
}

class FwSwitchApplied extends FirewallEvent {
  const FwSwitchApplied({required this.enabled, required this.level});

  final bool enabled;
  final String level;

  @override
  List<Object?> get props {
    return <Object?>[enabled, level];
  }
}

class DmzApplied extends FirewallEvent {
  const DmzApplied(this.data);

  final Dmz data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RemoteWebPortApplied extends FirewallEvent {
  const RemoteWebPortApplied({required this.data, required this.port});

  final RemoteWebPort data;
  final String port;

  @override
  List<Object?> get props {
    return <Object?>[data, port];
  }
}

class AclApplied extends FirewallEvent {
  const AclApplied(this.datas);

  final List<AclEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class StaticArpApplied extends FirewallEvent {
  const StaticArpApplied(this.datas);

  final List<StaticArpEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class ParentalUrlApplied extends FirewallEvent {
  const ParentalUrlApplied(this.datas);

  final List<ParentUrlEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class ParentalTimeApplied extends FirewallEvent {
  const ParentalTimeApplied(this.datas);

  final List<ParentTimeEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class ParentalSpeedApplied extends FirewallEvent {
  const ParentalSpeedApplied(this.datas);

  final List<ParentSpeedEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class UpnpApplied extends FirewallEvent {
  const UpnpApplied(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class DdosApplied extends FirewallEvent {
  const DdosApplied(this.data);

  final Ddos data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class SimpleAccessApplied extends FirewallEvent {
  const SimpleAccessApplied(this.data);

  final SimpleAccess data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class ParentApplied extends FirewallEvent {
  const ParentApplied(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class PortForwardApplied extends FirewallEvent {
  const PortForwardApplied(this.datas);

  final List<PortForwardEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class IpPortFilterApplied extends FirewallEvent {
  const IpPortFilterApplied(this.datas);

  final List<IpPortFilterEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class MacFilterRulesApplied extends FirewallEvent {
  const MacFilterRulesApplied(this.datas);

  final List<FirewallMacFilterEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class PortFilterApplied extends FirewallEvent {
  const PortFilterApplied(this.datas);

  final List<PortFilterEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class UrlFilterApplied extends FirewallEvent {
  const UrlFilterApplied(this.datas);

  final List<UrlFilterEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class BindingApplied extends FirewallEvent {
  const BindingApplied(this.datas);

  final List<IpMacBindingEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class SpeedLimitApplied extends FirewallEvent {
  const SpeedLimitApplied(this.datas);

  final List<SpeedLimitEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class GameTrafficApplied extends FirewallEvent {
  const GameTrafficApplied(this.datas);

  final List<GameTrafficEntry> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class DefaultPolicyApplied extends FirewallEvent {
  const DefaultPolicyApplied({required this.acceptAll, required this.isUrl});

  final bool acceptAll;
  final bool isUrl;

  @override
  List<Object?> get props {
    return <Object?>[acceptAll, isUrl];
  }
}
