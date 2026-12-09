part of 'system_bloc.dart';

class SystemState extends Equatable {
  const SystemState({
    required this.loading,
    required this.actionLoading,
    required this.sysInfo,
    required this.deviceInfo,
    required this.versionInfo,
    required this.dataSwitch,
    required this.roaming,
    required this.apn,
    this.errorMessage,
    this.successMessage,
  });

  const SystemState.initial()
    : loading = true,
      actionLoading = false,
      sysInfo = const <String, dynamic>{},
      deviceInfo = const <String, dynamic>{},
      versionInfo = const <String, dynamic>{},
      dataSwitch = const <String, dynamic>{},
      roaming = const <String, dynamic>{},
      apn = const <String, dynamic>{},
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final Map<String, dynamic> sysInfo;
  final Map<String, dynamic> deviceInfo;
  final Map<String, dynamic> versionInfo;
  final Map<String, dynamic> dataSwitch;
  final Map<String, dynamic> roaming;
  final Map<String, dynamic> apn;
  final String? errorMessage;
  final String? successMessage;

  SystemState copyWith({
    bool? loading,
    bool? actionLoading,
    Map<String, dynamic>? sysInfo,
    Map<String, dynamic>? deviceInfo,
    Map<String, dynamic>? versionInfo,
    Map<String, dynamic>? dataSwitch,
    Map<String, dynamic>? roaming,
    Map<String, dynamic>? apn,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
  }) {
    return SystemState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      sysInfo: sysInfo ?? this.sysInfo,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      versionInfo: versionInfo ?? this.versionInfo,
      dataSwitch: dataSwitch ?? this.dataSwitch,
      roaming: roaming ?? this.roaming,
      apn: apn ?? this.apn,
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
      sysInfo,
      deviceInfo,
      versionInfo,
      dataSwitch,
      roaming,
      apn,
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}
