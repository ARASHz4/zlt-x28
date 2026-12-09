import 'dart:convert';

import 'package:zlt_x28/models/apn_config.dart';
import 'package:zlt_x28/models/apply_filter.dart';
import 'package:zlt_x28/models/dhcp_config.dart';
import 'package:zlt_x28/models/ip_mac_binding.dart';
import 'package:zlt_x28/models/multi_dhcp.dart';
import 'package:zlt_x28/models/route_table.dart';
import 'package:zlt_x28/models/static_lease.dart';
import 'package:zlt_x28/models/vlan_config.dart';
import 'package:zlt_x28/models/auto_dial.dart';
import 'package:zlt_x28/models/broadband_config.dart';
import 'package:zlt_x28/models/flight_mode.dart';
import 'package:zlt_x28/models/multi_wan_config.dart';
import 'package:zlt_x28/models/network_mode_switch.dart';
import 'package:zlt_x28/models/network_set_mode.dart';
import 'package:zlt_x28/models/traffic_limit.dart';
import 'package:zlt_x28/models/wan_link_detect.dart';
import 'package:zlt_x28/models/connect_network.dart';
import 'package:zlt_x28/models/data_roaming.dart';
import 'package:zlt_x28/models/data_switch.dart';
import 'package:zlt_x28/models/disconnect_network.dart';
import 'package:zlt_x28/models/lan_info.dart';
import 'package:zlt_x28/models/lte_status.dart';
import 'package:zlt_x28/models/wan_info.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class NetworkApi extends RouterApiBase {
  NetworkApi(super.client);

  Future<HttpResponse<WanInfo>> getWanInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      // Panel uses ROUTER_INFO (133) for WAN data; cmd 206 (WAN_INFO)
      // returns "Parameters of the CMD can't identify" on this firmware.
      data: jsonEncode(client.commandData(cmd: 133, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 133);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wanInfoResponse(json));
  }

  Future<HttpResponse<LanInfo>> getLanInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 208, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 208);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.lanInfoResponse(json));
  }

  Future<HttpResponse<LteStatus>> getLteStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 82, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 82);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.lteStatusResponse(json));
  }

  Future<HttpResponse<ApnConfig>> getApnConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 213, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 213);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.apnConfigResponse(json));
  }

  Future<HttpResponse<ApnConfig>> setApnConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 213, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 213);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.apnConfigResponse(json));
  }

  Future<HttpResponse<DataSwitch>> getDataSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 227, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 227);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dataSwitchResponse(json));
  }

  Future<HttpResponse<DataSwitch>> setDataSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 227, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 227);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dataSwitchResponse(json));
  }

  Future<HttpResponse<DataRoaming>> getDataRoaming() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 220, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 220);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dataRoamingResponse(json));
  }

  Future<HttpResponse<DataRoaming>> setDataRoaming({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 220, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 220);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dataRoamingResponse(json));
  }

  Future<HttpResponse<ConnectNetwork>> connectNetwork() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 48, method: 'POST')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 48);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.connectNetworkResponse(json));
  }

  Future<HttpResponse<DisconnectNetwork>> disconnectNetwork() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 49, method: 'POST')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 49);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.disconnectNetworkResponse(json));
  }

  Future<HttpResponse<DhcpConfig>> getDhcpConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 3, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 3);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dhcpConfigResponse(json));
  }

  Future<HttpResponse<DhcpConfig>> setDhcpConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 3, method: 'POST', extra: data)),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 3);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dhcpConfigResponse(json));
  }

  Future<HttpResponse<StaticLease>> getStaticLease() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 115, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 115);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.staticLeaseResponse(json));
  }

  Future<HttpResponse<StaticLease>> setStaticLease({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 115,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 115);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.staticLeaseResponse(json));
  }

  Future<HttpResponse<IpMacBinding>> getIpMacBinding() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 24,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 24);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ipMacBindingResponse(json));
  }

  Future<HttpResponse<IpMacBinding>> setIpMacBinding({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 24,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 24);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ipMacBindingResponse(json));
  }

  Future<HttpResponse<ApplyFilter>> applyFilter() async {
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
    return HttpSuccess(parse.applyFilterResponse(json));
  }

  Future<HttpResponse<MultiDhcp>> getMultiDhcpConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 289, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 289);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.multiDhcpResponse(json));
  }

  Future<HttpResponse<MultiDhcp>> setMultiDhcpConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 289, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 289);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.multiDhcpResponse(json));
  }

  Future<HttpResponse<VlanConfig>> getVlanConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 290, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 290);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.vlanConfigResponse(json));
  }

  Future<HttpResponse<VlanConfig>> setVlanConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 290, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 290);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.vlanConfigResponse(json));
  }

  Future<HttpResponse<RouteTable>> getRouteTable() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 164, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 164);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.routeTableResponse(json));
  }

  Future<HttpResponse<RouteTable>> setRouteTable({
    required List<dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 164,
          method: 'POST',
          extra: <String, dynamic>{'datas': datas},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 164);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.routeTableResponse(json));
  }

  Future<HttpResponse<NetworkSetMode>> getNetworkSetMode() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 218, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 218);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkSetModeResponse(json));
  }

  Future<HttpResponse<AutoDial>> setAutoDial({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 222, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 222);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.autoDialResponse(json));
  }

  Future<HttpResponse<FlightMode>> setFlightMode({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 226, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 226);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.flightModeResponse(json));
  }

  Future<HttpResponse<TrafficLimit>> getTrafficLimit() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 337, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 337);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.trafficLimitResponse(json));
  }

  Future<HttpResponse<TrafficLimit>> setTrafficLimit({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 337, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 337);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.trafficLimitResponse(json));
  }

  Future<HttpResponse<BroadbandConfig>> getBroadbandConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 302, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 302);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.broadbandConfigResponse(json));
  }

  Future<HttpResponse<BroadbandConfig>> setBroadbandConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 302, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 302);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.broadbandConfigResponse(json));
  }

  Future<HttpResponse<MultiWanConfig>> getMultiWanConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 496, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 496);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.multiWanConfigResponse(json));
  }

  Future<HttpResponse<MultiWanConfig>> setMultiWanConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 496, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 496);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.multiWanConfigResponse(json));
  }

  Future<HttpResponse<NetworkModeSwitch>> getNetworkModeSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 277, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 277);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkModeSwitchResponse(json));
  }

  Future<HttpResponse<NetworkModeSwitch>> setNetworkModeSwitch({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 277, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 277);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.networkModeSwitchResponse(json));
  }

  Future<HttpResponse<WanLinkDetect>> getWanLinkDetect() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 336, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 336);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wanLinkDetectResponse(json));
  }

  Future<HttpResponse<WanLinkDetect>> setWanLinkDetect({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 336, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 336);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wanLinkDetectResponse(json));
  }
}
