import 'package:zlt_x28/models/adb_switch.dart';
import 'package:zlt_x28/models/apn_info_process.dart';
import 'package:zlt_x28/models/auto_upgrade.dart';
import 'package:zlt_x28/models/comm_log_backup.dart';
import 'package:zlt_x28/models/date_time_settings.dart';
import 'package:zlt_x28/models/detection_version.dart';
import 'package:zlt_x28/models/dst_settings.dart';
import 'package:zlt_x28/models/endc_info.dart';
import 'package:zlt_x28/models/fota.dart';
import 'package:zlt_x28/models/lights_out.dart';
import 'package:zlt_x28/models/log_info.dart';
import 'package:zlt_x28/models/lte_calibration.dart';
import 'package:zlt_x28/models/modem_log_switch.dart';
import 'package:zlt_x28/models/mount_info.dart';
import 'package:zlt_x28/models/multi_apn.dart';
import 'package:zlt_x28/models/nr_calibration.dart';
import 'package:zlt_x28/models/remote_capture.dart';
import 'package:zlt_x28/models/restart_timer.dart';
import 'package:zlt_x28/models/self_check.dart';
import 'package:zlt_x28/models/sfp_ipa.dart';
import 'package:zlt_x28/models/ssh_settings.dart';
import 'package:zlt_x28/models/sys_service.dart';
import 'package:zlt_x28/models/tr069_log_switch.dart';
import 'package:zlt_x28/models/unormal_reboot.dart';
import 'package:zlt_x28/models/wcdma_calibration.dart';
import 'package:zlt_x28/models/wifi_schedule.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class SystemParseJson extends ParseJson {
  DateTimeSettings? dateTimeSettingsResponse(Map<String, dynamic> json) {
    try {
      return DateTimeSettings.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DstSettings? dstSettingsResponse(Map<String, dynamic> json) {
    try {
      return DstSettings.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  AdbSwitch? adbSwitchResponse(Map<String, dynamic> json) {
    try {
      return AdbSwitch.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  ModemLogSwitch? modemLogSwitchResponse(Map<String, dynamic> json) {
    try {
      return ModemLogSwitch.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SysService? sysServiceResponse(Map<String, dynamic> json) {
    try {
      return SysService.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SshSettings? sshSettingsResponse(Map<String, dynamic> json) {
    try {
      return SshSettings.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  CommLogBackup? commLogBackupResponse(Map<String, dynamic> json) {
    try {
      return CommLogBackup.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  UnormalReboot? unormalRebootResponse(Map<String, dynamic> json) {
    try {
      return UnormalReboot.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Tr069LogSwitch? tr069LogSwitchResponse(Map<String, dynamic> json) {
    try {
      return Tr069LogSwitch.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SfpIpa? sfpIpaResponse(Map<String, dynamic> json) {
    try {
      return SfpIpa.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LightsOut? lightsOutResponse(Map<String, dynamic> json) {
    try {
      return LightsOut.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WifiSchedule? wifiScheduleResponse(Map<String, dynamic> json) {
    try {
      return WifiSchedule.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  RestartTimer? restartTimerResponse(Map<String, dynamic> json) {
    try {
      return RestartTimer.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LogInfo? logInfoResponse(Map<String, dynamic> json) {
    try {
      return LogInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  RemoteCapture? remoteCaptureResponse(Map<String, dynamic> json) {
    try {
      return RemoteCapture.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SelfCheck? selfCheckResponse(Map<String, dynamic> json) {
    try {
      return SelfCheck.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  AutoUpgrade? autoUpgradeResponse(Map<String, dynamic> json) {
    try {
      return AutoUpgrade.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DetectionVersion? detectionVersionResponse(Map<String, dynamic> json) {
    try {
      return DetectionVersion.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Fota? fotaResponse(Map<String, dynamic> json) {
    try {
      return Fota.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LteCalibration? lteCalibrationResponse(Map<String, dynamic> json) {
    try {
      return LteCalibration.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  NrCalibration? nrCalibrationResponse(Map<String, dynamic> json) {
    try {
      return NrCalibration.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WcdmaCalibration? wcdmaCalibrationResponse(Map<String, dynamic> json) {
    try {
      return WcdmaCalibration.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  EndcInfo? endcInfoResponse(Map<String, dynamic> json) {
    try {
      return EndcInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MountInfo? mountInfoResponse(Map<String, dynamic> json) {
    try {
      return MountInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MultiApn? multiApnResponse(Map<String, dynamic> json) {
    try {
      return MultiApn.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  ApnInfoProcess? apnInfoProcessResponse(Map<String, dynamic> json) {
    try {
      return ApnInfoProcess.fromJson(json);
    } catch (_) {
      return null;
    }
  }
}
