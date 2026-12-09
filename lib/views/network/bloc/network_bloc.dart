import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/network_api.dart';

part 'network_event.dart';
part 'network_state.dart';

class NetworkBloc extends Bloc<NetworkEvent, NetworkState> {
  NetworkBloc({required this._networkApi})
    : super(const NetworkState.initial()) {
    on<NetworkStarted>(_onLoad);
    on<NetworkRefreshed>(_onLoad);
    on<NetworkConnectRequested>(_onConnect);
    on<NetworkDisconnectRequested>(_onDisconnect);
    on<DhcpApplied>(_onDhcpApplied);
    on<MultiDhcpApplied>(_onMultiDhcpApplied);
    on<VlanApplied>(_onVlanApplied);
    on<RouteTableApplied>(_onRouteTableApplied);
    on<LeaseApplied>(_onLeaseApplied);
    on<MobileNetworkApplied>(_onMobileNetworkApplied);
    on<TrafficLimitApplied>(_onTrafficLimitApplied);
    on<TrafficResetApplied>(_onTrafficResetApplied);
    on<BroadbandApplied>(_onBroadbandApplied);
    on<MultiWanApplied>(_onMultiWanApplied);
    on<NetModeSwitchApplied>(_onNetModeSwitchApplied);
    on<WanLinkDetectApplied>(_onWanLinkDetectApplied);
  }

  final NetworkApi _networkApi;

  Map<String, dynamic> _normalizeWan(Map<String, dynamic> raw) {
    final result = Map<String, dynamic>.from(raw);
    final dns = result['wan_dns']?.toString() ?? '';
    if ((result['wan_dns1']?.toString() ?? '').isEmpty && dns.isNotEmpty) {
      result['wan_dns1'] = dns;
    }
    if ((result['wan_status']?.toString() ?? '').isEmpty) {
      final wiredStatus = result['wired_wan_netstatus']?.toString() ?? '';
      if (wiredStatus.isNotEmpty) {
        result['wan_status'] = wiredStatus;
      }
    }
    return result;
  }

  List<dynamic> _datasOf(Map<String, dynamic>? raw) {
    if (raw == null) {
      return const <dynamic>[];
    }
    final datas = raw['datas'];
    if (datas is List) {
      return datas;
    }
    return const <dynamic>[];
  }

  Future<void> _onLoad(NetworkEvent event, Emitter<NetworkState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearMessage: true));
    final wanRes = await _networkApi.getWanInfo();
    final lanRes = await _networkApi.getLanInfo();
    final lteRes = await _networkApi.getLteStatus();
    final dhcpRes = await _networkApi.getDhcpConfig();
    final multiRes = await _networkApi.getMultiDhcpConfig();
    final vlanRes = await _networkApi.getVlanConfig();
    final leaseRes = await _networkApi.getStaticLease();
    final bindingRes = await _networkApi.getIpMacBinding();
    final routeRes = await _networkApi.getRouteTable();
    final networkSetRes = await _networkApi.getNetworkSetMode();
    final trafficRes = await _networkApi.getTrafficLimit();
    final broadbandRes = await _networkApi.getBroadbandConfig();
    final multiWanRes = await _networkApi.getMultiWanConfig();
    final netModeRes = await _networkApi.getNetworkModeSwitch();
    final wanLinkRes = await _networkApi.getWanLinkDetect();

    String? err;
    if (wanRes.isFailure) {
      err = wanRes.error?.displayMessage();
    } else if (lanRes.isFailure) {
      err = lanRes.error?.displayMessage();
    } else if (lteRes.isFailure) {
      err = lteRes.error?.displayMessage();
    } else if (dhcpRes.isFailure) {
      err = dhcpRes.error?.displayMessage();
    } else if (multiRes.isFailure) {
      err = multiRes.error?.displayMessage();
    } else if (vlanRes.isFailure) {
      err = vlanRes.error?.displayMessage();
    } else if (leaseRes.isFailure) {
      err = leaseRes.error?.displayMessage();
    } else if (bindingRes.isFailure) {
      err = bindingRes.error?.displayMessage();
    } else if (routeRes.isFailure) {
      err = routeRes.error?.displayMessage();
    } else if (networkSetRes.isFailure) {
      err = networkSetRes.error?.displayMessage();
    } else if (trafficRes.isFailure) {
      err = trafficRes.error?.displayMessage();
    } else if (broadbandRes.isFailure) {
      err = broadbandRes.error?.displayMessage();
    } else if (multiWanRes.isFailure) {
      err = multiWanRes.error?.displayMessage();
    } else if (netModeRes.isFailure) {
      err = netModeRes.error?.displayMessage();
    } else if (wanLinkRes.isFailure) {
      err = wanLinkRes.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        wan: _normalizeWan(wanRes.data?.toJson() ?? const <String, dynamic>{}),
        lan: lanRes.data?.toJson() ?? const <String, dynamic>{},
        lte: lteRes.data?.toJson() ?? const <String, dynamic>{},
        dhcp: dhcpRes.data?.toJson() ?? const <String, dynamic>{},
        multiDhcp: multiRes.data?.toJson() ?? const <String, dynamic>{},
        vlan: vlanRes.data?.toJson() ?? const <String, dynamic>{},
        staticLease: _datasOf(leaseRes.data?.toJson()),
        ipMacBinding: _datasOf(bindingRes.data?.toJson()),
        routeTable: _datasOf(routeRes.data?.toJson()),
        networkSet: networkSetRes.data?.toJson() ?? const <String, dynamic>{},
        trafficLimit: trafficRes.data?.toJson() ?? const <String, dynamic>{},
        broadband: broadbandRes.data?.toJson() ?? const <String, dynamic>{},
        multiWan: multiWanRes.data?.toJson() ?? const <String, dynamic>{},
        netModeSwitch: netModeRes.data?.toJson() ?? const <String, dynamic>{},
        wanLinkDetect: wanLinkRes.data?.toJson() ?? const <String, dynamic>{},
        errorMessage: err,
        clearError: err == null,
      ),
    );
  }

  Future<void> _onConnect(
    NetworkConnectRequested event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.connectNetwork();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'connect'));
    add(const NetworkRefreshed());
  }

  Future<void> _onDisconnect(
    NetworkDisconnectRequested event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.disconnectNetwork();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'disconnect'));
    add(const NetworkRefreshed());
  }

  Future<void> _onDhcpApplied(
    DhcpApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setDhcpConfig(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'dhcp_updated'));
    add(const NetworkRefreshed());
  }

  Future<void> _onMultiDhcpApplied(
    MultiDhcpApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setMultiDhcpConfig(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'multi_dhcp_updated',
      ),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onVlanApplied(
    VlanApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setVlanConfig(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'vlan_updated'));
    add(const NetworkRefreshed());
  }

  Future<void> _onRouteTableApplied(
    RouteTableApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setRouteTable(datas: event.datas);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final applyRes = await _networkApi.applyFilter();
    if (applyRes.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: applyRes.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'routes_updated'),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onLeaseApplied(
    LeaseApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final bindingRes = await _networkApi.setIpMacBinding(
      datas: event.bindingDatas,
    );
    if (bindingRes.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: bindingRes.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final applyRes = await _networkApi.applyFilter();
    if (applyRes.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: applyRes.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final leaseRes = await _networkApi.setStaticLease(
      datas: event.reserveDatas,
    );
    if (leaseRes.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: leaseRes.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'lease_updated'));
    add(const NetworkRefreshed());
  }

  Future<void> _onMobileNetworkApplied(
    MobileNetworkApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final dialRes = await _networkApi.setAutoDial(
      data: <String, dynamic>{'dialMode': event.dialMode},
    );
    if (dialRes.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: dialRes.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final flightRes = await _networkApi.setFlightMode(
      data: <String, dynamic>{'flightMode': event.flightMode},
    );
    if (flightRes.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: flightRes.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final lteCaRes = await _networkApi.setFlightMode(
      data: <String, dynamic>{'lteCA': event.lteCA},
    );
    if (lteCaRes.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: lteCaRes.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final nrCaRes = await _networkApi.setFlightMode(
      data: <String, dynamic>{'nrCA': event.nrCA},
    );
    if (nrCaRes.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: nrCaRes.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'mobile_network_updated',
      ),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onTrafficLimitApplied(
    TrafficLimitApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setTrafficLimit(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'traffic_updated'),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onTrafficResetApplied(
    TrafficResetApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setTrafficLimit(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'traffic_reset'));
    add(const NetworkRefreshed());
  }

  Future<void> _onBroadbandApplied(
    BroadbandApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setBroadbandConfig(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'broadband_updated'),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onMultiWanApplied(
    MultiWanApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setMultiWanConfig(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'multiwan_updated'),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onNetModeSwitchApplied(
    NetModeSwitchApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setNetworkModeSwitch(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'netmode_updated'),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onWanLinkDetectApplied(
    WanLinkDetectApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setWanLinkDetect(data: event.data);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'wanlink_updated'),
    );
    add(const NetworkRefreshed());
  }
}
