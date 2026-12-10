import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/http/device_api.dart';
import 'package:zlt_x28/http/models/http_error.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/system_api.dart';
import 'package:zlt_x28/models/sys_info.dart';
import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/device_version_info.dart';
import 'package:zlt_x28/models/date_time_settings.dart';
import 'package:zlt_x28/models/dst_settings.dart';
import 'package:zlt_x28/models/adb_switch.dart';
import 'package:zlt_x28/models/modem_log_switch.dart';
import 'package:zlt_x28/models/sys_service.dart';
import 'package:zlt_x28/models/ssh_settings.dart';
import 'package:zlt_x28/models/comm_log_backup.dart';
import 'package:zlt_x28/models/unormal_reboot.dart';
import 'package:zlt_x28/models/tr069_log_switch.dart';
import 'package:zlt_x28/models/sfp_ipa.dart';
import 'package:zlt_x28/models/lights_out.dart';
import 'package:zlt_x28/models/wifi_schedule.dart';
import 'package:zlt_x28/models/restart_timer.dart';
import 'package:zlt_x28/models/log_info.dart';
import 'package:zlt_x28/models/remote_capture.dart';
import 'package:zlt_x28/models/self_check.dart';
import 'package:zlt_x28/models/auto_upgrade.dart';
import 'package:zlt_x28/models/fota.dart';
import 'package:zlt_x28/models/multi_apn.dart';
import 'package:zlt_x28/models/apn_info_process.dart';
import 'package:zlt_x28/models/data_switch.dart';
import 'package:zlt_x28/models/data_roaming.dart';
import 'package:zlt_x28/models/detection_version.dart';
import 'package:zlt_x28/models/apn_config.dart';

part 'system_event.dart';
part 'system_state.dart';

class SystemBloc extends Bloc<SystemEvent, SystemState> {
  SystemBloc({
    required this._deviceApi,
    required this._networkApi,
    required this._systemApi,
  }) : super(const SystemState.initial()) {
    on<SystemStarted>(_onLoad);
    on<SystemRefreshed>(_onLoad);
    on<SystemRebootRequested>(_onReboot);
    on<DataSwitchApplied>(_onDataSwitch);
    on<RoamingApplied>(_onRoaming);
    on<ApnApplied>(_onApn);
    on<PasswdChanged>(_onPasswdChanged);
    on<UsernameChanged>(_onUsernameChanged);
    on<LanguageApplied>(_onLanguageApplied);
    on<DateTimeApplied>(_onDateTimeApplied);
    on<SyncClientTimeRequested>(_onSyncClientTime);
    on<DstApplied>(_onDstApplied);
    on<AdbApplied>(_onAdbApplied);
    on<ModemLogApplied>(_onModemLogApplied);
    on<SysServiceApplied>(_onSysServiceApplied);
    on<SshApplied>(_onSshApplied);
    on<CommLogApplied>(_onCommLogApplied);
    on<UnormalRebootApplied>(_onUnormalRebootApplied);
    on<Tr069LogApplied>(_onTr069LogApplied);
    on<RestoreFactoryRequested>(_onRestoreFactory);
    on<SfpApplied>(_onSfpApplied);
    on<LightsOutApplied>(_onLightsOutApplied);
    on<WifiScheduleApplied>(_onWifiScheduleApplied);
    on<RestartTimerApplied>(_onRestartTimerApplied);
    on<LogInfoApplied>(_onLogInfoApplied);
    on<SysLogRequested>(_onSysLogRequested);
    on<PingRunRequested>(_onPingRun);
    on<PingResultCleared>(_onPingCleared);
    on<TraceResultCleared>(_onTraceCleared);
    on<SysLogClearRequested>(_onSysLogClear);
    on<LogExportRequested>(_onLogExport);
    on<ConfigExportRequested>(_onConfigExport);
    on<ConfigImportRequested>(_onConfigImport);
    on<DetectionRequested>(_onDetection);
    on<UpgradeNowRequested>(_onUpgradeNow);
    on<FirmwareUploadRequested>(_onFirmwareUpload);
    on<ConfigUpdateRequested>(_onConfigUpdate);
    on<PingStopRequested>(_onPingStop);
    on<TraceRunRequested>(_onTraceRun);
    on<TraceStopRequested>(_onTraceStop);
    on<TcpdumpStartRequested>(_onTcpdumpStart);
    on<TcpdumpStopRequested>(_onTcpdumpStop);
    on<TcpdumpStatusRequested>(_onTcpdumpStatus);
    on<RemoteCaptureApplied>(_onRemoteCaptureApplied);
    on<SelfCheckRunRequested>(_onSelfCheckRun);
    on<AutoUpgradeApplied>(_onAutoUpgradeApplied);
    on<FotaApplied>(_onFotaApplied);
    on<MultiApnApplied>(_onMultiApnApplied);
    on<MainApnMoveRequested>(_onMainApnMoveRequested);
  }

  final DeviceApi _deviceApi;
  final NetworkApi _networkApi;
  final SystemApi _systemApi;
  bool _pingStopped = false;
  bool _traceStopped = false;

  Future<void> _onLoad(SystemEvent event, Emitter<SystemState> emit) async {
    emit(state.copyWith(loading: true, clearError: true, clearMessage: true));
    final sys = await _deviceApi.getSysInfo();
    final dev = await _deviceApi.getDeviceInfo();
    final ver = await _deviceApi.getDeviceVersionInfo();
    final data = await _networkApi.getDataSwitch();
    final roam = await _networkApi.getDataRoaming();
    final apn = await _networkApi.getApnConfig();
    final dateTimeRes = await _systemApi.getDateTime();
    final dstRes = await _systemApi.getDstSettings();
    final adbRes = await _systemApi.getAdbSwitch();
    final modemLogRes = await _systemApi.getModemLogSwitch();
    final serviceRes = await _systemApi.getSysService();
    final sshRes = await _systemApi.getSshSettings();
    final commLogRes = await _systemApi.getCommLogBackup();
    final unormalRes = await _systemApi.getUnormalReboot();
    final tr069LogRes = await _systemApi.getTr069LogSwitch();
    final sfpRes = await _systemApi.getSfpIpa();
    final lightsRes = await _systemApi.getLightsOut();
    final wifiSchedRes = await _systemApi.getWifiSchedule();
    final restartRes = await _systemApi.getRestartTimer();
    final logInfoRes = await _systemApi.getLogInfo();
    final remoteCapRes = await _systemApi.getRemoteCapture();
    final selfCheckRes = await _systemApi.getSelfCheck();
    final autoUpgradeRes = await _systemApi.getAutoUpgrade();
    final detectionRes = await _systemApi.getDetectionVersion();
    final fotaRes = await _systemApi.getFota();
    final lteCalRes = await _systemApi.getLteCalibration();
    final nrCalRes = await _systemApi.getNrCalibration();
    final wcdmaCalRes = await _systemApi.getWcdmaCalibration();
    final endcRes = await _systemApi.getEndcInfo();
    final mountRes = await _systemApi.getMountInfo();
    final sysLogRes = await _systemApi.getSysLog();
    final multiApnRes = await _systemApi.getMultiApn();
    final apnProcessRes = await _systemApi.getApnInfoProcess();

    String? err;
    if (sys.isFailure) {
      err = sys.error?.displayMessage();
    } else if (dev.isFailure) {
      err = dev.error?.displayMessage();
    } else if (ver.isFailure) {
      err = ver.error?.displayMessage();
    } else if (data.isFailure) {
      err = data.error?.displayMessage();
    } else if (roam.isFailure) {
      err = roam.error?.displayMessage();
    } else if (apn.isFailure) {
      err = apn.error?.displayMessage();
    } else if (dateTimeRes.isFailure) {
      err = dateTimeRes.error?.displayMessage();
    } else if (dstRes.isFailure) {
      err = dstRes.error?.displayMessage();
    } else if (adbRes.isFailure) {
      err = adbRes.error?.displayMessage();
    } else if (modemLogRes.isFailure) {
      err = modemLogRes.error?.displayMessage();
    } else if (serviceRes.isFailure) {
      err = serviceRes.error?.displayMessage();
    } else if (sshRes.isFailure) {
      err = sshRes.error?.displayMessage();
    } else if (commLogRes.isFailure) {
      err = commLogRes.error?.displayMessage();
    } else if (unormalRes.isFailure) {
      err = unormalRes.error?.displayMessage();
    } else if (tr069LogRes.isFailure) {
      err = tr069LogRes.error?.displayMessage();
    } else if (sfpRes.isFailure) {
      err = sfpRes.error?.displayMessage();
    } else if (lightsRes.isFailure) {
      err = lightsRes.error?.displayMessage();
    } else if (wifiSchedRes.isFailure) {
      err = wifiSchedRes.error?.displayMessage();
    } else if (restartRes.isFailure) {
      err = restartRes.error?.displayMessage();
    } else if (logInfoRes.isFailure) {
      err = logInfoRes.error?.displayMessage();
    } else if (remoteCapRes.isFailure) {
      err = remoteCapRes.error?.displayMessage();
    } else if (selfCheckRes.isFailure) {
      err = selfCheckRes.error?.displayMessage();
    } else if (autoUpgradeRes.isFailure) {
      err = autoUpgradeRes.error?.displayMessage();
    } else if (detectionRes.isFailure) {
      err = detectionRes.error?.displayMessage();
    } else if (fotaRes.isFailure) {
      err = fotaRes.error?.displayMessage();
    } else if (multiApnRes.isFailure) {
      err = multiApnRes.error?.displayMessage();
    } else if (apnProcessRes.isFailure) {
      err = apnProcessRes.error?.displayMessage();
    }

    emit(
      state.copyWith(
        loading: false,
        errorMessage: err,
        clearError: err == null,
        sysInfo: sys.data ?? const SysInfo(),
        deviceInfo: dev.data ?? const DeviceInfo(),
        versionInfo: ver.data ?? const DeviceVersionInfo(),
        dataSwitch: data.data ?? const DataSwitch(),
        roaming: roam.data ?? const DataRoaming(),
        apn: apn.data ?? const ApnConfig(),
        dateTime: dateTimeRes.data ?? const DateTimeSettings(),
        dst: dstRes.data ?? const DstSettings(),
        adb: adbRes.data ?? const AdbSwitch(),
        modemLog: modemLogRes.data ?? const ModemLogSwitch(),
        sysService: serviceRes.data ?? const SysService(),
        ssh: sshRes.data ?? const SshSettings(),
        commLog: commLogRes.data ?? const CommLogBackup(),
        unormal: unormalRes.data ?? const UnormalReboot(),
        tr069Log: tr069LogRes.data ?? const Tr069LogSwitch(),
        sfpIpa: sfpRes.data ?? const SfpIpa(),
        lightsOut: lightsRes.data ?? const LightsOut(),
        wifiSchedule: wifiSchedRes.data ?? const WifiSchedule(),
        restartTimer: restartRes.data ?? const RestartTimer(),
        logInfo: logInfoRes.data ?? const LogInfo(),
        remoteCapture: remoteCapRes.data ?? const RemoteCapture(),
        selfCheck: selfCheckRes.data ?? const SelfCheck(<String, dynamic>{}),
        autoUpgrade: autoUpgradeRes.data ?? const AutoUpgrade(),
        detectionVersion: detectionRes.data ?? const DetectionVersion(),
        upgradeStatus: null,
        exportPath: null,
        fota: fotaRes.data ?? const Fota(),
        lteCal: lteCalRes.isSuccess
            ? (lteCalRes.data?.message ?? '')
            : (lteCalRes.error?.displayMessage() ?? ''),
        nrCal: nrCalRes.isSuccess
            ? (nrCalRes.data?.message ?? '')
            : (nrCalRes.error?.displayMessage() ?? ''),
        wcdmaCal: wcdmaCalRes.isSuccess
            ? (wcdmaCalRes.data?.message ?? '')
            : (wcdmaCalRes.error?.displayMessage() ?? ''),
        endcInfo: endcRes.isSuccess
            ? (endcRes.data?.message ?? '')
            : (endcRes.error?.displayMessage() ?? ''),
        mountInfo: mountRes.data?.mountInfo ?? '',
        sysLogText: sysLogRes.data?.toJson()['text']?.toString() ?? '',
        multiApn: multiApnRes.data ?? const MultiApn(),
        apnProcess: apnProcessRes.data ?? const ApnInfoProcess(),
      ),
    );
  }

  Future<void> _onReboot(
    SystemRebootRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.rebootDevice(rebootType: event.rebootType);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'reboot'));
  }

  Future<void> _onDataSwitch(
    DataSwitchApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setDataSwitch(data: event.data);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'data_switch'));
    add(const SystemRefreshed());
  }

  Future<void> _onRoaming(
    RoamingApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setDataRoaming(data: event.data);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'roaming'));
    add(const SystemRefreshed());
  }

  Future<void> _onApn(ApnApplied event, Emitter<SystemState> emit) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _networkApi.setApnConfig(data: event.data);
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: 'apn'));
    add(const SystemRefreshed());
  }

  Future<void> _finishSaved(
    Emitter<SystemState> emit,
    HttpError? error, {
    String message = 'saved',
  }) async {
    if (error != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: error.displayMessage(),
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, successMessage: message));
    add(const SystemRefreshed());
  }

  Future<void> _onPasswdChanged(
    PasswdChanged event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setChangePasswd(
      oldPassword: event.oldPassword,
      newPassword: event.newPassword,
    );
    await _finishSaved(emit, res, message: 'passwd_changed');
  }

  Future<void> _onUsernameChanged(
    UsernameChanged event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setChangeUsername(
      oldUsername: event.oldUsername,
      newUsername: event.newUsername,
    );
    await _finishSaved(emit, res);
  }

  Future<void> _onLanguageApplied(
    LanguageApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setLanguage(
      language: event.code.toUpperCase(),
    );
    await _finishSaved(emit, res);
  }

  Future<void> _onDateTimeApplied(
    DateTimeApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setDateTime(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onSyncClientTime(
    SyncClientTimeRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.syncClientTime(time: DateTime.now());
    await _finishSaved(emit, res);
  }

  Future<void> _onDstApplied(
    DstApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setDstSettings(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onAdbApplied(
    AdbApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setAdbSwitch(enabled: event.enabled);
    await _finishSaved(emit, res);
  }

  Future<void> _onModemLogApplied(
    ModemLogApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setModemLogSwitch(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onSysServiceApplied(
    SysServiceApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setSysService(enabled: event.enabled);
    await _finishSaved(emit, res);
  }

  Future<void> _onSshApplied(
    SshApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setSshSettings(enabled: event.enabled);
    await _finishSaved(emit, res);
  }

  Future<void> _onCommLogApplied(
    CommLogApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setCommLogBackup(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onUnormalRebootApplied(
    UnormalRebootApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setUnormalReboot(enabled: event.enabled);
    await _finishSaved(emit, res);
  }

  Future<void> _onTr069LogApplied(
    Tr069LogApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setTr069LogSwitch(enabled: event.enabled);
    await _finishSaved(emit, res);
  }

  Future<void> _onRestoreFactory(
    RestoreFactoryRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.restoreFactory();
    await _finishSaved(emit, res, message: 'factory_reset');
  }

  Future<void> _onSfpApplied(
    SfpApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setSfpIpa(value: event.value);
    await _finishSaved(emit, res);
  }

  Future<void> _onLightsOutApplied(
    LightsOutApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setLightsOut(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onWifiScheduleApplied(
    WifiScheduleApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setWifiSchedule(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onRestartTimerApplied(
    RestartTimerApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setRestartTimer(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onLogInfoApplied(
    LogInfoApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setLogInfo(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onSysLogRequested(
    SysLogRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.getSysLog();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        sysLogText: res.data!.toJson()['text']?.toString() ?? '',
        clearError: true,
      ),
    );
  }

  Future<void> _onPingRun(
    PingRunRequested event,
    Emitter<SystemState> emit,
  ) async {
    _pingStopped = false;
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.sendNetworkTool(
      subcmd: 0,
      extra: <String, dynamic>{
        'pingTimes': event.cycle ? '-1' : event.times,
        'url': event.url,
      },
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, clearError: true));
    // Panel polls the result file every second until ping statistics
    // appear (or the destination is unreachable, or the user stops it).
    for (var i = 0; i < 120 && !_pingStopped; i++) {
      await Future<void>.delayed(const Duration(seconds: 1));
      if (_pingStopped) {
        break;
      }
      final fileRes = await _systemApi.getFileData(url: '/tmp/tzwww/pingrt');
      if (fileRes.isFailure) {
        continue;
      }
      final text = fileRes.data!.toJson()['text']?.toString() ?? '';
      emit(state.copyWith(pingResult: text, clearError: true));
      if (text.contains('statistic') ||
          text.contains('Network is unreachable')) {
        break;
      }
    }
  }

  void _onPingCleared(PingResultCleared event, Emitter<SystemState> emit) {
    emit(state.copyWith(pingResult: ''));
  }

  void _onTraceCleared(TraceResultCleared event, Emitter<SystemState> emit) {
    emit(state.copyWith(traceResult: ''));
  }

  Future<void> _onPingStop(
    PingStopRequested event,
    Emitter<SystemState> emit,
  ) async {
    _pingStopped = true;
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.sendNetworkTool(
      subcmd: 0,
      extra: <String, dynamic>{'pingTimes': '0', 'url': ''},
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, clearError: true));
  }

  Future<void> _onTraceRun(
    TraceRunRequested event,
    Emitter<SystemState> emit,
  ) async {
    _traceStopped = false;
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.sendNetworkTool(
      subcmd: 2,
      extra: <String, dynamic>{
        'stopped': '0',
        'port': event.port,
        'url': event.url,
      },
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, clearError: true));
    // Panel polls the result file every 5 seconds until the trace ends
    // (stable output / unreachable), or the user stops it.
    var lastText = '';
    var stableCount = 0;
    for (var i = 0; i < 24 && !_traceStopped; i++) {
      await Future<void>.delayed(const Duration(seconds: 5));
      if (_traceStopped) {
        break;
      }
      final fileRes = await _systemApi.getFileData(
        url: '/tmp/tzwww/tracepathrt',
      );
      if (fileRes.isFailure) {
        continue;
      }
      final text = fileRes.data!.toJson()['text']?.toString() ?? '';
      emit(state.copyWith(traceResult: text, clearError: true));
      if (text.contains('unreachable')) {
        break;
      }
      if (text.isNotEmpty && text == lastText) {
        stableCount++;
        if (stableCount >= 2) {
          break;
        }
      } else {
        stableCount = 0;
      }
      lastText = text;
    }
  }

  Future<void> _onTraceStop(
    TraceStopRequested event,
    Emitter<SystemState> emit,
  ) async {
    _traceStopped = true;
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.sendNetworkTool(
      subcmd: 2,
      extra: <String, dynamic>{'stopped': '1', 'port': '-1', 'url': ''},
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, clearError: true));
  }

  Future<void> _onTcpdumpStart(
    TcpdumpStartRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.sendNetworkTool(
      subcmd: 1,
      extra: <String, dynamic>{'stopped': '0', 'if': event.iface},
    );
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
    add(const SystemRefreshed());
  }

  Future<void> _onTcpdumpStop(
    TcpdumpStopRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.sendNetworkTool(
      subcmd: 1,
      extra: <String, dynamic>{'stopped': '1', 'if': ''},
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(state.copyWith(actionLoading: false, clearError: true));
  }

  Future<void> _onTcpdumpStatus(
    TcpdumpStatusRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.sendNetworkTool(
      subcmd: 1,
      extra: <String, dynamic>{'if': event.iface},
      isPost: false,
    );
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final raw = res.data!.toJson()['message']?.toString() ?? '';
    emit(
      state.copyWith(
        actionLoading: false,
        tcpdumpStatus: _formatTcpdumpStatus(raw),
        clearError: true,
      ),
    );
  }

  String _formatTcpdumpStatus(String raw) {
    final parts = raw.split(',');
    if (parts.length < 2) {
      return raw;
    }
    final running = parts[0].trim();
    final sizeBytes = int.tryParse(parts[1].trim()) ?? 0;
    final String sizeText;
    if (sizeBytes >= 1024) {
      final kb = (sizeBytes / 1024 * 10).round() / 10;
      sizeText = '$kb KB';
    } else {
      sizeText = '$sizeBytes B';
    }
    return '$running, $sizeText';
  }

  Future<void> _onSysLogClear(
    SysLogClearRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.clearSysLog();
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    emit(
      state.copyWith(actionLoading: false, sysLogText: '', clearError: true),
    );
  }

  Future<void> _exportFile(
    Emitter<SystemState> emit,
    Future<HttpError?> Function() trigger,
    String remotePath,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await trigger();
    if (res != null) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.displayMessage(),
        ),
      );
      return;
    }
    try {
      final path = await _systemApi.downloadRouterFile(remotePath);
      emit(
        state.copyWith(
          actionLoading: false,
          exportPath: path,
          successMessage: 'exported',
          clearError: true,
        ),
      );
    } catch (ex) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: 'Export failed: $ex',
        ),
      );
    }
  }

  Future<void> _onLogExport(
    LogExportRequested event,
    Emitter<SystemState> emit,
  ) async {
    if (event.hwSecurity) {
      await _exportFile(
        emit,
        _systemApi.exportHwSecurityLog,
        '/web_event_log.tar.gz.encode',
      );
    } else {
      await _exportFile(
        emit,
        _systemApi.exportSysLog,
        '/logs_backup.tar.gz.encode',
      );
    }
  }

  Future<void> _onConfigExport(
    ConfigExportRequested event,
    Emitter<SystemState> emit,
  ) async {
    await _exportFile(
      emit,
      _systemApi.exportConfig,
      '/cfg_export_config_file.conf',
    );
  }

  Future<void> _onConfigImport(
    ConfigImportRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final upload = await _systemApi.uploadRouterFile(file: File(event.path));
    if (upload.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: upload.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final res = await _systemApi.configLoader(configFile: event.name);
    await _finishSaved(emit, res);
  }

  Future<void> _onDetection(
    DetectionRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.getDetectionVersion();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        detectionVersion: res.data ?? const DetectionVersion(),
        successMessage: 'detection_done',
        clearError: true,
      ),
    );
  }

  Future<void> _onUpgradeNow(
    UpgradeNowRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(
        actionLoading: true,
        clearError: true,
        clearMessage: true,
        upgradeStatus: 'downloading',
      ),
    );
    final res = await _systemApi.upgradeImmediately();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          upgradeStatus: null,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    for (var i = 0; i < 80; i++) {
      await Future<void>.delayed(const Duration(seconds: 3));
      final poll = await _systemApi.pollUpgradeStatus();
      if (poll.isFailure) {
        continue;
      }
      final raw = poll.data!.raw;
      final status = raw['upgrade_from_web']?.toString() ?? '';
      if (status == '2') {
        emit(state.copyWith(upgradeStatus: 'downloading'));
      } else if (status == '3') {
        emit(state.copyWith(upgradeStatus: 'upgrading'));
      } else if (status == '4') {
        emit(
          state.copyWith(
            actionLoading: false,
            upgradeStatus: null,
            errorMessage: 'Upgrade download failed',
          ),
        );
        return;
      } else if (status == '5') {
        emit(
          state.copyWith(
            actionLoading: false,
            upgradeStatus: null,
            successMessage: 'upgrade_done',
            clearError: true,
          ),
        );
        return;
      } else if (status == '7') {
        emit(
          state.copyWith(
            actionLoading: false,
            upgradeStatus: null,
            successMessage: 'detection_done',
            clearError: true,
          ),
        );
        return;
      }
    }
    emit(state.copyWith(actionLoading: false, upgradeStatus: null));
  }

  Future<void> _onFirmwareUpload(
    FirmwareUploadRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final upload = await _systemApi.uploadRouterFile(file: File(event.path));
    if (upload.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: upload.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final res = await _systemApi.updatePartial(fileName: event.name);
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final code = res.data?.message?.trim() ?? '';
    if (code != '0') {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: 'Firmware update failed ($code)',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        successMessage: 'upgrade_done',
        clearError: true,
      ),
    );
  }

  Future<void> _onConfigUpdate(
    ConfigUpdateRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final upload = await _systemApi.uploadRouterFile(file: File(event.path));
    if (upload.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: upload.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    final isZip = event.name.toLowerCase().endsWith('.zip');
    final res = await _systemApi.configUpdate(
      fileName: event.name,
      isZip: isZip,
    );
    if (res != null) {
      await _finishSaved(emit, res);
      return;
    }
    if (!isZip) {
      final restore = await _systemApi.restoreFactory();
      await _finishSaved(emit, restore);
      return;
    }
    await _finishSaved(emit, null);
  }

  Future<void> _onRemoteCaptureApplied(
    RemoteCaptureApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setRemoteCapture(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onSelfCheckRun(
    SelfCheckRunRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.runSelfCheck();
    if (res.isFailure) {
      emit(
        state.copyWith(
          actionLoading: false,
          errorMessage: res.error?.displayMessage() ?? 'Error',
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        actionLoading: false,
        selfCheck: SelfCheck.fromJson(res.data!.raw),
        successMessage: 'saved',
        clearError: true,
      ),
    );
  }

  Future<void> _onAutoUpgradeApplied(
    AutoUpgradeApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setAutoUpgrade(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onFotaApplied(
    FotaApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setFota(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onMultiApnApplied(
    MultiApnApplied event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    final res = await _systemApi.setMultiApn(data: event.data);
    await _finishSaved(emit, res);
  }

  Future<void> _onMainApnMoveRequested(
    MainApnMoveRequested event,
    Emitter<SystemState> emit,
  ) async {
    emit(
      state.copyWith(actionLoading: true, clearError: true, clearMessage: true),
    );
    // Panel move flow: read the APN list, pick the first free slot number,
    // then move the named main APN into the multi-APN list.
    final listRes = await _systemApi.getApnInfoProcess();
    final used = <int>{};
    if (listRes.data != null) {
      for (final entry in listRes.data!.apnList) {
        final no = int.tryParse((entry.apnNo ?? '').trim());
        if (no != null) {
          used.add(no);
        }
      }
    }
    var freeNo = 1;
    while (used.contains(freeNo)) {
      freeNo++;
    }
    final res = await _systemApi.moveMainApn(
      apnNo: freeNo.toString(),
      oldApnName: event.oldApnName,
    );
    await _finishSaved(emit, res);
  }
}
