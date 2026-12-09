import 'dart:convert';

import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';

class FirewallApi extends ApiBase {
  FirewallApi(super.client);

  Future<HttpResponse<CommandResult?>> getFirewallSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.firewallSwitch.value, method: 'GET'),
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
      Cmd.firewallSwitch.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setFirewallSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.firewallSwitch.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.firewallSwitch.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getDmz() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.dmz.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': 6, 'success': true},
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
      Cmd.dmz.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setDmz({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.dmz.value,
          method: 'POST',
          extra: <String, dynamic>{...data, 'subcmd': 6, 'success': true},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.dmz.value);
  }

  Future<HttpResponse<CommandResult?>> getRemoteWebPort() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.remoteWebPort.value, method: 'GET'),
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
      Cmd.remoteWebPort.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setRemoteWebPort({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.remoteWebPort.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.remoteWebPort.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getUpnpStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.upnpStatus.value, method: 'GET'),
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
      Cmd.upnpStatus.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setUpnpStatus({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.upnpStatus.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.upnpStatus.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getDdos() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.ddos.value, method: 'GET')),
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
      Cmd.ddos.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setDdos({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.ddos.value, method: 'POST', extra: data),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.ddos.value);
  }

  Future<HttpResponse<CommandResult?>> getSimpleAccess() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.simpleAccess.value, method: 'GET'),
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
      Cmd.simpleAccess.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setSimpleAccess({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.simpleAccess.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.simpleAccess.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getParentControl() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.parentControl.value, method: 'GET'),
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
      Cmd.parentControl.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setParentControl({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.parentControl.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.parentControl.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getPortForward() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.portForward.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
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
      Cmd.portForward.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setPortForward({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.portForward.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.portForward.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSystemPort() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.systemPort.value, method: 'GET'),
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
      Cmd.systemPort.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getIpPortFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipPortFilter.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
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
      Cmd.ipPortFilter.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setIpPortFilter({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipPortFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.ipPortFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getMacFilterRules() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.macFilterRules.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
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
      Cmd.macFilterRules.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setMacFilterRules({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.macFilterRules.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.macFilterRules.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getPortFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.portFilter.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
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
      Cmd.portFilter.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setPortFilter({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.portFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.portFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getUrlFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.urlFilter.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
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
      Cmd.urlFilter.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setUrlFilter({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.urlFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.urlFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.defaultFilter.value, method: 'GET'),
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
      Cmd.defaultFilter.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setDefaultFilter({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.defaultFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.defaultFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getMacDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.macDefaultFilter.value, method: 'GET'),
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
      Cmd.macDefaultFilter.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setMacDefaultFilter({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.macDefaultFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.macDefaultFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getUrlDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.urlDefaultFilter.value, method: 'GET'),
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
      Cmd.urlDefaultFilter.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setUrlDefaultFilter({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.urlDefaultFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.urlDefaultFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSpeedLimit() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.speedLimit.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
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
      Cmd.speedLimit.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setSpeedLimit({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.speedLimit.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.speedLimit.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getGameTraffic() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.gameTraffic.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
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
      Cmd.gameTraffic.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setGameTraffic({required List<dynamic> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.gameTraffic.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.gameTraffic.value,
    );
  }

  Future<HttpError?> applyFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.applyFilter.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.applyFilter.value,
    );
  }
}
