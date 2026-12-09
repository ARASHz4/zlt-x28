import 'dart:convert';

import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';
import 'package:zlt_x28/http/session_guard.dart';

class SystemApi extends RouterApiBase {
  SystemApi(super.client);

  Future<HttpError?> rebootDevice({int rebootType = 1}) async {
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
    return commandFailure(response.statusCode, response.data, 6);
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setChangePasswd({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 102, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 102);
  }

  Future<HttpResponse<CommandResult?>> getChangeUsernameInfo() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setChangeUsername({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 98, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 98);
  }

  Future<HttpError?> setLanguage({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 97, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 97);
  }

  Future<HttpResponse<CommandResult?>> getDateTime() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setDateTime({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 11, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 11);
  }

  Future<HttpError?> syncClientTime({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 321, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 321);
  }

  Future<HttpResponse<CommandResult?>> getDstSettings() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setDstSettings({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 351, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 351);
  }

  Future<HttpResponse<CommandResult?>> getAdbSwitch() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setAdbSwitch({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 237, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 237);
  }

  Future<HttpResponse<CommandResult?>> getModemLogSwitch() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setModemLogSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 236, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 236);
  }

  Future<HttpResponse<CommandResult?>> getSysService() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setSysService({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 234, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 234);
  }

  Future<HttpResponse<CommandResult?>> getSshSettings() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setSshSettings({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 409, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 409);
  }

  Future<HttpResponse<CommandResult?>> getCommLogBackup() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setCommLogBackup({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 262, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 262);
  }

  Future<HttpResponse<CommandResult?>> getUnormalReboot() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setUnormalReboot({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 328, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 328);
  }

  Future<HttpResponse<CommandResult?>> getTr069LogSwitch() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setTr069LogSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 268, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 268);
  }

  Future<HttpError?> restoreFactory() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 112, method: 'POST')),
    );
    return commandFailure(response.statusCode, response.data, 112);
  }

  Future<HttpResponse<CommandResult?>> getSfpIpa() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setSfpIpa({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 255, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 255);
  }

  Future<HttpResponse<CommandResult?>> getLightsOut() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setLightsOut({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 378, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 378);
  }

  Future<HttpResponse<CommandResult?>> getWifiSchedule() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setWifiSchedule({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 503, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 503);
  }

  Future<HttpResponse<CommandResult?>> getRestartTimer() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setRestartTimer({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 263, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 263);
  }

  Future<HttpResponse<CommandResult?>> getLogInfo() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setLogInfo({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 322, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 322);
  }

  Future<HttpResponse<CommandResult?>> getRemoteCapture() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setRemoteCapture({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 245, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 245);
  }

  Future<HttpResponse<CommandResult?>> getSelfCheck() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> runSelfCheck() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getAutoUpgrade() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setAutoUpgrade({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 240, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 240);
  }

  Future<HttpResponse<CommandResult?>> getDetectionVersion() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getFota() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setFota({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 480, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 480);
  }

  Future<HttpResponse<CommandResult?>> getLteCalibration() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getNrCalibration() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getWcdmaCalibration() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getEndcInfo() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getMountInfo() async {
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getSysLog() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 17, method: 'GET')),
    );
    final decoded = decodeMap(response.data);
    if (decoded != null) {
      final failure = routerFailure(response.statusCode ?? 200, decoded, 17);
      if (failure != null) {
        return HttpFailure(failure);
      }
    }
    final text = response.data?.toString() ?? '';
    return HttpSuccess(
      CommandResult(
        raw: <String, dynamic>{'text': text},
        success: true,
        cmd: 17,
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
          cmd: 204,
          method: 'GET',
          extra: <String, dynamic>{'url': url, 'subcmd': subcmd},
        ),
      ),
    );
    final decoded = decodeMap(response.data);
    if (decoded != null) {
      final failure = routerFailure(response.statusCode ?? 200, decoded, 204);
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
        cmd: 204,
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
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getMultiApn() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 130, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 130);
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
        client.commandData(cmd: 130, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 130);
  }

  Future<HttpResponse<CommandResult?>> getApnInfoProcess() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 248, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 248);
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
        client.commandData(cmd: 437, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, 437);
  }
}
