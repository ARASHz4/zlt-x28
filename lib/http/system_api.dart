import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/session_guard.dart';
import 'package:zlt_x28/http/cmd.dart';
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
import 'package:zlt_x28/models/detection_version.dart';
import 'package:zlt_x28/models/fota.dart';
import 'package:zlt_x28/models/lte_calibration.dart';
import 'package:zlt_x28/models/nr_calibration.dart';
import 'package:zlt_x28/models/wcdma_calibration.dart';
import 'package:zlt_x28/models/endc_info.dart';
import 'package:zlt_x28/models/mount_info.dart';
import 'package:zlt_x28/models/multi_apn.dart';
import 'package:zlt_x28/models/apn_info_process.dart';
import 'package:zlt_x28/parse_json/system_parse_json.dart';

class SystemApi extends ApiBase {
  SystemApi(super.client);

  final SystemParseJson parse = SystemParseJson();

  Future<HttpError?> rebootDevice({int rebootType = 1}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.rebootDevice.value,
          method: 'POST',
          extra: <String, dynamic>{'rebootType': rebootType},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.rebootDevice.value,
    );
  }

  Future<HttpResponse<CommandResult?>> sendCommand({
    required int cmd,
    String method = 'GET',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: cmd, method: method, extra: extra),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 1000, json, cmd);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getChangePasswdInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.changePasswd.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.changePasswd.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setChangePasswd({
    required String oldPassword,
    required String newPassword,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.changePasswd.value,
          method: 'POST',
          extra: <String, dynamic>{
            'old_passwd': base64Encode(utf8.encode(oldPassword)),
            'newPasswd': base64Encode(utf8.encode(newPassword)),
            'subcmd': 0,
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.changePasswd.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getChangeUsernameInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.changeUsername.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.changeUsername.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setChangeUsername({
    required String oldUsername,
    required String newUsername,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.changeUsername.value,
          method: 'POST',
          extra: <String, dynamic>{
            'oldUsername': oldUsername,
            'newUsername': newUsername,
            'subcmd': 0,
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.changeUsername.value,
    );
  }

  Future<HttpError?> setLanguage({required String language}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.language.value,
          method: 'POST',
          extra: <String, dynamic>{'languageSelect': language},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.language.value,
    );
  }

  Future<HttpResponse<DateTimeSettings?>> getDateTime() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.dateTime.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.dateTime.value,
      parse.dateTimeSettingsResponse,
    );
  }

  Future<HttpError?> setDateTime({required DateTimeSettings data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.dateTime.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.dateTime.value,
    );
  }

  Future<HttpError?> syncClientTime({required DateTime time}) async {
    String two(int value) {
      return value.toString().padLeft(2, '0');
    }

    final formatted =
        '${time.year}-${two(time.month)}-${two(time.day)} '
        '${two(time.hour)}:${two(time.minute)}:${two(time.second)}';
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.syncClientTime.value,
          method: 'POST',
          extra: <String, dynamic>{'clientTime': formatted},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.syncClientTime.value,
    );
  }

  Future<HttpResponse<DstSettings?>> getDstSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.dstSettings.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.dstSettings.value,
      parse.dstSettingsResponse,
    );
  }

  Future<HttpError?> setDstSettings({required DstSettings data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.dstSettings.value,
          method: 'POST',
          // Mirrors the panel: only dst_switch when off, and the
          // read-only daylight_saving_time label is never posted.
          extra: data.dstSwitch == true
              ? (data.toJson()..remove('daylight_saving_time'))
              : <String, dynamic>{'dst_switch': '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.dstSettings.value,
    );
  }

  Future<HttpResponse<AdbSwitch?>> getAdbSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.adbSwitch.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.adbSwitch.value,
      parse.adbSwitchResponse,
    );
  }

  Future<HttpError?> setAdbSwitch({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.adbSwitch.value,
          method: 'POST',
          extra: <String, dynamic>{'adbSwitch': enabled ? '1' : '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.adbSwitch.value,
    );
  }

  Future<HttpResponse<ModemLogSwitch?>> getModemLogSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.modemLogSwitch.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.modemLogSwitch.value,
      parse.modemLogSwitchResponse,
    );
  }

  Future<HttpError?> setModemLogSwitch({required ModemLogSwitch data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.modemLogSwitch.value,
          method: 'POST',
          // Mirrors the panel: outputMode only when the switch is on.
          extra: data.modemLogSwitch == true
              ? data.toJson()
              : <String, dynamic>{'modemLogSwitch': '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.modemLogSwitch.value,
    );
  }

  Future<HttpResponse<SysService?>> getSysService() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sysService.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sysService.value,
      parse.sysServiceResponse,
    );
  }

  Future<HttpError?> setSysService({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sysService.value,
          method: 'POST',
          extra: <String, dynamic>{'telnet_orca': enabled ? '1' : '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.sysService.value,
    );
  }

  Future<HttpResponse<SshSettings?>> getSshSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sshSettings.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sshSettings.value,
      parse.sshSettingsResponse,
    );
  }

  Future<HttpError?> setSshSettings({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sshSettings.value,
          method: 'POST',
          extra: <String, dynamic>{'ssh': enabled ? '1' : '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.sshSettings.value,
    );
  }

  Future<HttpResponse<CommLogBackup?>> getCommLogBackup() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.commLogBackup.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.commLogBackup.value,
      parse.commLogBackupResponse,
    );
  }

  Future<HttpError?> setCommLogBackup({required CommLogBackup data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.commLogBackup.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.commLogBackup.value,
    );
  }

  Future<HttpResponse<UnormalReboot?>> getUnormalReboot() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.unormalReboot.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.unormalReboot.value,
      parse.unormalRebootResponse,
    );
  }

  Future<HttpError?> setUnormalReboot({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.unormalReboot.value,
          method: 'POST',
          extra: <String, dynamic>{
            'sysUnormalRebootSwitch': enabled ? '1' : '0',
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.unormalReboot.value,
    );
  }

  Future<HttpResponse<Tr069LogSwitch?>> getTr069LogSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.tr069LogSwitch.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.tr069LogSwitch.value,
      parse.tr069LogSwitchResponse,
    );
  }

  Future<HttpError?> setTr069LogSwitch({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.tr069LogSwitch.value,
          method: 'POST',
          extra: <String, dynamic>{'switch': enabled ? '1' : '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.tr069LogSwitch.value,
    );
  }

  Future<HttpError?> restoreFactory() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.restoreFactory.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.restoreFactory.value,
    );
  }

  Future<HttpResponse<SfpIpa?>> getSfpIpa() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sfpIpa.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sfpIpa.value,
      parse.sfpIpaResponse,
    );
  }

  Future<HttpError?> setSfpIpa({required String value}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sfpIpa.value,
          method: 'POST',
          extra: <String, dynamic>{'sfpIpaSwitch': value},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.sfpIpa.value);
  }

  Future<HttpResponse<LightsOut?>> getLightsOut() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.lightsOut.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.lightsOut.value,
      parse.lightsOutResponse,
    );
  }

  Future<HttpError?> setLightsOut({required LightsOut data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.lightsOut.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.lightsOut.value,
    );
  }

  Future<HttpResponse<WifiSchedule?>> getWifiSchedule() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wifiSchedule.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wifiSchedule.value,
      parse.wifiScheduleResponse,
    );
  }

  Future<HttpError?> setWifiSchedule({required WifiSchedule data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wifiSchedule.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wifiSchedule.value,
    );
  }

  Future<HttpResponse<RestartTimer?>> getRestartTimer() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.restartTimer.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.restartTimer.value,
      parse.restartTimerResponse,
    );
  }

  Future<HttpError?> setRestartTimer({required RestartTimer data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.restartTimer.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.restartTimer.value,
    );
  }

  Future<HttpResponse<LogInfo?>> getLogInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.logInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.logInfo.value,
      parse.logInfoResponse,
    );
  }

  Future<HttpError?> setLogInfo({required LogInfo data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.logInfo.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.logInfo.value,
    );
  }

  Future<HttpResponse<RemoteCapture?>> getRemoteCapture() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.remoteCapture.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.remoteCapture.value,
      parse.remoteCaptureResponse,
    );
  }

  Future<HttpError?> setRemoteCapture({required RemoteCapture data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.remoteCapture.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.remoteCapture.value,
    );
  }

  Future<HttpResponse<SelfCheck?>> getSelfCheck() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.selfCheck.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.selfCheck.value,
      parse.selfCheckResponse,
    );
  }

  Future<HttpResponse<CommandResult?>> runSelfCheck() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.selfCheck.value, method: 'POST'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.selfCheck.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<AutoUpgrade?>> getAutoUpgrade() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.autoUpgrade.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.autoUpgrade.value,
      parse.autoUpgradeResponse,
    );
  }

  Future<HttpError?> setAutoUpgrade({required AutoUpgrade data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.autoUpgrade.value,
          method: 'POST',
          // Panel posts only autoValue for the auto-upgrade switch.
          extra: <String, dynamic>{'autoValue': data.autoValue ?? '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.autoUpgrade.value,
    );
  }

  Future<HttpResponse<DetectionVersion?>> getDetectionVersion() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.detectionVersion.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.detectionVersion.value,
      parse.detectionVersionResponse,
    );
  }

  Future<HttpResponse<Fota?>> getFota() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.fota.value, method: 'GET')),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.fota.value,
      parse.fotaResponse,
    );
  }

  Future<HttpError?> setFota({required Fota data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.fota.value,
          method: 'POST',
          // Mirrors the panel: only fotaSwitch when off.
          extra: data.fotaSwitch == true
              ? data.toJson()
              : <String, dynamic>{'fotaSwitch': '0'},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.fota.value);
  }

  Future<HttpResponse<LteCalibration?>> getLteCalibration() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.lteCalibration.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.lteCalibration.value,
      parse.lteCalibrationResponse,
    );
  }

  Future<HttpResponse<NrCalibration?>> getNrCalibration() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.nrCalibration.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.nrCalibration.value,
      parse.nrCalibrationResponse,
    );
  }

  Future<HttpResponse<WcdmaCalibration?>> getWcdmaCalibration() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wcdmaCalibration.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wcdmaCalibration.value,
      parse.wcdmaCalibrationResponse,
    );
  }

  Future<HttpResponse<EndcInfo?>> getEndcInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.endcInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.endcInfo.value,
      parse.endcInfoResponse,
    );
  }

  Future<HttpResponse<MountInfo?>> getMountInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.mountInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.mountInfo.value,
      parse.mountInfoResponse,
    );
  }

  Future<HttpResponse<CommandResult?>> getSysLog() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sysLog.value, method: 'GET'),
      ),
    );
    final decoded = decodeMap(response.data);
    if (decoded != null) {
      final failure = routerFailure(
        response.statusCode ?? 1000,
        decoded,
        Cmd.sysLog.value,
      );
      if (failure != null) {
        return HttpFailure(failure);
      }
    }
    final text = response.data?.toString() ?? '';
    return HttpSuccess(
      CommandResult(
        raw: <String, dynamic>{'text': text},
        success: true,
        cmd: Cmd.sysLog.value,
      ),
    );
  }

  Future<HttpResponse<CommandResult?>> getFileData({
    required String url,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.fileData.value,
          method: 'GET',
          extra: <String, dynamic>{'url': url, 'subcmd': 168},
        ),
      ),
    );
    final decoded = decodeMap(response.data);
    if (decoded != null) {
      final failure = routerFailure(
        response.statusCode ?? 1000,
        decoded,
        Cmd.fileData.value,
      );
      if (failure != null) {
        return HttpFailure(failure);
      }
    }
    final text = response.data?.toString() ?? '';
    if (text.contains('"message":"NO_AUTH"')) {
      if (!SessionGuard.isSuppressed) {
        SessionGuard.notifyExpired();
      }
      return HttpFailure(HttpError.fromJson(401, decodeMap(text) ?? text));
    }
    return HttpSuccess(
      CommandResult(
        raw: <String, dynamic>{'text': text},
        success: true,
        cmd: Cmd.fileData.value,
      ),
    );
  }

  Future<HttpResponse<CommandResult?>> sendNetworkTool({
    required int subcmd,
    Map<String, dynamic> extra = const <String, dynamic>{},
    bool isPost = true,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.networkTools.value,
          method: isPost ? 'POST' : 'GET',
          extra: <String, dynamic>{'subcmd': subcmd, ...extra},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.networkTools.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<MultiApn?>> getMultiApn() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.multiApn.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.multiApn.value,
      parse.multiApnResponse,
    );
  }

  Future<HttpError?> setMultiApn({required MultiApn data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.multiApn.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.multiApn.value,
    );
  }

  Future<HttpResponse<ApnInfoProcess?>> getApnInfoProcess() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.apnInfoProcess.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.apnInfoProcess.value,
      parse.apnInfoProcessResponse,
    );
  }

  Future<HttpError?> moveMainApn({
    required String apnNo,
    required String oldApnName,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.moveMainApn.value,
          method: 'POST',
          extra: <String, dynamic>{'apnNo': apnNo, 'oldApnName': oldApnName},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.moveMainApn.value,
    );
  }

  Future<HttpError?> clearSysLog() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sysLog.value, method: 'POST'),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.sysLog.value);
  }

  Future<String> downloadRouterFile(String path) async {
    final dir = await getApplicationDocumentsDirectory();
    final exportDir = Directory('${dir.path}/zlt_exports');
    await exportDir.create(recursive: true);
    final fileName = path.split('/').last;
    final file = File('${exportDir.path}/$fileName');
    final httpClient = HttpClient();
    try {
      final uri = Uri(
        scheme: 'http',
        host: client.host,
        path: path,
        queryParameters: <String, String>{
          'sessionId': client.sessionId,
          'language': client.language,
          'token': client.token,
        },
      );
      final request = await httpClient.getUrl(uri);
      final response = await request.close();
      if (response.statusCode != 200) {
        throw HttpException('Download failed (${response.statusCode})');
      }
      final sink = file.openWrite();
      await response.pipe(sink);
      await sink.close();
      return file.path;
    } finally {
      httpClient.close(force: true);
    }
  }

  Future<HttpError?> exportSysLog() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.exportLog.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.exportLog.value,
    );
  }

  Future<HttpError?> exportHwSecurityLog() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.exportHwSecurityLog.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.exportHwSecurityLog.value,
    );
  }

  Future<HttpError?> exportConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.configExport.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.configExport.value,
    );
  }

  Future<HttpResponse<CommandResult?>> uploadRouterFile({
    required File file,
  }) async {
    final http = await client.dio();
    final query =
        'cmd=${Cmd.sysUpdate.value}&method=POST'
        '&sessionId=${Uri.encodeQueryComponent(client.sessionId)}'
        '&language=${Uri.encodeQueryComponent(client.language)}'
        '&token=${Uri.encodeQueryComponent(client.token)}';
    final formData = FormData.fromMap(<String, dynamic>{
      'fp': await MultipartFile.fromFile(
        file.path,
        filename: file.path.split('/').last,
      ),
    });
    final response = await http.post(
      '${BaseHttpClient.cgi}?$query',
      data: formData,
      options: Options(
        receiveTimeout: const Duration(minutes: 5),
        sendTimeout: const Duration(minutes: 5),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.sysUpdate.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> updatePartial({
    required String fileName,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.updatePartial.value,
          method: 'POST',
          extra: <String, dynamic>{'fileName': fileName},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.updatePartial.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> configUpdate({
    required String fileName,
    required bool isZip,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.configUpdate.value,
          method: 'POST',
          extra: <String, dynamic>{
            'fileName': fileName,
            'isZip': isZip ? '1' : '0',
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.configUpdate.value,
    );
  }

  Future<HttpError?> configLoader({required String configFile}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.configLoader.value,
          method: 'POST',
          extra: <String, dynamic>{'configFile': configFile},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.configLoader.value,
    );
  }

  Future<HttpResponse<CommandResult?>> upgradeImmediately() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.upgradeImmediately.value,
          method: 'POST',
          extra: <String, dynamic>{'subcmd': 1},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.upgradeImmediately.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> pollUpgradeStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.upgradeImmediately.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.upgradeImmediately.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }
}
