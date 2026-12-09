import 'dart:convert';

import 'package:zlt_x28/models/wifi_info_response.dart';
import 'package:zlt_x28/models/wireless_config_response.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class WifiApi extends RouterApiBase {
  WifiApi(super.client);

  Future<HttpResponse<WifiInfoResponse>> getWifiInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 209, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 209);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wifiInfoResponse(json));
  }

  Future<HttpResponse<WifiInfoResponse>> getWifi5gInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 210, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 210);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wifiInfoResponse(json));
  }

  Future<HttpResponse<WirelessConfigResponse>> getWirelessConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 2, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 2);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wirelessConfigResponse(json));
  }

  Future<HttpResponse<WirelessConfigResponse>> setWirelessConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 2, method: 'POST', extra: data)),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 2);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wirelessConfigResponse(json));
  }
}
