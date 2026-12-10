import 'dart:convert';

import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';
import 'package:zlt_x28/models/firewall_switch.dart';
import 'package:zlt_x28/models/dmz.dart';
import 'package:zlt_x28/models/remote_web_port.dart';
import 'package:zlt_x28/models/upnp_status.dart';
import 'package:zlt_x28/models/ddos.dart';
import 'package:zlt_x28/models/parent_speed_entry.dart';
import 'package:zlt_x28/models/parent_time_entry.dart';
import 'package:zlt_x28/models/parent_url_entry.dart';
import 'package:zlt_x28/models/static_arp_entry.dart';
import 'package:zlt_x28/models/acl_entry.dart';
import 'package:zlt_x28/models/simple_access.dart';
import 'package:zlt_x28/models/parent_control.dart';
import 'package:zlt_x28/models/port_forward.dart';
import 'package:zlt_x28/models/system_port.dart';
import 'package:zlt_x28/models/ip_port_filter.dart';
import 'package:zlt_x28/models/firewall_mac_filter.dart';
import 'package:zlt_x28/models/url_filter.dart';
import 'package:zlt_x28/models/speed_limit.dart';
import 'package:zlt_x28/models/game_traffic.dart';
import 'package:zlt_x28/models/default_filter.dart';
import 'package:zlt_x28/models/mac_default_filter.dart';
import 'package:zlt_x28/models/url_default_filter.dart';
import 'package:zlt_x28/models/port_filter.dart';
import 'package:zlt_x28/parse_json/firewall_parse_json.dart';

class FirewallApi extends ApiBase {
  FirewallApi(super.client);

  final FirewallParseJson parse = FirewallParseJson();

  Future<HttpResponse<FirewallSwitch?>> getFirewallSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.firewallSwitch.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.firewallSwitch.value,
      parse.firewallSwitchResponse,
    );
  }

  Future<HttpError?> setFirewallSwitch({
    required bool enabled,
    required String level,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.firewallSwitch.value,
          method: 'POST',
          extra: <String, dynamic>{
            'fw_switch': enabled ? '1' : '0',
            'level': level,
            'success': true,
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.firewallSwitch.value,
    );
  }

  Future<HttpResponse<Dmz?>> getDmz() async {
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
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.dmz.value,
      parse.dmzResponse,
    );
  }

  Future<HttpError?> setDmz({required Dmz data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.dmz.value,
          method: 'POST',
          extra: <String, dynamic>{
            ...data.toJson(),
            'subcmd': 6,
            'success': true,
          },
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.dmz.value);
  }

  Future<HttpResponse<RemoteWebPort?>> getRemoteWebPort() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.remoteWebPort.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.remoteWebPort.value,
      parse.remoteWebPortResponse,
    );
  }

  Future<HttpError?> setRemoteWebPort({
    required bool isHttps,
    required String port,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.remoteWebPort.value,
          method: 'POST',
          // The panel edits one port at a time depending on http_type.
          extra: isHttps
              ? <String, dynamic>{'remoteHttpsPort': port, 'success': true}
              : <String, dynamic>{'remotePort': port, 'success': true},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.remoteWebPort.value,
    );
  }

  Future<HttpResponse<UpnpStatus?>> getUpnpStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.upnpStatus.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.upnpStatus.value,
      parse.upnpStatusResponse,
    );
  }

  Future<HttpError?> setUpnpStatus({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.upnpStatus.value,
          method: 'POST',
          extra: <String, dynamic>{'upnpSwitch': enabled ? '1' : '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.upnpStatus.value,
    );
  }

  Future<HttpResponse<Ddos?>> getDdos() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.ddos.value, method: 'GET')),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.ddos.value,
      parse.ddosResponse,
    );
  }

  Future<HttpError?> setDdos({required Ddos data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ddos.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.ddos.value);
  }

  Future<HttpResponse<SimpleAccess?>> getSimpleAccess() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.simpleAccess.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.simpleAccess.value,
      parse.simpleAccessResponse,
    );
  }

  Future<HttpError?> setSimpleAccess({required SimpleAccess data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.simpleAccess.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.simpleAccess.value,
    );
  }

  Future<HttpResponse<ParentControl?>> getParentControl() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.parentControl.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.parentControl.value,
      parse.parentControlResponse,
    );
  }

  Future<HttpError?> setParentControl({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.parentControl.value,
          method: 'POST',
          extra: <String, dynamic>{'enable': enabled ? '1' : '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.parentControl.value,
    );
  }

  Future<HttpResponse<PortForward?>> getPortForward() async {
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
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.portForward.value,
      parse.portForwardResponse,
    );
  }

  Future<HttpError?> setPortForward({
    required List<PortForwardEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.portForward.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.portForward.value,
    );
  }

  Future<HttpResponse<SystemPort?>> getSystemPort() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.systemPort.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.systemPort.value,
      parse.systemPortResponse,
    );
  }

  Future<HttpResponse<IpPortFilter?>> getIpPortFilter() async {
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
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.ipPortFilter.value,
      parse.ipPortFilterResponse,
    );
  }

  Future<HttpError?> setIpPortFilter({
    required List<IpPortFilterEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipPortFilter.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.ipPortFilter.value,
    );
  }

  Future<HttpResponse<FirewallMacFilter?>> getMacFilterRules() async {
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
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.macFilterRules.value,
      parse.firewallMacFilterResponse,
    );
  }

  Future<HttpError?> setMacFilterRules({
    required List<FirewallMacFilterEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.macFilterRules.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.macFilterRules.value,
    );
  }

  Future<HttpResponse<PortFilter?>> getPortFilter() async {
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
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.portFilter.value,
      parse.portFilterResponse,
    );
  }

  Future<HttpError?> setPortFilter({
    required List<PortFilterEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.portFilter.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.portFilter.value,
    );
  }

  Future<HttpResponse<UrlFilter?>> getUrlFilter() async {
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
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.urlFilter.value,
      parse.urlFilterResponse,
    );
  }

  Future<HttpError?> setUrlFilter({required List<UrlFilterEntry> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.urlFilter.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.urlFilter.value,
    );
  }

  Future<HttpResponse<DefaultFilter?>> getDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.defaultFilter.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.defaultFilter.value,
      parse.defaultFilterResponse,
    );
  }

  Future<HttpError?> setDefaultFilter({
    required List<DefaultFilterEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.defaultFilter.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.defaultFilter.value,
    );
  }

  Future<HttpResponse<MacDefaultFilter?>> getMacDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.macDefaultFilter.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.macDefaultFilter.value,
      parse.macDefaultFilterResponse,
    );
  }

  Future<HttpError?> setMacDefaultFilter({
    required List<MacDefaultFilterEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.macDefaultFilter.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.macDefaultFilter.value,
    );
  }

  Future<HttpResponse<UrlDefaultFilter?>> getUrlDefaultFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.urlDefaultFilter.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.urlDefaultFilter.value,
      parse.urlDefaultFilterResponse,
    );
  }

  Future<HttpError?> setUrlDefaultFilter({
    required List<UrlDefaultFilterEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.urlDefaultFilter.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.urlDefaultFilter.value,
    );
  }

  Future<HttpResponse<SpeedLimit?>> getSpeedLimit() async {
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
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.speedLimit.value,
      parse.speedLimitResponse,
    );
  }

  Future<HttpError?> setSpeedLimit({
    required List<SpeedLimitEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.speedLimit.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.speedLimit.value,
    );
  }

  Future<HttpResponse<GameTraffic?>> getGameTraffic() async {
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
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.gameTraffic.value,
      parse.gameTrafficResponse,
    );
  }

  Future<HttpError?> setGameTraffic({
    required List<GameTrafficEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.gameTraffic.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.gameTraffic.value,
    );
  }

  Future<HttpResponse<AclFilter?>> getAclFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.aclFilter.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.aclFilter.value,
      parse.aclFilterResponse,
    );
  }

  Future<HttpError?> setAclFilter({required List<AclEntry> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.aclFilter.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.aclFilter.value,
    );
  }

  Future<HttpResponse<StaticArpBinding?>> getStaticArpBinding() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.staticArpBinding.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.staticArpBinding.value,
      parse.staticArpBindingResponse,
    );
  }

  Future<HttpError?> setStaticArpBinding({
    required List<StaticArpEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.staticArpBinding.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.staticArpBinding.value,
    );
  }

  Future<HttpResponse<ParentalUrl?>> getParentalUrl() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.parentalControlUrl.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.parentalControlUrl.value,
      parse.parentalUrlResponse,
    );
  }

  Future<HttpError?> setParentalUrl({
    required List<ParentUrlEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.parentalControlUrl.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.parentalControlUrl.value,
    );
  }

  Future<HttpResponse<ParentalTime?>> getParentalTime() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.parentalControlTime.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.parentalControlTime.value,
      parse.parentalTimeResponse,
    );
  }

  Future<HttpError?> setParentalTime({
    required List<ParentTimeEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.parentalControlTime.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.parentalControlTime.value,
    );
  }

  Future<HttpResponse<ParentalSpeed?>> getParentalSpeed() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.parentalControlSpeed.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.parentalControlSpeed.value,
      parse.parentalSpeedResponse,
    );
  }

  Future<HttpError?> setParentalSpeed({
    required List<ParentSpeedEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.parentalControlSpeed.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.parentalControlSpeed.value,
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
