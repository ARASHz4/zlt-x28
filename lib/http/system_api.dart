import 'dart:convert';

import 'package:zlt_x28/models/custom_command_response.dart';
import 'package:zlt_x28/models/reboot_device_response.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class SystemApi extends RouterApiBase {
  SystemApi(super.client);

  Future<HttpResponse<RebootDeviceResponse>> rebootDevice({int rebootType = 1}) async {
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
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 6);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.rebootDeviceResponse(json));
  }

  Future<HttpResponse<CustomCommandResponse>> sendCommand({
    required int cmd,
    String method = 'GET',
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: cmd, method: method, extra: extra)),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(response.statusCode, response.data));
    }
    final failure = routerFailure(response.statusCode ?? 200, json, cmd);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.customCommandResponse(json));
  }
}
