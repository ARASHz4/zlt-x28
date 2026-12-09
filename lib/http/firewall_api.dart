import 'dart:convert';

import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/http/router_api_base.dart';
import 'package:zlt_x28/http/router_cmd.dart';

class FirewallApi extends RouterApiBase {
  FirewallApi(super.client);

  Future<HttpResponse<CommandResult?>> getFirewallSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.firewallSwitch.value, method: 'GET'),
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
      RouterCmd.firewallSwitch.value,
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
          cmd: RouterCmd.firewallSwitch.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.firewallSwitch.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getDmz() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.dmz.value,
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
      RouterCmd.dmz.value,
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
          cmd: RouterCmd.dmz.value,
          method: 'POST',
          extra: <String, dynamic>{...data, 'subcmd': 6, 'success': true},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.dmz.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getRemoteWebPort() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.remoteWebPort.value, method: 'GET'),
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
      RouterCmd.remoteWebPort.value,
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
          cmd: RouterCmd.remoteWebPort.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.remoteWebPort.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getUpnpStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.upnpStatus.value, method: 'GET'),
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
      RouterCmd.upnpStatus.value,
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
          cmd: RouterCmd.upnpStatus.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.upnpStatus.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getDdos() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.ddos.value, method: 'GET'),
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
      RouterCmd.ddos.value,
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
        client.commandData(
          cmd: RouterCmd.ddos.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.ddos.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSimpleAccess() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.simpleAccess.value, method: 'GET'),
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
      RouterCmd.simpleAccess.value,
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
          cmd: RouterCmd.simpleAccess.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.simpleAccess.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getParentControl() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.parentControl.value, method: 'GET'),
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
      RouterCmd.parentControl.value,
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
          cmd: RouterCmd.parentControl.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.parentControl.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getPortForward() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.portForward.value,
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
      RouterCmd.portForward.value,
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
          cmd: RouterCmd.portForward.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.portForward.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSystemPort() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.systemPort.value, method: 'GET'),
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
      RouterCmd.systemPort.value,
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
          cmd: RouterCmd.ipPortFilter.value,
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
      RouterCmd.ipPortFilter.value,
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
          cmd: RouterCmd.ipPortFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.ipPortFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getMacFilterRules() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.macFilterRules.value,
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
      RouterCmd.macFilterRules.value,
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
          cmd: RouterCmd.macFilterRules.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.macFilterRules.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getPortFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.portFilter.value,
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
      RouterCmd.portFilter.value,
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
          cmd: RouterCmd.portFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.portFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getUrlFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.urlFilter.value,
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
      RouterCmd.urlFilter.value,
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
          cmd: RouterCmd.urlFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.urlFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.defaultFilter.value, method: 'GET'),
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
      RouterCmd.defaultFilter.value,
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
          cmd: RouterCmd.defaultFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.defaultFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getMacDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.macDefaultFilter.value,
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
      RouterCmd.macDefaultFilter.value,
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
          cmd: RouterCmd.macDefaultFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.macDefaultFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getUrlDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.urlDefaultFilter.value,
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
      RouterCmd.urlDefaultFilter.value,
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
          cmd: RouterCmd.urlDefaultFilter.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.urlDefaultFilter.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getSpeedLimit() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.speedLimit.value,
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
      RouterCmd.speedLimit.value,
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
          cmd: RouterCmd.speedLimit.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.speedLimit.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getGameTraffic() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.gameTraffic.value,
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
      RouterCmd.gameTraffic.value,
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
          cmd: RouterCmd.gameTraffic.value,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.gameTraffic.value,
    );
  }

  Future<HttpError?> applyFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.applyFilter.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.applyFilter.value,
    );
  }
}
