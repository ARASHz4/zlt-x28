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
  }

  final NetworkApi _networkApi;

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

    String? err;
    if (wanRes.isFailure) {
      err = wanRes.error?.displayMessage();
    } else if (lanRes.isFailure) {
      err = lanRes.error?.displayMessage();
    } else if (lteRes.isFailure) {
      err = lteRes.error?.displayMessage();
    } else if (dhcpRes.isFailure) {
      err = dhcpRes.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        wan: wanRes.data?.toJson() ?? const <String, dynamic>{},
        lan: lanRes.data?.toJson() ?? const <String, dynamic>{},
        lte: lteRes.data?.toJson() ?? const <String, dynamic>{},
        dhcp: dhcpRes.data?.toJson() ?? const <String, dynamic>{},
        multiDhcp: multiRes.data?.toJson() ?? const <String, dynamic>{},
        vlan: vlanRes.data?.toJson() ?? const <String, dynamic>{},
        staticLease: _datasOf(leaseRes.data?.toJson()),
        ipMacBinding: _datasOf(bindingRes.data?.toJson()),
        routeTable: _datasOf(routeRes.data?.toJson()),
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
}
