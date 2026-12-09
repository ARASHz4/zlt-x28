import 'dart:convert';

import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';
import 'package:zlt_x28/http/session_guard.dart';
import 'package:zlt_x28/http/router_cmd.dart';

class SystemApi extends RouterApiBase {
  SystemApi(super.client);

  Future<HttpError?> rebootDevice({int rebootType = 1}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.rebootDevice.value,
          method: 'POST',
          extra: <String, dynamic>{'rebootType': rebootType},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.rebootDevice.value,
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
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, cmd);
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
        client.commandData(cmd: RouterCmd.changePasswd.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.changePasswd.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setChangePasswd({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.changePasswd.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.changePasswd.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getChangeUsernameInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.changeUsername.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.changeUsername.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setChangeUsername({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.changeUsername.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.changeUsername.value,
    );
  }

  Future<HttpError?> setLanguage({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.language.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.language.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getDateTime() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.dateTime.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.dateTime.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setDateTime({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.dateTime.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.dateTime.value,
    );
  }

  Future<HttpError?> syncClientTime({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.syncClientTime.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.syncClientTime.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getDstSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.dstSettings.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.dstSettings.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setDstSettings({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.dstSettings.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.dstSettings.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getAdbSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.adbSwitch.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.adbSwitch.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setAdbSwitch({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.adbSwitch.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.adbSwitch.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getModemLogSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.modemLogSwitch.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.modemLogSwitch.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setModemLogSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.modemLogSwitch.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.modemLogSwitch.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSysService() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.sysService.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.sysService.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setSysService({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.sysService.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.sysService.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSshSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.sshSettings.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.sshSettings.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setSshSettings({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.sshSettings.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.sshSettings.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getCommLogBackup() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.commLogBackup.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.commLogBackup.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setCommLogBackup({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.commLogBackup.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.commLogBackup.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getUnormalReboot() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.unormalReboot.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.unormalReboot.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setUnormalReboot({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.unormalReboot.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.unormalReboot.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getTr069LogSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.tr069LogSwitch.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.tr069LogSwitch.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setTr069LogSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.tr069LogSwitch.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.tr069LogSwitch.value,
    );
  }

  Future<HttpError?> restoreFactory() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.restoreFactory.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.restoreFactory.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSfpIpa() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.sfpIpa.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.sfpIpa.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setSfpIpa({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.sfpIpa.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.sfpIpa.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getLightsOut() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.lightsOut.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.lightsOut.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setLightsOut({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.lightsOut.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.lightsOut.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getWifiSchedule() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.wifiSchedule.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.wifiSchedule.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setWifiSchedule({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wifiSchedule.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.wifiSchedule.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getRestartTimer() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.restartTimer.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.restartTimer.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setRestartTimer({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.restartTimer.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.restartTimer.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getLogInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.logInfo.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.logInfo.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setLogInfo({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.logInfo.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.logInfo.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getRemoteCapture() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.remoteCapture.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.remoteCapture.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setRemoteCapture({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.remoteCapture.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.remoteCapture.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSelfCheck() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.selfCheck.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.selfCheck.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> runSelfCheck() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.selfCheck.value, method: 'POST'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.selfCheck.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getAutoUpgrade() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.autoUpgrade.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.autoUpgrade.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setAutoUpgrade({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.autoUpgrade.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.autoUpgrade.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getDetectionVersion() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.detectionVersion.value,
          method: 'GET',
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.detectionVersion.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getFota() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.fota.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.fota.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setFota({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.fota.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.fota.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getLteCalibration() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.lteCalibration.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.lteCalibration.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getNrCalibration() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.nrCalibration.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.nrCalibration.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getWcdmaCalibration() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wcdmaCalibration.value,
          method: 'GET',
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.wcdmaCalibration.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getEndcInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.endcInfo.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.endcInfo.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getMountInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.mountInfo.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.mountInfo.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getSysLog() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.sysLog.value, method: 'GET'),
      ),
    );
    final decoded = decodeMap(response.data);
    if (decoded != null) {
      final failure = routerFailure(
        response.statusCode ?? 200,
        decoded,
        RouterCmd.sysLog.value,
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
        cmd: RouterCmd.sysLog.value,
      ),
    );
  }

  Future<HttpResponse<CommandResult?>> getFileData({
    required String url,
    int subcmd = 0,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.fileData.value,
          method: 'GET',
          extra: <String, dynamic>{'url': url, 'subcmd': subcmd},
        ),
      ),
    );
    final decoded = decodeMap(response.data);
    if (decoded != null) {
      final failure = routerFailure(
        response.statusCode ?? 200,
        decoded,
        RouterCmd.fileData.value,
      );
      if (failure != null) {
        return HttpFailure(failure);
      }
    }
    final text = response.data?.toString() ?? '';
    if (text.contains('"message":"NO_AUTH"')) {
      SessionGuard.notifyExpired();
      return HttpFailure(httpErrorFromResponse(401, text));
    }
    return HttpSuccess(
      CommandResult(
        raw: <String, dynamic>{'text': text},
        success: true,
        cmd: RouterCmd.fileData.value,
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
          cmd: RouterCmd.networkTools.value,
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
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.networkTools.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getMultiApn() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.multiApn.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.multiApn.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setMultiApn({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.multiApn.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.multiApn.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getApnInfoProcess() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.apnInfoProcess.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.apnInfoProcess.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> moveMainApn({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.moveMainApn.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.moveMainApn.value,
    );
  }
}
