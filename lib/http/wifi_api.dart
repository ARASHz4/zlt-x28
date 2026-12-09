import 'dart:convert';

import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';
import 'package:zlt_x28/http/router_cmd.dart';

class WifiApi extends RouterApiBase {
  WifiApi(super.client);

  Future<HttpResponse<CommandResult?>> getWifiInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.wifiInfo.value, method: 'GET'),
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
      RouterCmd.wifiInfo.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getWifi5gInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.wifi5gInfo.value, method: 'GET'),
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
      RouterCmd.wifi5gInfo.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getWirelessConfig({int? subcmd}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wirelessConfig.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': ?subcmd},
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
      RouterCmd.wirelessConfig.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setWirelessConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wirelessConfig.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.wirelessConfig.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getWireless5gConfig({
    int subcmd = 0,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wireless5gConfig.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': subcmd},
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
      RouterCmd.wireless5gConfig.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setWireless5gConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wireless5gConfig.value,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.wireless5gConfig.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getWirelessAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.wirelessAdvance.value, method: 'GET'),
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
      RouterCmd.wirelessAdvance.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setWirelessAdvance({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wirelessAdvance.value,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.wirelessAdvance.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getWireless5gAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wireless5gAdvance.value,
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
      RouterCmd.wireless5gAdvance.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setWireless5gAdvance({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wireless5gAdvance.value,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.wireless5gAdvance.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getWlan5gTpc() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.wlan5gTpc.value, method: 'GET'),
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
      RouterCmd.wlan5gTpc.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setWlan5gTpc({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wlan5gTpc.value,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.wlan5gTpc.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getWpsConfig({int subcmd = 0}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wpsConfig.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': subcmd},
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
      RouterCmd.wpsConfig.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setWpsConfig({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wpsConfig.value,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.wpsConfig.value,
    );
  }

  Future<HttpError?> setWpsPin({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.wpsPin.value,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.wpsPin.value,
    );
  }

  Future<HttpResponse<CommandResult?>> openRandomPin() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.openRandomPin.value, method: 'POST'),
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
      RouterCmd.openRandomPin.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getMacFilter({
    String subcmd = '1',
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.macFilter.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': subcmd},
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
      RouterCmd.macFilter.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setMacFilter({
    required String subcmd,
    required Map<String, dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.macFilter.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'subcmd': subcmd,
            'datas': datas,
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.macFilter.value,
    );
  }
}
