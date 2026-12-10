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
import 'package:flutter/foundation.dart';

class SystemParseJson extends ParseJson {
  DateTimeSettings? dateTimeSettingsResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return DateTimeSettings.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  DstSettings? dstSettingsResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return DstSettings.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  AdbSwitch? adbSwitchResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return AdbSwitch.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  ModemLogSwitch? modemLogSwitchResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return ModemLogSwitch.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SysService? sysServiceResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SysService.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SshSettings? sshSettingsResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SshSettings.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  CommLogBackup? commLogBackupResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return CommLogBackup.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  UnormalReboot? unormalRebootResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return UnormalReboot.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Tr069LogSwitch? tr069LogSwitchResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Tr069LogSwitch.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SfpIpa? sfpIpaResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SfpIpa.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  LightsOut? lightsOutResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return LightsOut.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WifiSchedule? wifiScheduleResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WifiSchedule.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  RestartTimer? restartTimerResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return RestartTimer.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  LogInfo? logInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return LogInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  RemoteCapture? remoteCaptureResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return RemoteCapture.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SelfCheck? selfCheckResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SelfCheck.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  AutoUpgrade? autoUpgradeResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return AutoUpgrade.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  DetectionVersion? detectionVersionResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return DetectionVersion.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Fota? fotaResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Fota.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  LteCalibration? lteCalibrationResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return LteCalibration.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  NrCalibration? nrCalibrationResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return NrCalibration.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WcdmaCalibration? wcdmaCalibrationResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WcdmaCalibration.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  EndcInfo? endcInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return EndcInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  MountInfo? mountInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return MountInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  MultiApn? multiApnResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return MultiApn.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  ApnInfoProcess? apnInfoProcessResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return ApnInfoProcess.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }
}
