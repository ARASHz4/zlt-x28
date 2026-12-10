part of 'overview_bloc.dart';

class OverviewState extends Equatable {
  const OverviewState({
    required this.loading,
    required this.actionLoading,
    required this.sysStatus,
    required this.deviceInfo,
    required this.wanInfo,
    required this.wifi24,
    required this.wifi5,
    required this.dashboard,
    required this.multiWan,
    required this.multiWired,
    required this.wireless24,
    required this.wireless5g,
    required this.clients24Count,
    required this.clients5gCount,
    this.errorMessage,
    this.successMessage,
    this.lastUpdated,
  });

  const OverviewState.initial()
    : loading = true,
      actionLoading = false,
      sysStatus = const SysStatus(),
      deviceInfo = const DeviceInfo(),
      wanInfo = const WanInfo(),
      wifi24 = const WifiInfo(),
      wifi5 = const WifiInfo(),
      dashboard = const DashboardInfo(),
      multiWan = const <MultiWanEntry>[],
      multiWired = const <MultiWiredEntry>[],
      wireless24 = const WirelessConfig(),
      wireless5g = const Wireless5gConfig(),
      clients24Count = 0,
      clients5gCount = 0,
      errorMessage = null,
      successMessage = null,
      lastUpdated = null;

  final bool loading;
  final bool actionLoading;
  final SysStatus sysStatus;
  final DeviceInfo deviceInfo;
  final WanInfo wanInfo;
  final WifiInfo wifi24;
  final WifiInfo wifi5;
  final DashboardInfo dashboard;
  final List<MultiWanEntry> multiWan;
  final List<MultiWiredEntry> multiWired;
  final WirelessConfig wireless24;
  final Wireless5gConfig wireless5g;
  final int clients24Count;
  final int clients5gCount;
  final String? errorMessage;
  final String? successMessage;
  final DateTime? lastUpdated;

  OverviewState copyWith({
    bool? loading,
    bool? actionLoading,
    SysStatus? sysStatus,
    DeviceInfo? deviceInfo,
    WanInfo? wanInfo,
    WifiInfo? wifi24,
    WifiInfo? wifi5,
    DashboardInfo? dashboard,
    List<MultiWanEntry>? multiWan,
    List<MultiWiredEntry>? multiWired,
    WirelessConfig? wireless24,
    Wireless5gConfig? wireless5g,
    int? clients24Count,
    int? clients5gCount,
    String? errorMessage,
    String? successMessage,
    DateTime? lastUpdated,
    bool clearError = false,
    bool clearMessage = false,
  }) {
    return OverviewState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      sysStatus: sysStatus ?? this.sysStatus,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      wanInfo: wanInfo ?? this.wanInfo,
      wifi24: wifi24 ?? this.wifi24,
      wifi5: wifi5 ?? this.wifi5,
      dashboard: dashboard ?? this.dashboard,
      multiWan: multiWan ?? this.multiWan,
      multiWired: multiWired ?? this.multiWired,
      wireless24: wireless24 ?? this.wireless24,
      wireless5g: wireless5g ?? this.wireless5g,
      clients24Count: clients24Count ?? this.clients24Count,
      clients5gCount: clients5gCount ?? this.clients5gCount,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearMessage
          ? null
          : (successMessage ?? this.successMessage),
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      loading,
      actionLoading,
      sysStatus,
      deviceInfo,
      wanInfo,
      wifi24,
      wifi5,
      dashboard,
      multiWan,
      multiWired,
      wireless24,
      wireless5g,
      clients24Count,
      clients5gCount,
      errorMessage ?? '',
      successMessage ?? '',
      lastUpdated?.millisecondsSinceEpoch ?? 0,
    ];
  }
}
