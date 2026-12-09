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
  const FwSwitchApplied(this.enabled);

  final bool enabled;

  @override
  List<Object?> get props {
    return <Object?>[enabled];
  }
}

class DmzApplied extends FirewallEvent {
  const DmzApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RemoteWebPortApplied extends FirewallEvent {
  const RemoteWebPortApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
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

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class SimpleAccessApplied extends FirewallEvent {
  const SimpleAccessApplied(this.data);

  final Map<String, dynamic> data;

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

  final List<dynamic> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class IpPortFilterApplied extends FirewallEvent {
  const IpPortFilterApplied(this.datas);

  final List<dynamic> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class MacFilterRulesApplied extends FirewallEvent {
  const MacFilterRulesApplied(this.datas);

  final List<dynamic> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class PortFilterApplied extends FirewallEvent {
  const PortFilterApplied(this.datas);

  final List<dynamic> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class UrlFilterApplied extends FirewallEvent {
  const UrlFilterApplied(this.datas);

  final List<dynamic> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class BindingApplied extends FirewallEvent {
  const BindingApplied(this.datas);

  final List<dynamic> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class SpeedLimitApplied extends FirewallEvent {
  const SpeedLimitApplied(this.datas);

  final List<dynamic> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class GameTrafficApplied extends FirewallEvent {
  const GameTrafficApplied(this.datas);

  final List<dynamic> datas;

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
