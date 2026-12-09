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

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class MultiDhcpApplied extends NetworkEvent {
  const MultiDhcpApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class VlanApplied extends NetworkEvent {
  const VlanApplied(this.data);

  final Map<String, dynamic> data;

  @override
  List<Object?> get props {
    return <Object?>[data];
  }
}

class RouteTableApplied extends NetworkEvent {
  const RouteTableApplied(this.datas);

  final List<dynamic> datas;

  @override
  List<Object?> get props {
    return <Object?>[datas];
  }
}

class LeaseApplied extends NetworkEvent {
  const LeaseApplied({required this.reserveDatas, required this.bindingDatas});

  final List<dynamic> reserveDatas;
  final List<dynamic> bindingDatas;

  @override
  List<Object?> get props {
    return <Object?>[reserveDatas, bindingDatas];
  }
}
