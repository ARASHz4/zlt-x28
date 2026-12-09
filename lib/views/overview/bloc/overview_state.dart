part of 'overview_bloc.dart';

class OverviewState extends Equatable {
  const OverviewState({
    required this.loading,
    required this.sysStatus,
    required this.deviceInfo,
    required this.wanInfo,
    required this.wifi24,
    required this.wifi5,
    this.errorMessage,
    this.lastUpdated,
  });

  const OverviewState.initial()
      : loading = true,
        sysStatus = const <String, dynamic>{},
        deviceInfo = const <String, dynamic>{},
        wanInfo = const <String, dynamic>{},
        wifi24 = const <String, dynamic>{},
        wifi5 = const <String, dynamic>{},
        errorMessage = null,
        lastUpdated = null;

  final bool loading;
  final Map<String, dynamic> sysStatus;
  final Map<String, dynamic> deviceInfo;
  final Map<String, dynamic> wanInfo;
  final Map<String, dynamic> wifi24;
  final Map<String, dynamic> wifi5;
  final String? errorMessage;
  final DateTime? lastUpdated;

  OverviewState copyWith({
    bool? loading,
    Map<String, dynamic>? sysStatus,
    Map<String, dynamic>? deviceInfo,
    Map<String, dynamic>? wanInfo,
    Map<String, dynamic>? wifi24,
    Map<String, dynamic>? wifi5,
    String? errorMessage,
    DateTime? lastUpdated,
    bool clearError = false,
  }) {
    return OverviewState(
      loading: loading ?? this.loading,
      sysStatus: sysStatus ?? this.sysStatus,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      wanInfo: wanInfo ?? this.wanInfo,
      wifi24: wifi24 ?? this.wifi24,
      wifi5: wifi5 ?? this.wifi5,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      loading,
      sysStatus,
      deviceInfo,
      wanInfo,
      wifi24,
      wifi5,
      errorMessage ?? '',
      lastUpdated?.millisecondsSinceEpoch ?? 0,
    ];
  }
}
