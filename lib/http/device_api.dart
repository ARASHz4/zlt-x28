import 'dart:convert';

import 'package:zlt_x28/models/dashboard_info.dart';
import 'package:zlt_x28/models/device_version_info.dart';
import 'package:zlt_x28/models/sys_info.dart';
import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';
import 'package:zlt_x28/parse_json/device_parse_json.dart';

class DeviceApi extends ApiBase {
  DeviceApi(super.client);

  final DeviceParseJson parse = DeviceParseJson();

  Future<HttpResponse<SysStatus?>> getSysStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sysStatus.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sysStatus.value,
      parse.sysStatusResponse,
    );
  }

  Future<HttpResponse<SysInfo?>> getSysInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sysInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sysInfo.value,
      parse.sysInfoResponse,
    );
  }

  Future<HttpResponse<DeviceInfo?>> getDeviceInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.deviceInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.deviceInfo.value,
      parse.deviceInfoResponse,
    );
  }

  Future<HttpResponse<DeviceVersionInfo?>> getDeviceVersionInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.deviceVersionInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.deviceVersionInfo.value,
      parse.deviceVersionInfoResponse,
    );
  }

  Future<HttpResponse<DashboardInfo?>> getDashboardInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.dashboardInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.dashboardInfo.value,
      parse.dashboardInfoResponse,
    );
  }
}
