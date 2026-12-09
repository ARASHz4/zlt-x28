import 'dart:convert';

import 'package:zlt_x28/models/apn_config_response.dart';
import 'package:zlt_x28/models/apply_filter_response.dart';
import 'package:zlt_x28/models/dhcp_config_response.dart';
import 'package:zlt_x28/models/ip_mac_binding_response.dart';
import 'package:zlt_x28/models/multi_dhcp_response.dart';
import 'package:zlt_x28/models/route_table_response.dart';
import 'package:zlt_x28/models/static_lease_response.dart';
import 'package:zlt_x28/models/vlan_config_response.dart';
import 'package:zlt_x28/models/connect_network_response.dart';
import 'package:zlt_x28/models/data_roaming_response.dart';
import 'package:zlt_x28/models/data_switch_response.dart';
import 'package:zlt_x28/models/disconnect_network_response.dart';
import 'package:zlt_x28/models/lan_info_response.dart';
import 'package:zlt_x28/models/lte_status_response.dart';
import 'package:zlt_x28/models/wan_info_response.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class NetworkApi extends RouterApiBase {
  NetworkApi(super.client);

  Future<HttpResponse<WanInfoResponse>> getWanInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 206, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 206);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wanInfoResponse(json));
  }

  Future<HttpResponse<LanInfoResponse>> getLanInfo() async {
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

  Future<HttpResponse<LteStatusResponse>> getLteStatus() async {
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

  Future<HttpResponse<ApnConfigResponse>> getApnConfig() async {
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

  Future<HttpResponse<ApnConfigResponse>> setApnConfig({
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

  Future<HttpResponse<DataSwitchResponse>> getDataSwitch() async {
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

  Future<HttpResponse<DataSwitchResponse>> setDataSwitch({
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

  Future<HttpResponse<DataRoamingResponse>> getDataRoaming() async {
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

  Future<HttpResponse<DataRoamingResponse>> setDataRoaming({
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

  Future<HttpResponse<ConnectNetworkResponse>> connectNetwork() async {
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

  Future<HttpResponse<DisconnectNetworkResponse>> disconnectNetwork() async {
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

  Future<HttpResponse<DhcpConfigResponse>> getDhcpConfig() async {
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

  Future<HttpResponse<DhcpConfigResponse>> setDhcpConfig({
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

  Future<HttpResponse<StaticLeaseResponse>> getStaticLease() async {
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

  Future<HttpResponse<StaticLeaseResponse>> setStaticLease({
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

  Future<HttpResponse<IpMacBindingResponse>> getIpMacBinding() async {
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

  Future<HttpResponse<IpMacBindingResponse>> setIpMacBinding({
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

  Future<HttpResponse<ApplyFilterResponse>> applyFilter() async {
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

  Future<HttpResponse<MultiDhcpResponse>> getMultiDhcpConfig() async {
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

  Future<HttpResponse<MultiDhcpResponse>> setMultiDhcpConfig({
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

  Future<HttpResponse<VlanConfigResponse>> getVlanConfig() async {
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

  Future<HttpResponse<VlanConfigResponse>> setVlanConfig({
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

  Future<HttpResponse<RouteTableResponse>> getRouteTable() async {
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

  Future<HttpResponse<RouteTableResponse>> setRouteTable({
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
}
