import 'dart:convert';

import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/http/router_api_base.dart';
import 'package:zlt_x28/models/ddos.dart';
import 'package:zlt_x28/models/default_filter.dart';
import 'package:zlt_x28/models/dmz.dart';
import 'package:zlt_x28/models/firewall_mac_filter.dart';
import 'package:zlt_x28/models/firewall_switch.dart';
import 'package:zlt_x28/models/game_traffic.dart';
import 'package:zlt_x28/models/ip_port_filter.dart';
import 'package:zlt_x28/models/mac_default_filter.dart';
import 'package:zlt_x28/models/parent_control.dart';
import 'package:zlt_x28/models/port_filter.dart';
import 'package:zlt_x28/models/port_forward.dart';
import 'package:zlt_x28/models/remote_web_port.dart';
import 'package:zlt_x28/models/simple_access.dart';
import 'package:zlt_x28/models/speed_limit.dart';
import 'package:zlt_x28/models/system_port.dart';
import 'package:zlt_x28/models/upnp_status.dart';
import 'package:zlt_x28/models/url_default_filter.dart';
import 'package:zlt_x28/models/url_filter.dart';

class FirewallApi extends RouterApiBase {
  FirewallApi(super.client);

  Future<HttpResponse<FirewallSwitch>> getFirewallSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 367, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 367);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.firewallSwitchResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setFirewallSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 367, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 367);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<Dmz>> getDmz() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 172,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 172);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dmzResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setDmz({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 172,
          method: 'POST',
          extra: <String, dynamic>{...data, 'subcmd': 6, 'success': true},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 172);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<RemoteWebPort>> getRemoteWebPort() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 334, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 334);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.remoteWebPortResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setRemoteWebPort({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 334, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 334);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<UpnpStatus>> getUpnpStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 333, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 333);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.upnpStatusResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setUpnpStatus({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 333, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 333);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<Ddos>> getDdos() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 275, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 275);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ddosResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setDdos({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 275, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 275);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<SimpleAccess>> getSimpleAccess() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 345, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 345);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.simpleAccessResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setSimpleAccess({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 345, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 345);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<ParentControl>> getParentControl() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 391, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 391);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.parentControlResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setParentControl({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 391, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 391);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<PortForward>> getPortForward() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 27,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 27);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.portForwardResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setPortForward({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 27,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 27);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<SystemPort>> getSystemPort() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 400, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 400);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.systemPortResponse(json));
  }

  Future<HttpResponse<IpPortFilter>> getIpPortFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 32,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 32);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ipPortFilterResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setIpPortFilter({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 32,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 32);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<FirewallMacFilter>> getMacFilterRules() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 23,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 23);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.firewallMacFilterResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setMacFilterRules({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 23,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 23);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<PortFilter>> getPortFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 21,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 21);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.portFilterResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setPortFilter({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 21,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 21);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<UrlFilter>> getUrlFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 26,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 26);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.urlFilterResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setUrlFilter({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 26,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 26);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<DefaultFilter>> getDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 28, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 28);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.defaultFilterResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setDefaultFilter({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 28,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 28);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<MacDefaultFilter>> getMacDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 30, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 30);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.macDefaultFilterResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setMacDefaultFilter({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 30,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 30);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<UrlDefaultFilter>> getUrlDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 29, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 29);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.urlDefaultFilterResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setUrlDefaultFilter({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 29,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 29);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<SpeedLimit>> getSpeedLimit() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 25,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 25);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.speedLimitResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setSpeedLimit({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 25,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 25);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<GameTraffic>> getGameTraffic() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 506,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 506);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.gameTrafficResponse(json));
  }

  Future<HttpResponse<CommandResult?>> setGameTraffic({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 506,
          method: 'POST',
          extra: <String, dynamic>{'success': true, 'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 506);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> applyFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 20, method: 'POST')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 20);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }
}
