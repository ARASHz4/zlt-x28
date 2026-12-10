part of 'firewall_bloc.dart';

class FirewallState extends Equatable {
  const FirewallState({
    required this.loading,
    required this.actionLoading,
    required this.fwSwitch,
    required this.dmz,
    required this.remoteWebPort,
    required this.upnp,
    required this.ddos,
    required this.simpleAccess,
    required this.parentControl,
    required this.portForward,
    required this.systemPort,
    required this.ipPortFilter,
    required this.macFilterRules,
    required this.portFilter,
    required this.urlFilter,
    required this.ipMacBinding,
    required this.speedLimit,
    required this.gameTraffic,
    required this.defaultFilter,
    required this.macDefaultFilter,
    required this.urlDefaultFilter,
    required this.aclFilter,
    required this.staticArpBinding,
    required this.parentalUrl,
    required this.parentalTime,
    required this.parentalSpeed,
    required this.dhcpClients,
    required this.localIp,
    this.errorMessage,
    this.successMessage,
  });

  const FirewallState.initial()
    : loading = true,
      actionLoading = false,
      fwSwitch = const FirewallSwitch(),
      dmz = const Dmz(),
      remoteWebPort = const RemoteWebPort(),
      upnp = const UpnpStatus(),
      ddos = const Ddos(),
      simpleAccess = const SimpleAccess(),
      parentControl = const ParentControl(),
      portForward = const <PortForwardEntry>[],
      systemPort = '',
      ipPortFilter = const <IpPortFilterEntry>[],
      macFilterRules = const <FirewallMacFilterEntry>[],
      portFilter = const <PortFilterEntry>[],
      urlFilter = const <UrlFilterEntry>[],
      ipMacBinding = const <IpMacBindingEntry>[],
      speedLimit = const <SpeedLimitEntry>[],
      gameTraffic = const <GameTrafficEntry>[],
      defaultFilter = const <DefaultFilterEntry>[],
      macDefaultFilter = const <MacDefaultFilterEntry>[],
      urlDefaultFilter = const <UrlDefaultFilterEntry>[],
      aclFilter = const <AclEntry>[],
      staticArpBinding = const <StaticArpEntry>[],
      parentalUrl = const <ParentUrlEntry>[],
      parentalTime = const <ParentTimeEntry>[],
      parentalSpeed = const <ParentSpeedEntry>[],
      dhcpClients = const <DhcpClientEntry>[],
      localIp = '',
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final FirewallSwitch fwSwitch;
  final Dmz dmz;
  final RemoteWebPort remoteWebPort;
  final UpnpStatus upnp;
  final Ddos ddos;
  final SimpleAccess simpleAccess;
  final ParentControl parentControl;
  final List<PortForwardEntry> portForward;
  final String systemPort;
  final List<IpPortFilterEntry> ipPortFilter;
  final List<FirewallMacFilterEntry> macFilterRules;
  final List<PortFilterEntry> portFilter;
  final List<UrlFilterEntry> urlFilter;
  final List<IpMacBindingEntry> ipMacBinding;
  final List<SpeedLimitEntry> speedLimit;
  final List<GameTrafficEntry> gameTraffic;
  final List<DefaultFilterEntry> defaultFilter;
  final List<MacDefaultFilterEntry> macDefaultFilter;
  final List<UrlDefaultFilterEntry> urlDefaultFilter;
  final List<AclEntry> aclFilter;
  final List<StaticArpEntry> staticArpBinding;
  final List<ParentUrlEntry> parentalUrl;
  final List<ParentTimeEntry> parentalTime;
  final List<ParentSpeedEntry> parentalSpeed;
  final List<DhcpClientEntry> dhcpClients;
  final String localIp;
  final String? errorMessage;
  final String? successMessage;

  FirewallState copyWith({
    bool? loading,
    bool? actionLoading,
    FirewallSwitch? fwSwitch,
    Dmz? dmz,
    RemoteWebPort? remoteWebPort,
    UpnpStatus? upnp,
    Ddos? ddos,
    SimpleAccess? simpleAccess,
    ParentControl? parentControl,
    List<PortForwardEntry>? portForward,
    String? systemPort,
    List<IpPortFilterEntry>? ipPortFilter,
    List<FirewallMacFilterEntry>? macFilterRules,
    List<PortFilterEntry>? portFilter,
    List<UrlFilterEntry>? urlFilter,
    List<IpMacBindingEntry>? ipMacBinding,
    List<SpeedLimitEntry>? speedLimit,
    List<GameTrafficEntry>? gameTraffic,
    List<DefaultFilterEntry>? defaultFilter,
    List<MacDefaultFilterEntry>? macDefaultFilter,
    List<UrlDefaultFilterEntry>? urlDefaultFilter,
    List<AclEntry>? aclFilter,
    List<StaticArpEntry>? staticArpBinding,
    List<ParentUrlEntry>? parentalUrl,
    List<ParentTimeEntry>? parentalTime,
    List<ParentSpeedEntry>? parentalSpeed,
    List<DhcpClientEntry>? dhcpClients,
    String? localIp,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
  }) {
    return FirewallState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      fwSwitch: fwSwitch ?? this.fwSwitch,
      dmz: dmz ?? this.dmz,
      remoteWebPort: remoteWebPort ?? this.remoteWebPort,
      upnp: upnp ?? this.upnp,
      ddos: ddos ?? this.ddos,
      simpleAccess: simpleAccess ?? this.simpleAccess,
      parentControl: parentControl ?? this.parentControl,
      portForward: portForward ?? this.portForward,
      systemPort: systemPort ?? this.systemPort,
      ipPortFilter: ipPortFilter ?? this.ipPortFilter,
      macFilterRules: macFilterRules ?? this.macFilterRules,
      portFilter: portFilter ?? this.portFilter,
      urlFilter: urlFilter ?? this.urlFilter,
      ipMacBinding: ipMacBinding ?? this.ipMacBinding,
      speedLimit: speedLimit ?? this.speedLimit,
      gameTraffic: gameTraffic ?? this.gameTraffic,
      defaultFilter: defaultFilter ?? this.defaultFilter,
      macDefaultFilter: macDefaultFilter ?? this.macDefaultFilter,
      urlDefaultFilter: urlDefaultFilter ?? this.urlDefaultFilter,
      aclFilter: aclFilter ?? this.aclFilter,
      staticArpBinding: staticArpBinding ?? this.staticArpBinding,
      parentalUrl: parentalUrl ?? this.parentalUrl,
      parentalTime: parentalTime ?? this.parentalTime,
      parentalSpeed: parentalSpeed ?? this.parentalSpeed,
      dhcpClients: dhcpClients ?? this.dhcpClients,
      localIp: localIp ?? this.localIp,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearMessage
          ? null
          : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      loading,
      actionLoading,
      fwSwitch,
      dmz,
      remoteWebPort,
      upnp,
      ddos,
      simpleAccess,
      parentControl,
      portForward,
      systemPort,
      ipPortFilter,
      macFilterRules,
      portFilter,
      urlFilter,
      ipMacBinding,
      speedLimit,
      gameTraffic,
      defaultFilter,
      macDefaultFilter,
      urlDefaultFilter,
      aclFilter,
      staticArpBinding,
      parentalUrl,
      parentalTime,
      parentalSpeed,
      dhcpClients,
      localIp,
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}
