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
    required this.dateTime,
    required this.dst,
    required this.adb,
    required this.modemLog,
    required this.sysService,
    required this.ssh,
    required this.commLog,
    required this.unormal,
    required this.tr069Log,
    required this.sfpIpa,
    required this.lightsOut,
    required this.wifiSchedule,
    required this.restartTimer,
    required this.logInfo,
    required this.remoteCapture,
    required this.selfCheck,
    required this.autoUpgrade,
    required this.fota,
    required this.sysLogText,
    required this.pingResult,
    required this.traceResult,
    required this.tcpdumpStatus,
    required this.detectionVersion,
    required this.lteCal,
    required this.nrCal,
    required this.wcdmaCal,
    required this.endcInfo,
    required this.mountInfo,
    required this.multiApn,
    required this.apnProcess,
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
      dateTime = const <String, dynamic>{},
      dst = const <String, dynamic>{},
      adb = const <String, dynamic>{},
      modemLog = const <String, dynamic>{},
      sysService = const <String, dynamic>{},
      ssh = const <String, dynamic>{},
      commLog = const <String, dynamic>{},
      unormal = const <String, dynamic>{},
      tr069Log = const <String, dynamic>{},
      sfpIpa = const <String, dynamic>{},
      lightsOut = const <String, dynamic>{},
      wifiSchedule = const <String, dynamic>{},
      restartTimer = const <String, dynamic>{},
      logInfo = const <String, dynamic>{},
      remoteCapture = const <String, dynamic>{},
      selfCheck = const <String, dynamic>{},
      autoUpgrade = const <String, dynamic>{},
      fota = const <String, dynamic>{},
      sysLogText = '',
      pingResult = '',
      traceResult = '',
      tcpdumpStatus = '',
      detectionVersion = '',
      lteCal = '',
      nrCal = '',
      wcdmaCal = '',
      endcInfo = '',
      mountInfo = '',
      multiApn = const <String, dynamic>{},
      apnProcess = const <String, dynamic>{},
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
  final Map<String, dynamic> dateTime;
  final Map<String, dynamic> dst;
  final Map<String, dynamic> adb;
  final Map<String, dynamic> modemLog;
  final Map<String, dynamic> sysService;
  final Map<String, dynamic> ssh;
  final Map<String, dynamic> commLog;
  final Map<String, dynamic> unormal;
  final Map<String, dynamic> tr069Log;
  final Map<String, dynamic> sfpIpa;
  final Map<String, dynamic> lightsOut;
  final Map<String, dynamic> wifiSchedule;
  final Map<String, dynamic> restartTimer;
  final Map<String, dynamic> logInfo;
  final Map<String, dynamic> remoteCapture;
  final Map<String, dynamic> selfCheck;
  final Map<String, dynamic> autoUpgrade;
  final Map<String, dynamic> fota;
  final String sysLogText;
  final String pingResult;
  final String traceResult;
  final String tcpdumpStatus;
  final String detectionVersion;
  final String lteCal;
  final String nrCal;
  final String wcdmaCal;
  final String endcInfo;
  final String mountInfo;
  final Map<String, dynamic> multiApn;
  final Map<String, dynamic> apnProcess;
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
    Map<String, dynamic>? dateTime,
    Map<String, dynamic>? dst,
    Map<String, dynamic>? adb,
    Map<String, dynamic>? modemLog,
    Map<String, dynamic>? sysService,
    Map<String, dynamic>? ssh,
    Map<String, dynamic>? commLog,
    Map<String, dynamic>? unormal,
    Map<String, dynamic>? tr069Log,
    Map<String, dynamic>? sfpIpa,
    Map<String, dynamic>? lightsOut,
    Map<String, dynamic>? wifiSchedule,
    Map<String, dynamic>? restartTimer,
    Map<String, dynamic>? logInfo,
    Map<String, dynamic>? remoteCapture,
    Map<String, dynamic>? selfCheck,
    Map<String, dynamic>? autoUpgrade,
    Map<String, dynamic>? fota,
    String? sysLogText,
    String? pingResult,
    String? traceResult,
    String? tcpdumpStatus,
    String? detectionVersion,
    String? lteCal,
    String? nrCal,
    String? wcdmaCal,
    String? endcInfo,
    String? mountInfo,
    Map<String, dynamic>? multiApn,
    Map<String, dynamic>? apnProcess,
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
      dateTime: dateTime ?? this.dateTime,
      dst: dst ?? this.dst,
      adb: adb ?? this.adb,
      modemLog: modemLog ?? this.modemLog,
      sysService: sysService ?? this.sysService,
      ssh: ssh ?? this.ssh,
      commLog: commLog ?? this.commLog,
      unormal: unormal ?? this.unormal,
      tr069Log: tr069Log ?? this.tr069Log,
      sfpIpa: sfpIpa ?? this.sfpIpa,
      lightsOut: lightsOut ?? this.lightsOut,
      wifiSchedule: wifiSchedule ?? this.wifiSchedule,
      restartTimer: restartTimer ?? this.restartTimer,
      logInfo: logInfo ?? this.logInfo,
      remoteCapture: remoteCapture ?? this.remoteCapture,
      selfCheck: selfCheck ?? this.selfCheck,
      autoUpgrade: autoUpgrade ?? this.autoUpgrade,
      fota: fota ?? this.fota,
      sysLogText: sysLogText ?? this.sysLogText,
      pingResult: pingResult ?? this.pingResult,
      traceResult: traceResult ?? this.traceResult,
      tcpdumpStatus: tcpdumpStatus ?? this.tcpdumpStatus,
      detectionVersion: detectionVersion ?? this.detectionVersion,
      lteCal: lteCal ?? this.lteCal,
      nrCal: nrCal ?? this.nrCal,
      wcdmaCal: wcdmaCal ?? this.wcdmaCal,
      endcInfo: endcInfo ?? this.endcInfo,
      mountInfo: mountInfo ?? this.mountInfo,
      multiApn: multiApn ?? this.multiApn,
      apnProcess: apnProcess ?? this.apnProcess,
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
      dateTime,
      dst,
      adb,
      modemLog,
      sysService,
      ssh,
      commLog,
      unormal,
      tr069Log,
      sfpIpa,
      lightsOut,
      wifiSchedule,
      restartTimer,
      logInfo,
      remoteCapture,
      selfCheck,
      autoUpgrade,
      fota,
      sysLogText,
      pingResult,
      traceResult,
      tcpdumpStatus,
      detectionVersion,
      lteCal,
      nrCal,
      wcdmaCal,
      endcInfo,
      mountInfo,
      multiApn,
      apnProcess,
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}
