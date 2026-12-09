import 'dart:convert';

import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/device_version.dart';
import 'package:zlt_x28/models/sys_info.dart';
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class DeviceApi extends RouterApiBase {
  DeviceApi(super.client);

  Future<HttpResponse<SysStatus>> getSysStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 113, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 113);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sysStatusResponse(json));
  }

  Future<HttpResponse<SysInfo>> getSysInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 0, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 0);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sysInfoResponse(json));
  }

  Future<HttpResponse<DeviceInfo>> getDeviceInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 207, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 207);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.deviceInfoResponse(json));
  }

  Future<HttpResponse<DeviceVersion>> getDeviceVersionInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 43, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 43);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.deviceVersionResponse(json));
  }
}
