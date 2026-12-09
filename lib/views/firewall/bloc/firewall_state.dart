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
    this.errorMessage,
    this.successMessage,
  });

  const FirewallState.initial()
    : loading = true,
      actionLoading = false,
      fwSwitch = const <String, dynamic>{},
      dmz = const <String, dynamic>{},
      remoteWebPort = const <String, dynamic>{},
      upnp = const <String, dynamic>{},
      ddos = const <String, dynamic>{},
      simpleAccess = const <String, dynamic>{},
      parentControl = const <String, dynamic>{},
      portForward = const <dynamic>[],
      systemPort = '',
      ipPortFilter = const <dynamic>[],
      macFilterRules = const <dynamic>[],
      portFilter = const <dynamic>[],
      urlFilter = const <dynamic>[],
      ipMacBinding = const <dynamic>[],
      speedLimit = const <dynamic>[],
      gameTraffic = const <dynamic>[],
      defaultFilter = const <dynamic>[],
      macDefaultFilter = const <dynamic>[],
      urlDefaultFilter = const <dynamic>[],
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final Map<String, dynamic> fwSwitch;
  final Map<String, dynamic> dmz;
  final Map<String, dynamic> remoteWebPort;
  final Map<String, dynamic> upnp;
  final Map<String, dynamic> ddos;
  final Map<String, dynamic> simpleAccess;
  final Map<String, dynamic> parentControl;
  final List<dynamic> portForward;
  final String systemPort;
  final List<dynamic> ipPortFilter;
  final List<dynamic> macFilterRules;
  final List<dynamic> portFilter;
  final List<dynamic> urlFilter;
  final List<dynamic> ipMacBinding;
  final List<dynamic> speedLimit;
  final List<dynamic> gameTraffic;
  final List<dynamic> defaultFilter;
  final List<dynamic> macDefaultFilter;
  final List<dynamic> urlDefaultFilter;
  final String? errorMessage;
  final String? successMessage;

  FirewallState copyWith({
    bool? loading,
    bool? actionLoading,
    Map<String, dynamic>? fwSwitch,
    Map<String, dynamic>? dmz,
    Map<String, dynamic>? remoteWebPort,
    Map<String, dynamic>? upnp,
    Map<String, dynamic>? ddos,
    Map<String, dynamic>? simpleAccess,
    Map<String, dynamic>? parentControl,
    List<dynamic>? portForward,
    String? systemPort,
    List<dynamic>? ipPortFilter,
    List<dynamic>? macFilterRules,
    List<dynamic>? portFilter,
    List<dynamic>? urlFilter,
    List<dynamic>? ipMacBinding,
    List<dynamic>? speedLimit,
    List<dynamic>? gameTraffic,
    List<dynamic>? defaultFilter,
    List<dynamic>? macDefaultFilter,
    List<dynamic>? urlDefaultFilter,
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
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}
