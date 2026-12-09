import 'dart:convert';

import 'package:zlt_x28/models/custom_command_response.dart';
import 'package:zlt_x28/models/change_passwd_response.dart';
import 'package:zlt_x28/models/change_username_response.dart';
import 'package:zlt_x28/models/language_change_response.dart';
import 'package:zlt_x28/models/date_time_settings_response.dart';
import 'package:zlt_x28/models/sync_client_time_response.dart';
import 'package:zlt_x28/models/dst_settings_response.dart';
import 'package:zlt_x28/models/adb_switch_response.dart';
import 'package:zlt_x28/models/modem_log_switch_response.dart';
import 'package:zlt_x28/models/sys_service_response.dart';
import 'package:zlt_x28/models/ssh_settings_response.dart';
import 'package:zlt_x28/models/comm_log_backup_response.dart';
import 'package:zlt_x28/models/unormal_reboot_response.dart';
import 'package:zlt_x28/models/tr069_log_switch_response.dart';
import 'package:zlt_x28/models/restore_factory_response.dart';
import 'package:zlt_x28/models/sfp_ipa_response.dart';
import 'package:zlt_x28/models/lights_out_response.dart';
import 'package:zlt_x28/models/wifi_schedule_response.dart';
import 'package:zlt_x28/models/restart_timer_response.dart';
import 'package:zlt_x28/models/sys_log_response.dart';
import 'package:zlt_x28/models/log_info_response.dart';
import 'package:zlt_x28/models/network_tools_response.dart';
import 'package:zlt_x28/models/file_data_response.dart';
import 'package:zlt_x28/models/remote_capture_response.dart';
import 'package:zlt_x28/models/self_check_response.dart';
import 'package:zlt_x28/models/auto_upgrade_response.dart';
import 'package:zlt_x28/models/detection_version_response.dart';
import 'package:zlt_x28/models/fota_response.dart';
import 'package:zlt_x28/models/lte_calibration_response.dart';
import 'package:zlt_x28/models/nr_calibration_response.dart';
import 'package:zlt_x28/models/wcdma_calibration_response.dart';
import 'package:zlt_x28/models/endc_info_response.dart';
import 'package:zlt_x28/models/mount_info_response.dart';
import 'package:zlt_x28/models/apn_info_process_response.dart';
import 'package:zlt_x28/models/main_apn_move_response.dart';
import 'package:zlt_x28/models/multi_apn_response.dart';
import 'package:zlt_x28/models/reboot_device_response.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';
import 'package:zlt_x28/http/session_guard.dart';

class SystemApi extends RouterApiBase {
  SystemApi(super.client);

  Future<HttpResponse<RebootDeviceResponse>> rebootDevice({
    int rebootType = 1,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 6,
          method: 'POST',
          extra: <String, dynamic>{'rebootType': rebootType},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 6);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.rebootDeviceResponse(json));
  }

  Future<HttpResponse<CustomCommandResponse>> sendCommand({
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
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, cmd);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.customCommandResponse(json));
  }

  Future<HttpResponse<ChangePasswdResponse>> getChangePasswdInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 102, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 102);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.changePasswdResponse(json));
  }

  Future<HttpResponse<ChangePasswdResponse>> setChangePasswd({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 102, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 102);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.changePasswdResponse(json));
  }

  Future<HttpResponse<ChangeUsernameResponse>> getChangeUsernameInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 98, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 98);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.changeUsernameResponse(json));
  }

  Future<HttpResponse<ChangeUsernameResponse>> setChangeUsername({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 98, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 98);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.changeUsernameResponse(json));
  }

  Future<HttpResponse<LanguageChangeResponse>> setLanguage({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 97, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 97);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.languageChangeResponse(json));
  }

  Future<HttpResponse<DateTimeSettingsResponse>> getDateTime() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 11, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 11);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dateTimeSettingsResponse(json));
  }

  Future<HttpResponse<DateTimeSettingsResponse>> setDateTime({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 11, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 11);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dateTimeSettingsResponse(json));
  }

  Future<HttpResponse<SyncClientTimeResponse>> syncClientTime({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 321, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 321);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.syncClientTimeResponse(json));
  }

  Future<HttpResponse<DstSettingsResponse>> getDstSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 351, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 351);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dstSettingsResponse(json));
  }

  Future<HttpResponse<DstSettingsResponse>> setDstSettings({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 351, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 351);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dstSettingsResponse(json));
  }

  Future<HttpResponse<AdbSwitchResponse>> getAdbSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 237, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 237);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.adbSwitchResponse(json));
  }

  Future<HttpResponse<AdbSwitchResponse>> setAdbSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 237, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 237);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.adbSwitchResponse(json));
  }

  Future<HttpResponse<ModemLogSwitchResponse>> getModemLogSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 236, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 236);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.modemLogSwitchResponse(json));
  }

  Future<HttpResponse<ModemLogSwitchResponse>> setModemLogSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 236, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 236);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.modemLogSwitchResponse(json));
  }

  Future<HttpResponse<SysServiceResponse>> getSysService() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 234, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 234);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sysServiceResponse(json));
  }

  Future<HttpResponse<SysServiceResponse>> setSysService({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 234, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 234);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sysServiceResponse(json));
  }

  Future<HttpResponse<SshSettingsResponse>> getSshSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 409, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 409);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sshSettingsResponse(json));
  }

  Future<HttpResponse<SshSettingsResponse>> setSshSettings({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 409, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 409);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sshSettingsResponse(json));
  }

  Future<HttpResponse<CommLogBackupResponse>> getCommLogBackup() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 262, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 262);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commLogBackupResponse(json));
  }

  Future<HttpResponse<CommLogBackupResponse>> setCommLogBackup({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 262, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 262);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commLogBackupResponse(json));
  }

  Future<HttpResponse<UnormalRebootResponse>> getUnormalReboot() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 328, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 328);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.unormalRebootResponse(json));
  }

  Future<HttpResponse<UnormalRebootResponse>> setUnormalReboot({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 328, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 328);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.unormalRebootResponse(json));
  }

  Future<HttpResponse<Tr069LogSwitchResponse>> getTr069LogSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 268, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 268);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.tr069LogSwitchResponse(json));
  }

  Future<HttpResponse<Tr069LogSwitchResponse>> setTr069LogSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 268, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 268);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.tr069LogSwitchResponse(json));
  }

  Future<HttpResponse<RestoreFactoryResponse>> restoreFactory() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 112, method: 'POST')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 112);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.restoreFactoryResponse(json));
  }

  Future<HttpResponse<SfpIpaResponse>> getSfpIpa() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 255, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 255);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sfpIpaResponse(json));
  }

  Future<HttpResponse<SfpIpaResponse>> setSfpIpa({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 255, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 255);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sfpIpaResponse(json));
  }

  Future<HttpResponse<LightsOutResponse>> getLightsOut() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 378, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 378);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.lightsOutResponse(json));
  }

  Future<HttpResponse<LightsOutResponse>> setLightsOut({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 378, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 378);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.lightsOutResponse(json));
  }

  Future<HttpResponse<WifiScheduleResponse>> getWifiSchedule() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 503, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 503);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wifiScheduleResponse(json));
  }

  Future<HttpResponse<WifiScheduleResponse>> setWifiSchedule({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 503, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 503);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wifiScheduleResponse(json));
  }

  Future<HttpResponse<RestartTimerResponse>> getRestartTimer() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 263, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 263);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.restartTimerResponse(json));
  }

  Future<HttpResponse<RestartTimerResponse>> setRestartTimer({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 263, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 263);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.restartTimerResponse(json));
  }

  Future<HttpResponse<LogInfoResponse>> getLogInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 322, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 322);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.logInfoResponse(json));
  }

  Future<HttpResponse<LogInfoResponse>> setLogInfo({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 322, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 322);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.logInfoResponse(json));
  }

  Future<HttpResponse<RemoteCaptureResponse>> getRemoteCapture() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 245, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 245);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.remoteCaptureResponse(json));
  }

  Future<HttpResponse<RemoteCaptureResponse>> setRemoteCapture({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 245, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 245);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.remoteCaptureResponse(json));
  }

  Future<HttpResponse<SelfCheckResponse>> getSelfCheck() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 484, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 484);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.selfCheckResponse(json));
  }

  Future<HttpResponse<SelfCheckResponse>> runSelfCheck() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 484, method: 'POST')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 484);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.selfCheckResponse(json));
  }

  Future<HttpResponse<AutoUpgradeResponse>> getAutoUpgrade() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 240, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 240);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.autoUpgradeResponse(json));
  }

  Future<HttpResponse<AutoUpgradeResponse>> setAutoUpgrade({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 240, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 240);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.autoUpgradeResponse(json));
  }

  Future<HttpResponse<DetectionVersionResponse>> getDetectionVersion() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 238, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 238);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.detectionVersionResponse(json));
  }

  Future<HttpResponse<FotaResponse>> getFota() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 480, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 480);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.fotaResponse(json));
  }

  Future<HttpResponse<FotaResponse>> setFota({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 480, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 480);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.fotaResponse(json));
  }

  Future<HttpResponse<LteCalibrationResponse>> getLteCalibration() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 266, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 266);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.lteCalibrationResponse(json));
  }

  Future<HttpResponse<NrCalibrationResponse>> getNrCalibration() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 267, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 267);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.nrCalibrationResponse(json));
  }

  Future<HttpResponse<WcdmaCalibrationResponse>> getWcdmaCalibration() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 421, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 421);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wcdmaCalibrationResponse(json));
  }

  Future<HttpResponse<EndcInfoResponse>> getEndcInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 273, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 273);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.endcInfoResponse(json));
  }

  Future<HttpResponse<MountInfoResponse>> getMountInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 274, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 274);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.mountInfoResponse(json));
  }

  Future<HttpResponse<SysLogResponse>> getSysLog() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 17, method: 'GET')),
    );
    final text = response.data?.toString() ?? '';
    return HttpSuccess(
      SysLogResponse(
        raw: <String, dynamic>{'text': text},
        success: true,
        cmd: 17,
      ),
    );
  }

  Future<HttpResponse<FileDataResponse>> getFileData({
    required String url,
    int subcmd = 0,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 204,
          method: 'GET',
          extra: <String, dynamic>{'url': url, 'subcmd': subcmd},
        ),
      ),
    );
    final text = response.data?.toString() ?? '';
    if (text.contains('"message":"NO_AUTH"')) {
      SessionGuard.notifyExpired();
      return HttpFailure(httpErrorFromResponse(401, text));
    }
    return HttpSuccess(
      FileDataResponse(
        raw: <String, dynamic>{'text': text},
        success: true,
        cmd: 204,
      ),
    );
  }

  Future<HttpResponse<NetworkToolsResponse>> sendNetworkTool({
    required int subcmd,
    Map<String, dynamic> extra = const <String, dynamic>{},
    bool isPost = true,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 168,
          method: isPost ? 'POST' : 'GET',
          extra: <String, dynamic>{'subcmd': subcmd, ...extra},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 168);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkToolsResponse(json));
  }

  Future<HttpResponse<MultiApnResponse>> getMultiApn() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 130, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 130);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.multiApnResponse(json));
  }

  Future<HttpResponse<MultiApnResponse>> setMultiApn({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 130, method: 'POST', extra: data)),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 130);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.multiApnResponse(json));
  }

  Future<HttpResponse<ApnInfoProcessResponse>> getApnInfoProcess() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 248, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 248);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.apnInfoProcessResponse(json));
  }

  Future<HttpResponse<MainApnMoveResponse>> moveMainApn({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 437, method: 'POST', extra: data)),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 437);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.mainApnMoveResponse(json));
  }
}
