import 'dart:convert';

import 'package:zlt_x28/models/wifi_info_response.dart';
import 'package:zlt_x28/models/mac_filter_response.dart';
import 'package:zlt_x28/models/open_random_pin_response.dart';
import 'package:zlt_x28/models/wireless_5g_advance_response.dart';
import 'package:zlt_x28/models/wireless_5g_config_response.dart';
import 'package:zlt_x28/models/wireless_advance_response.dart';
import 'package:zlt_x28/models/wireless_config_response.dart';
import 'package:zlt_x28/models/wlan_5g_tpc_response.dart';
import 'package:zlt_x28/models/wps_config_response.dart';
import 'package:zlt_x28/models/wps_pin_response.dart';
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
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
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
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 210);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wifiInfoResponse(json));
  }

  Future<HttpResponse<WirelessConfigResponse>> getWirelessConfig({
    int? subcmd,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 2,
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
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 2);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wirelessConfigResponse(json));
  }

  Future<HttpResponse<Wireless5gConfigResponse>> getWireless5gConfig({
    int subcmd = 0,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 211,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 211);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wireless5gConfigResponse(json));
  }

  Future<HttpResponse<Wireless5gConfigResponse>> setWireless5gConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 211,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 211);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wireless5gConfigResponse(json));
  }

  Future<HttpResponse<WirelessAdvanceResponse>> getWirelessAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 230, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 230);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wirelessAdvanceResponse(json));
  }

  Future<HttpResponse<WirelessAdvanceResponse>> setWirelessAdvance({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 230,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 230);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wirelessAdvanceResponse(json));
  }

  Future<HttpResponse<Wireless5gAdvanceResponse>> getWireless5gAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 231, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 231);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wireless5gAdvanceResponse(json));
  }

  Future<HttpResponse<Wireless5gAdvanceResponse>> setWireless5gAdvance({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 231,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 231);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wireless5gAdvanceResponse(json));
  }

  Future<HttpResponse<Wlan5gTpcResponse>> getWlan5gTpc() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 242, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 242);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wlan5gTpcResponse(json));
  }

  Future<HttpResponse<Wlan5gTpcResponse>> setWlan5gTpc({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 242,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 242);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wlan5gTpcResponse(json));
  }

  Future<HttpResponse<WpsConfigResponse>> getWpsConfig({int subcmd = 0}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 132,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 132);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wpsConfigResponse(json));
  }

  Future<HttpResponse<WpsConfigResponse>> setWpsConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 132,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 132);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wpsConfigResponse(json));
  }

  Future<HttpResponse<WpsPinResponse>> setWpsPin({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 243,
          method: 'POST',
          extra: <String, dynamic>{...data},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 243);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.wpsPinResponse(json));
  }

  Future<HttpResponse<OpenRandomPinResponse>> openRandomPin() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 244, method: 'POST')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 244);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.openRandomPinResponse(json));
  }

  Future<HttpResponse<MacFilterResponse>> getMacFilter({String subcmd = '1'}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 278,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 278);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.macFilterResponse(json));
  }

  Future<HttpResponse<MacFilterResponse>> setMacFilter({
    required String subcmd,
    required Map<String, dynamic> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 278,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'subcmd': subcmd,
            'datas': datas,
          },
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 278);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.macFilterResponse(json));
  }
}
