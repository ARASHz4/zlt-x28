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
    required this.upgradeStatus,
    required this.exportPath,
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
      sysInfo = const SysInfo(),
      deviceInfo = const DeviceInfo(),
      versionInfo = const DeviceVersionInfo(),
      dataSwitch = const DataSwitch(),
      roaming = const DataRoaming(),
      apn = const ApnConfig(<String, dynamic>{}),
      dateTime = const DateTimeSettings(),
      dst = const DstSettings(),
      adb = const AdbSwitch(),
      modemLog = const ModemLogSwitch(),
      sysService = const SysService(),
      ssh = const SshSettings(),
      commLog = const CommLogBackup(),
      unormal = const UnormalReboot(),
      tr069Log = const Tr069LogSwitch(),
      sfpIpa = const SfpIpa(),
      lightsOut = const LightsOut(),
      wifiSchedule = const WifiSchedule(),
      restartTimer = const RestartTimer(),
      logInfo = const LogInfo(),
      remoteCapture = const RemoteCapture(),
      selfCheck = const SelfCheck(<String, dynamic>{}),
      autoUpgrade = const AutoUpgrade(),
      fota = const Fota(),
      sysLogText = '',
      pingResult = '',
      traceResult = '',
      tcpdumpStatus = '',
      detectionVersion = const DetectionVersion(),
      upgradeStatus = null,
      exportPath = null,
      lteCal = '',
      nrCal = '',
      wcdmaCal = '',
      endcInfo = '',
      mountInfo = '',
      multiApn = const MultiApn(),
      apnProcess = const ApnInfoProcess(),
      errorMessage = null,
      successMessage = null;

  final bool loading;
  final bool actionLoading;
  final SysInfo sysInfo;
  final DeviceInfo deviceInfo;
  final DeviceVersionInfo versionInfo;
  final DataSwitch dataSwitch;
  final DataRoaming roaming;
  final ApnConfig apn;
  final DateTimeSettings dateTime;
  final DstSettings dst;
  final AdbSwitch adb;
  final ModemLogSwitch modemLog;
  final SysService sysService;
  final SshSettings ssh;
  final CommLogBackup commLog;
  final UnormalReboot unormal;
  final Tr069LogSwitch tr069Log;
  final SfpIpa sfpIpa;
  final LightsOut lightsOut;
  final WifiSchedule wifiSchedule;
  final RestartTimer restartTimer;
  final LogInfo logInfo;
  final RemoteCapture remoteCapture;
  final SelfCheck selfCheck;
  final AutoUpgrade autoUpgrade;
  final Fota fota;
  final String sysLogText;
  final String pingResult;
  final String traceResult;
  final String tcpdumpStatus;
  final DetectionVersion detectionVersion;
  final String? upgradeStatus;
  final String? exportPath;
  final String lteCal;
  final String nrCal;
  final String wcdmaCal;
  final String endcInfo;
  final String mountInfo;
  final MultiApn multiApn;
  final ApnInfoProcess apnProcess;
  final String? errorMessage;
  final String? successMessage;

  SystemState copyWith({
    bool? loading,
    bool? actionLoading,
    SysInfo? sysInfo,
    DeviceInfo? deviceInfo,
    DeviceVersionInfo? versionInfo,
    DataSwitch? dataSwitch,
    DataRoaming? roaming,
    ApnConfig? apn,
    DateTimeSettings? dateTime,
    DstSettings? dst,
    AdbSwitch? adb,
    ModemLogSwitch? modemLog,
    SysService? sysService,
    SshSettings? ssh,
    CommLogBackup? commLog,
    UnormalReboot? unormal,
    Tr069LogSwitch? tr069Log,
    SfpIpa? sfpIpa,
    LightsOut? lightsOut,
    WifiSchedule? wifiSchedule,
    RestartTimer? restartTimer,
    LogInfo? logInfo,
    RemoteCapture? remoteCapture,
    SelfCheck? selfCheck,
    AutoUpgrade? autoUpgrade,
    Fota? fota,
    String? sysLogText,
    String? pingResult,
    String? traceResult,
    String? tcpdumpStatus,
    DetectionVersion? detectionVersion,
    String? upgradeStatus,
    String? exportPath,
    String? lteCal,
    String? nrCal,
    String? wcdmaCal,
    String? endcInfo,
    String? mountInfo,
    MultiApn? multiApn,
    ApnInfoProcess? apnProcess,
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
      upgradeStatus: upgradeStatus ?? this.upgradeStatus,
      exportPath: exportPath ?? this.exportPath,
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
      upgradeStatus,
      exportPath,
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
