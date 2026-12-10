import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/models/arp_aging.dart';
import 'package:zlt_x28/models/data_roaming.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/dhcp_client_entry.dart';
import 'package:zlt_x28/models/wlan_wan_mode.dart';
import 'package:zlt_x28/models/wan_info.dart';
import 'package:zlt_x28/models/lan_info.dart';
import 'package:zlt_x28/models/lte_status.dart';
import 'package:zlt_x28/models/dhcp_config.dart';
import 'package:zlt_x28/models/multi_dhcp_config.dart';
import 'package:zlt_x28/models/vlan_config.dart';
import 'package:zlt_x28/models/static_lease.dart';
import 'package:zlt_x28/models/ip_mac_binding.dart';
import 'package:zlt_x28/models/route_table.dart';
import 'package:zlt_x28/models/network_set_mode.dart';
import 'package:zlt_x28/models/traffic_limit.dart';
import 'package:zlt_x28/models/broadband_config.dart';
import 'package:zlt_x28/models/multi_wan_config.dart';
import 'package:zlt_x28/models/network_mode_switch.dart';
import 'package:zlt_x28/models/wan_link_detect.dart';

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
    on<ArpAgingApplied>(_onArpAgingApplied);
    on<LeaseApplied>(_onLeaseApplied);
    on<MobileNetworkApplied>(_onMobileNetworkApplied);
    on<RoamingApplied>(_onRoamingApplied);
    on<RescanRequested>(_onRescanRequested);
    on<TrafficLimitApplied>(_onTrafficLimitApplied);
    on<TrafficResetApplied>(_onTrafficResetApplied);
    on<BroadbandApplied>(_onBroadbandApplied);
    on<MultiWanApplied>(_onMultiWanApplied);
    on<NetModeSwitchApplied>(_onNetModeSwitchApplied);
    on<WlanWanModeApplied>(_onWlanWanModeApplied);
    on<WanLinkDetectApplied>(_onWanLinkDetectApplied);
  }

  final NetworkApi _networkApi;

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
    final arpRes = await _networkApi.getArpAging();
    final networkSetRes = await _networkApi.getNetworkSetMode();
    final trafficRes = await _networkApi.getTrafficLimit();
    final broadbandRes = await _networkApi.getBroadbandConfig();
    final multiWanRes = await _networkApi.getMultiWanConfig();
    final netModeRes = await _networkApi.getNetworkModeSwitch();
    final wanLinkRes = await _networkApi.getWanLinkDetect();
    final wlanWanRes = await _networkApi.getWanWlanMode();
    final signalRes = await _networkApi.getNetworkSignal();
    final dhcpClientsRes = await _networkApi.getDhcpClients();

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
        wan: wanRes.data ?? const WanInfo(),
        lan: lanRes.data ?? const LanInfo(),
        lte: lteRes.data ?? const LteStatus(<String, dynamic>{}),
        dhcp: dhcpRes.data ?? const DhcpConfig(),
        multiDhcp: multiRes.data ?? const MultiDhcpConfig(),
        vlan: vlanRes.data ?? const VlanConfig(),
        staticLease: leaseRes.data?.datas ?? const <StaticLeaseEntry>[],
        ipMacBinding: bindingRes.data?.datas ?? const <IpMacBindingEntry>[],
        routeTable: routeRes.data?.datas ?? const <RouteEntry>[],
        arpAging: arpRes.data ?? const ArpAging(),
        networkSet: networkSetRes.data ?? const NetworkSetMode(),
        trafficLimit: trafficRes.data ?? const TrafficLimit(),
        broadband: broadbandRes.data ?? const BroadbandConfig(),
        multiWan: multiWanRes.data ?? const MultiWanConfig(<String, dynamic>{}),
        netModeSwitch: netModeRes.data ?? const NetworkModeSwitch(),
        wanLinkDetect: wanLinkRes.data ?? const WanLinkDetect(),
        wlanWanMode: wlanWanRes.data ?? const WlanWanMode(),
        signal: signalRes.data ?? const NetworkSignal(),
        dhcpClients: dhcpClientsRes.data?.entries ?? const <DhcpClientEntry>[],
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    final applyRes = await _networkApi.applyFilter();
    if (applyRes != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: applyRes.displayMessage(),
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
    if (bindingRes != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: bindingRes.displayMessage(),
        ),
      );
      return;
    }
    final applyRes = await _networkApi.applyFilter();
    if (applyRes != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: applyRes.displayMessage(),
        ),
      );
      return;
    }
    final leaseRes = await _networkApi.setStaticLease(
      datas: event.reserveDatas,
    );
    if (leaseRes != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: leaseRes.displayMessage(),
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
    final dialRes = await _networkApi.setAutoDial(dialMode: event.dialMode);
    if (dialRes != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: dialRes.displayMessage(),
        ),
      );
      return;
    }
    final flightRes = await _networkApi.setFlightMode(
      flightMode: event.flightMode,
    );
    if (flightRes != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: flightRes.displayMessage(),
        ),
      );
      return;
    }
    final lteCaRes = await _networkApi.setFlightMode(lteCA: event.lteCA);
    if (lteCaRes != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: lteCaRes.displayMessage(),
        ),
      );
      return;
    }
    final nrCaRes = await _networkApi.setFlightMode(nrCA: event.nrCA);
    if (nrCaRes != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: nrCaRes.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    // Panel side effect: UIS live mode turns the SFP IP-passthrough off.
    if ((event.data.uisMode ?? '').trim() == '1') {
      final sfpRes = await _networkApi.setSfpIpaSwitch(value: '0');
      if (sfpRes != null) {
        emit(
          state.copyWith(
            actionLoading: false,
            errorMessage: sfpRes.displayMessage(),
          ),
        );
        return;
      }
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, successMessage: 'wanlink_updated'),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onArpAgingApplied(
    ArpAgingApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setArpAging(arpTime: event.arpTime);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'arp_aging_updated',
        clearError: true,
      ),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onRoamingApplied(
    RoamingApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setDataRoaming(
      data: DataRoaming(roamingEnable: event.enabled ? '1' : '0'),
    );
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'roaming_updated',
        clearError: true,
      ),
    );
    add(const NetworkRefreshed());
  }

  Future<void> _onRescanRequested(
    RescanRequested event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.rescanNetwork();
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'rescan_done',
        clearError: true,
      ),
    );
  }

  Future<void> _onWlanWanModeApplied(
    WlanWanModeApplied event,
    Emitter<NetworkState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setWanWlanMode(data: event.data);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'wlan_wan_updated',
        clearError: true,
      ),
    );
    add(const NetworkRefreshed());
  }
}
