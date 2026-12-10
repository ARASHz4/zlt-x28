import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/firewall_api.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/models/firewall_switch.dart';
import 'package:zlt_x28/models/dmz.dart';
import 'package:zlt_x28/models/remote_web_port.dart';
import 'package:zlt_x28/models/upnp_status.dart';
import 'package:zlt_x28/models/ddos.dart';
import 'package:zlt_x28/models/simple_access.dart';
import 'package:zlt_x28/models/parent_control.dart';
import 'package:zlt_x28/models/port_forward.dart';
import 'package:zlt_x28/models/ip_port_filter.dart';
import 'package:zlt_x28/models/firewall_mac_filter.dart';
import 'package:zlt_x28/models/url_filter.dart';
import 'package:zlt_x28/models/speed_limit.dart';
import 'package:zlt_x28/models/game_traffic.dart';
import 'package:zlt_x28/models/default_filter.dart';
import 'package:zlt_x28/models/mac_default_filter.dart';
import 'package:zlt_x28/models/url_default_filter.dart';
import 'package:zlt_x28/models/ip_mac_binding.dart';
import 'package:zlt_x28/models/port_filter.dart';
import 'package:zlt_x28/models/acl_entry.dart';
import 'package:zlt_x28/models/static_arp_entry.dart';
import 'package:zlt_x28/models/parent_url_entry.dart';
import 'package:zlt_x28/models/parent_time_entry.dart';
import 'package:zlt_x28/models/parent_speed_entry.dart';
import 'package:zlt_x28/models/dhcp_client_entry.dart';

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
    on<AclApplied>(_onAcl);
    on<StaticArpApplied>(_onStaticArp);
    on<ParentalUrlApplied>(_onParentalUrl);
    on<ParentalTimeApplied>(_onParentalTime);
    on<ParentalSpeedApplied>(_onParentalSpeed);
  }

  final FirewallApi _firewallApi;
  final NetworkApi _networkApi;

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
    final aclRes = await _firewallApi.getAclFilter();
    final staticArpRes = await _firewallApi.getStaticArpBinding();
    final parentUrlRes = await _firewallApi.getParentalUrl();
    final parentTimeRes = await _firewallApi.getParentalTime();
    final parentSpeedRes = await _firewallApi.getParentalSpeed();
    final dhcpClientsRes = await _networkApi.getDhcpClients();
    final globalStatusRes = await _networkApi.getGlobalStatus();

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
    } else if (aclRes.isFailure) {
      err = aclRes.error?.displayMessage();
    } else if (staticArpRes.isFailure) {
      err = staticArpRes.error?.displayMessage();
    } else if (parentUrlRes.isFailure) {
      err = parentUrlRes.error?.displayMessage();
    } else if (parentTimeRes.isFailure) {
      err = parentTimeRes.error?.displayMessage();
    } else if (parentSpeedRes.isFailure) {
      err = parentSpeedRes.error?.displayMessage();
    } else if (dhcpClientsRes.isFailure) {
      err = dhcpClientsRes.error?.displayMessage();
    } else if (globalStatusRes.isFailure) {
      err = globalStatusRes.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        fwSwitch: fwSwitchRes.data ?? const FirewallSwitch(),
        dmz: dmzRes.data ?? const Dmz(),
        remoteWebPort: remoteRes.data ?? const RemoteWebPort(),
        upnp: upnpRes.data ?? const UpnpStatus(),
        ddos: ddosRes.data ?? const Ddos(),
        simpleAccess: simpleRes.data ?? const SimpleAccess(),
        parentControl: parentRes.data ?? const ParentControl(),
        portForward: portForwardRes.data?.datas ?? const <PortForwardEntry>[],
        systemPort: systemPortRes.data?.systemPort ?? '',
        ipPortFilter: ipPortRes.data?.datas ?? const <IpPortFilterEntry>[],
        macFilterRules:
            macFilterRes.data?.datas ?? const <FirewallMacFilterEntry>[],
        portFilter: portFilterRes.data?.datas ?? const <PortFilterEntry>[],
        urlFilter: urlFilterRes.data?.datas ?? const <UrlFilterEntry>[],
        ipMacBinding: bindingRes.data?.datas ?? const <IpMacBindingEntry>[],
        speedLimit: speedRes.data?.datas ?? const <SpeedLimitEntry>[],
        gameTraffic: gameRes.data?.datas ?? const <GameTrafficEntry>[],
        defaultFilter: defaultRes.data?.datas ?? const <DefaultFilterEntry>[],
        macDefaultFilter:
            macDefaultRes.data?.datas ?? const <MacDefaultFilterEntry>[],
        urlDefaultFilter:
            urlDefaultRes.data?.datas ?? const <UrlDefaultFilterEntry>[],
        aclFilter: aclRes.data?.datas ?? const <AclEntry>[],
        staticArpBinding: staticArpRes.data?.datas ?? const <StaticArpEntry>[],
        parentalUrl: parentUrlRes.data?.datas ?? const <ParentUrlEntry>[],
        parentalTime: parentTimeRes.data?.datas ?? const <ParentTimeEntry>[],
        parentalSpeed: parentSpeedRes.data?.datas ?? const <ParentSpeedEntry>[],
        dhcpClients: dhcpClientsRes.data?.entries ?? const <DhcpClientEntry>[],
        localIp: globalStatusRes.data?.localIp ?? '',
        errorMessage: err,
        clearError: err == null,
      ),
    );
  }

  Future<bool> _applyOk(Emitter<FirewallState> emit) async {
    final res = await _firewallApi.applyFilter();
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return false;
    }
    return true;
  }

  Future<void> _finishList(Emitter<FirewallState> emit, HttpError? res) async {
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
    HttpError? res,
  ) async {
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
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
      enabled: event.enabled,
      level: event.level,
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
    final res = await _firewallApi.setRemoteWebPort(
      isHttps: event.data.httpType?.trim() == '2',
      port: event.port,
    );
    await _finishList(emit, res);
  }

  Future<void> _onUpnp(UpnpApplied event, Emitter<FirewallState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setUpnpStatus(enabled: event.enabled);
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
    await _finishList(emit, res);
  }

  Future<void> _onParent(
    ParentApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setParentControl(enabled: event.enabled);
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

  Future<void> _onAcl(AclApplied event, Emitter<FirewallState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setAclFilter(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onStaticArp(
    StaticArpApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setStaticArpBinding(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onParentalUrl(
    ParentalUrlApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setParentalUrl(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onParentalTime(
    ParentalTimeApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setParentalTime(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onParentalSpeed(
    ParentalSpeedApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _firewallApi.setParentalSpeed(datas: event.datas);
    await _finishList(emit, res);
  }

  Future<void> _onDefaultPolicy(
    DefaultPolicyApplied event,
    Emitter<FirewallState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    HttpError? res;
    if (event.isUrl) {
      res = await _firewallApi.setUrlDefaultFilter(
        datas: <UrlDefaultFilterEntry>[
          UrlDefaultFilterEntry(
            enableRule: true,
            acceptAll: event.acceptAll,
            ippro: 'IPV4',
          ),
          UrlDefaultFilterEntry(
            enableRule: true,
            acceptAll: event.acceptAll,
            ippro: 'IPV6',
          ),
        ],
      );
      if (res == null && state.urlFilter.isNotEmpty) {
        res = await _firewallApi.setUrlFilter(
          datas: state.urlFilter.map((entry) {
            return entry.copyWith(enableLink: !event.acceptAll);
          }).toList(),
        );
      }
    } else {
      res = await _firewallApi.setDefaultFilter(
        datas: <DefaultFilterEntry>[
          DefaultFilterEntry(
            enableRule: true,
            acceptAll: event.acceptAll,
            ippro: 'IPV4',
          ),
          DefaultFilterEntry(
            enableRule: true,
            acceptAll: event.acceptAll,
            ippro: 'IPV6',
          ),
        ],
      );
      res ??= await _firewallApi.setMacDefaultFilter(
        datas: <MacDefaultFilterEntry>[
          MacDefaultFilterEntry(
            enableRule: true,
            acceptAll: event.acceptAll,
            ippro: 'IPV4',
          ),
          MacDefaultFilterEntry(
            enableRule: true,
            acceptAll: event.acceptAll,
            ippro: 'IPV6',
          ),
        ],
      );
      // Panel cascade: re-post each rule list with enableLink flipped
      // relative to the new default policy, then apply (in _finishList).
      if (res == null && state.macFilterRules.isNotEmpty) {
        res = await _firewallApi.setMacFilterRules(
          datas: state.macFilterRules.map((entry) {
            return entry.copyWith(enableLink: !event.acceptAll);
          }).toList(),
        );
      }
      if (res == null && state.ipPortFilter.isNotEmpty) {
        res = await _firewallApi.setIpPortFilter(
          datas: state.ipPortFilter.map((entry) {
            return entry.copyWith(enableLink: !event.acceptAll);
          }).toList(),
        );
      }
      if (res == null && state.portFilter.isNotEmpty) {
        res = await _firewallApi.setPortFilter(
          datas: state.portFilter.map((entry) {
            return entry.copyWith(enableLink: !event.acceptAll);
          }).toList(),
        );
      }
    }
    await _finishList(emit, res);
  }
}
