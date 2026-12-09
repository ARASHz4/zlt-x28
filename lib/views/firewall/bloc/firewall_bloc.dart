import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/firewall_api.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/network_api.dart';

part 'firewall_event.dart';
part 'firewall_state.dart';

class FirewallBloc extends Bloc<FirewallEvent, FirewallState> {
  FirewallBloc({required this._firewallApi, required this._networkApi})
    : super(const FirewallState.initial()) {
    on<FirewallStarted>(_onLoad);
    on<FirewallRefreshed>(_onLoad);
    on<FwSwitchApplied>(_onFwSwitch);
    on<DmzApplied>(_onDmz);
    on<RemoteWebPortApplied>(_onRemoteWebPort);
    on<UpnpApplied>(_onUpnp);
    on<DdosApplied>(_onDdos);
    on<SimpleAccessApplied>(_onSimpleAccess);
    on<ParentApplied>(_onParent);
    on<PortForwardApplied>(_onPortForward);
    on<IpPortFilterApplied>(_onIpPortFilter);
    on<MacFilterRulesApplied>(_onMacFilterRules);
    on<PortFilterApplied>(_onPortFilter);
    on<UrlFilterApplied>(_onUrlFilter);
    on<BindingApplied>(_onBinding);
    on<SpeedLimitApplied>(_onSpeedLimit);
    on<GameTrafficApplied>(_onGameTraffic);
    on<DefaultPolicyApplied>(_onDefaultPolicy);
  }

  final FirewallApi _firewallApi;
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

  Future<void> _onLoad(FirewallEvent event, Emitter<FirewallState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearMessage: true));
    final fwSwitchRes = await _firewallApi.getFirewallSwitch();
    final dmzRes = await _firewallApi.getDmz();
    final remoteRes = await _firewallApi.getRemoteWebPort();
    final upnpRes = await _firewallApi.getUpnpStatus();
    final ddosRes = await _firewallApi.getDdos();
    final simpleRes = await _firewallApi.getSimpleAccess();
    final parentRes = await _firewallApi.getParentControl();
    final portForwardRes = await _firewallApi.getPortForward();
    final systemPortRes = await _firewallApi.getSystemPort();
    final ipPortRes = await _firewallApi.getIpPortFilter();
    final macFilterRes = await _firewallApi.getMacFilterRules();
    final portFilterRes = await _firewallApi.getPortFilter();
    final urlFilterRes = await _firewallApi.getUrlFilter();
    final bindingRes = await _networkApi.getIpMacBinding();
    final speedRes = await _firewallApi.getSpeedLimit();
    final gameRes = await _firewallApi.getGameTraffic();
    final defaultRes = await _firewallApi.getDefaultFilter();
    final macDefaultRes = await _firewallApi.getMacDefaultFilter();
    final urlDefaultRes = await _firewallApi.getUrlDefaultFilter();

    String? err;
    if (fwSwitchRes.isFailure) {
      err = fwSwitchRes.error?.displayMessage();
    } else if (dmzRes.isFailure) {
      err = dmzRes.error?.displayMessage();
    } else if (remoteRes.isFailure) {
      err = remoteRes.error?.displayMessage();
    } else if (upnpRes.isFailure) {
      err = upnpRes.error?.displayMessage();
    } else if (ddosRes.isFailure) {
      err = ddosRes.error?.displayMessage();
    } else if (simpleRes.isFailure) {
      err = simpleRes.error?.displayMessage();
    } else if (parentRes.isFailure) {
      err = parentRes.error?.displayMessage();
    } else if (portForwardRes.isFailure) {
      err = portForwardRes.error?.displayMessage();
    } else if (systemPortRes.isFailure) {
      err = systemPortRes.error?.displayMessage();
    } else if (ipPortRes.isFailure) {
      err = ipPortRes.error?.displayMessage();
    } else if (macFilterRes.isFailure) {
      err = macFilterRes.error?.displayMessage();
    } else if (portFilterRes.isFailure) {
      err = portFilterRes.error?.displayMessage();
    } else if (urlFilterRes.isFailure) {
      err = urlFilterRes.error?.displayMessage();
    } else if (bindingRes.isFailure) {
      err = bindingRes.error?.displayMessage();
    } else if (speedRes.isFailure) {
      err = speedRes.error?.displayMessage();
    } else if (gameRes.isFailure) {
      err = gameRes.error?.displayMessage();
    } else if (defaultRes.isFailure) {
      err = defaultRes.error?.displayMessage();
    } else if (macDefaultRes.isFailure) {
      err = macDefaultRes.error?.displayMessage();
    } else if (urlDefaultRes.isFailure) {
      err = urlDefaultRes.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        fwSwitch: fwSwitchRes.data?.toJson() ?? const <String, dynamic>{},
        dmz: dmzRes.data?.toJson() ?? const <String, dynamic>{},
        remoteWebPort: remoteRes.data?.toJson() ?? const <String, dynamic>{},
        upnp: upnpRes.data?.toJson() ?? const <String, dynamic>{},
        ddos: ddosRes.data?.toJson() ?? const <String, dynamic>{},
        simpleAccess: simpleRes.data?.toJson() ?? const <String, dynamic>{},
        parentControl: parentRes.data?.toJson() ?? const <String, dynamic>{},
        portForward: _datasOf(portForwardRes.data?.toJson()),
        systemPort:
            systemPortRes.data?.toJson()['systemPort']?.toString() ?? '',
        ipPortFilter: _datasOf(ipPortRes.data?.toJson()),
        macFilterRules: _datasOf(macFilterRes.data?.toJson()),
        portFilter: _datasOf(portFilterRes.data?.toJson()),
        urlFilter: _datasOf(urlFilterRes.data?.toJson()),
        ipMacBinding: _datasOf(bindingRes.data?.toJson()),
        speedLimit: _datasOf(speedRes.data?.toJson()),
        gameTraffic: _datasOf(gameRes.data?.toJson()),
        defaultFilter: _datasOf(defaultRes.data?.toJson()),
        macDefaultFilter: _datasOf(macDefaultRes.data?.toJson()),
        urlDefaultFilter: _datasOf(urlDefaultRes.data?.toJson()),
        errorMessage: err,
        clearError: err == null,
      ),
    );
  }

  Future<bool> _applyOk(Emitter<FirewallState> emit) async {
    final res = await _firewallApi.applyFilter();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return false;
    }
    return true;
  }

  Future<void> _finishList(
    Emitter<FirewallState> emit,
    HttpResponse<dynamic> res,
  ) async {
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final applied = await _applyOk(emit);
    if (!applied) {
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'saved'));
    add(const FirewallRefreshed());
  }

  Future<void> _finishConfig(
    Emitter<FirewallState> emit,
    HttpResponse<dynamic> res,
  ) async {
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'saved'));
    add(const FirewallRefreshed());
  }

  Future<void> _onFwSwitch(
    FwSwitchApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setFirewallSwitch(
      data: <String, dynamic>{'fw_switch': event.enabled ? '1' : '0'},
    );
    await _finishConfig(emit, res);
  }

  Future<void> _onDmz(DmzApplied event, Emitter<FirewallState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setDmz(data: event.data);
    await _finishConfig(emit, res);
  }

  Future<void> _onRemoteWebPort(
    RemoteWebPortApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setRemoteWebPort(data: event.data);
    await _finishConfig(emit, res);
  }

  Future<void> _onUpnp(UpnpApplied event, Emitter<FirewallState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setUpnpStatus(
      data: <String, dynamic>{'upnpSwitch': event.enabled ? '1' : '0'},
    );
    await _finishConfig(emit, res);
  }

  Future<void> _onDdos(DdosApplied event, Emitter<FirewallState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setDdos(data: event.data);
    await _finishConfig(emit, res);
  }

  Future<void> _onSimpleAccess(
    SimpleAccessApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setSimpleAccess(data: event.data);
    await _finishConfig(emit, res);
  }

  Future<void> _onParent(
    ParentApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setParentControl(
      data: <String, dynamic>{'enable': event.enabled ? '1' : '0'},
    );
    await _finishConfig(emit, res);
  }

  Future<void> _onPortForward(
    PortForwardApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setPortForward(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onIpPortFilter(
    IpPortFilterApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setIpPortFilter(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onMacFilterRules(
    MacFilterRulesApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setMacFilterRules(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onPortFilter(
    PortFilterApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setPortFilter(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onUrlFilter(
    UrlFilterApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setUrlFilter(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onBinding(
    BindingApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setIpMacBinding(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onSpeedLimit(
    SpeedLimitApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setSpeedLimit(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onGameTraffic(
    GameTrafficApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setGameTraffic(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onDefaultPolicy(
    DefaultPolicyApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final datas = <dynamic>[
      <String, dynamic>{
        'enableRule': true,
        'acceptAll': event.acceptAll,
        'ippro': 'IPV4',
      },
      <String, dynamic>{
        'enableRule': true,
        'acceptAll': event.acceptAll,
        'ippro': 'IPV6',
      },
    ];
    HttpResponse<dynamic> res;
    if (event.isUrl) {
      res = await _firewallApi.setUrlDefaultFilter(datas: datas);
    } else {
      res = await _firewallApi.setDefaultFilter(datas: datas);
      if (!res.isFailure) {
        res = await _firewallApi.setMacDefaultFilter(datas: datas);
      }
    }
    await _finishList(emit, res);
  }
}
