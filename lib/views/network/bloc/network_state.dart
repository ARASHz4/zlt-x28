part of 'network_bloc.dart';

class NetworkState extends Equatable {
  const NetworkState({
    required this.loading,
    required this.actionLoading,
    required this.wan,
    required this.lan,
    required this.lte,
    required this.dhcp,
    required this.multiDhcp,
    required this.vlan,
    required this.staticLease,
    required this.ipMacBinding,
    required this.routeTable,
    required this.networkSet,
    required this.trafficLimit,
    required this.broadband,
    required this.multiWan,
    required this.netModeSwitch,
    required this.wanLinkDetect,
    required this.arpAging,
    required this.wlanWanMode,
    required this.signal,
    required this.dhcpClients,
    this.errorMessage,
    this.successMessage,
  });

  const NetworkState.initial()
    : loading = true,
      actionLoading = false,
      wan = const WanInfo(),
      lan = const LanInfo(),
      lte = const LteStatus(<String, dynamic>{}),
      dhcp = const DhcpConfig(),
      multiDhcp = const MultiDhcpConfig(),
      vlan = const VlanConfig(),
      staticLease = const <StaticLeaseEntry>[],
      ipMacBinding = const <IpMacBindingEntry>[],
      routeTable = const <RouteEntry>[],
      networkSet = const NetworkSetMode(),
      trafficLimit = const TrafficLimit(),
      broadband = const BroadbandConfig(),
      multiWan = const MultiWanConfig(<String, dynamic>{}),
      netModeSwitch = const NetworkModeSwitch(),
      wanLinkDetect = const WanLinkDetect(),
      arpAging = const ArpAging(),
      wlanWanMode = const WlanWanMode(),
      signal = const NetworkSignal(),
      dhcpClients = const <DhcpClientEntry>[],
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final WanInfo wan;
  final LanInfo lan;
  final LteStatus lte;
  final DhcpConfig dhcp;
  final MultiDhcpConfig multiDhcp;
  final VlanConfig vlan;
  final List<StaticLeaseEntry> staticLease;
  final List<IpMacBindingEntry> ipMacBinding;
  final List<RouteEntry> routeTable;
  final NetworkSetMode networkSet;
  final TrafficLimit trafficLimit;
  final BroadbandConfig broadband;
  final MultiWanConfig multiWan;
  final NetworkModeSwitch netModeSwitch;
  final WanLinkDetect wanLinkDetect;
  final ArpAging arpAging;
  final WlanWanMode wlanWanMode;
  final NetworkSignal signal;
  final List<DhcpClientEntry> dhcpClients;
  final String? errorMessage;
  final String? successMessage;

  NetworkState copyWith({
    bool? loading,
    bool? actionLoading,
    WanInfo? wan,
    LanInfo? lan,
    LteStatus? lte,
    DhcpConfig? dhcp,
    MultiDhcpConfig? multiDhcp,
    VlanConfig? vlan,
    List<StaticLeaseEntry>? staticLease,
    List<IpMacBindingEntry>? ipMacBinding,
    List<RouteEntry>? routeTable,
    NetworkSetMode? networkSet,
    TrafficLimit? trafficLimit,
    BroadbandConfig? broadband,
    MultiWanConfig? multiWan,
    NetworkModeSwitch? netModeSwitch,
    WanLinkDetect? wanLinkDetect,
    ArpAging? arpAging,
    WlanWanMode? wlanWanMode,
    NetworkSignal? signal,
    List<DhcpClientEntry>? dhcpClients,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
  }) {
    return NetworkState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      wan: wan ?? this.wan,
      lan: lan ?? this.lan,
      lte: lte ?? this.lte,
      dhcp: dhcp ?? this.dhcp,
      multiDhcp: multiDhcp ?? this.multiDhcp,
      vlan: vlan ?? this.vlan,
      staticLease: staticLease ?? this.staticLease,
      ipMacBinding: ipMacBinding ?? this.ipMacBinding,
      routeTable: routeTable ?? this.routeTable,
      networkSet: networkSet ?? this.networkSet,
      trafficLimit: trafficLimit ?? this.trafficLimit,
      broadband: broadband ?? this.broadband,
      multiWan: multiWan ?? this.multiWan,
      netModeSwitch: netModeSwitch ?? this.netModeSwitch,
      wanLinkDetect: wanLinkDetect ?? this.wanLinkDetect,
      arpAging: arpAging ?? this.arpAging,
      wlanWanMode: wlanWanMode ?? this.wlanWanMode,
      signal: signal ?? this.signal,
      dhcpClients: dhcpClients ?? this.dhcpClients,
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
      wan,
      lan,
      lte,
      dhcp,
      multiDhcp,
      vlan,
      staticLease,
      ipMacBinding,
      routeTable,
      networkSet,
      trafficLimit,
      broadband,
      multiWan,
      netModeSwitch,
      wanLinkDetect,
      arpAging,
      wlanWanMode,
      signal,
      dhcpClients,
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}
