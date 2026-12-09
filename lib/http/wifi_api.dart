import 'dart:convert';

import 'package:zlt_x28/models/wifi_info.dart';
import 'package:zlt_x28/models/mac_filter.dart';
import 'package:zlt_x28/models/open_random_pin.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/models/wlan_5g_tpc.dart';
import 'package:zlt_x28/models/wps_config.dart';
import 'package:zlt_x28/models/wps_pin.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class WifiApi extends RouterApiBase {
  WifiApi(super.client);

  Future<HttpResponse<WifiInfo>> getWifiInfo() async {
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

  Future<HttpResponse<WifiInfo>> getWifi5gInfo() async {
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

  Future<HttpResponse<WirelessConfig>> getWirelessConfig({int? subcmd}) async {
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

  Future<HttpResponse<WirelessConfig>> setWirelessConfig({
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

  Future<HttpResponse<Wireless5gConfig>> getWireless5gConfig({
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

  Future<HttpResponse<Wireless5gConfig>> setWireless5gConfig({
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

  Future<HttpResponse<WirelessAdvance>> getWirelessAdvance() async {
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

  Future<HttpResponse<WirelessAdvance>> setWirelessAdvance({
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

  Future<HttpResponse<Wireless5gAdvance>> getWireless5gAdvance() async {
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

  Future<HttpResponse<Wireless5gAdvance>> setWireless5gAdvance({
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

  Future<HttpResponse<Wlan5gTpc>> getWlan5gTpc() async {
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

  Future<HttpResponse<Wlan5gTpc>> setWlan5gTpc({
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

  Future<HttpResponse<WpsConfig>> getWpsConfig({int subcmd = 0}) async {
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

  Future<HttpResponse<WpsConfig>> setWpsConfig({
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

  Future<HttpResponse<WpsPin>> setWpsPin({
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

  Future<HttpResponse<OpenRandomPin>> openRandomPin() async {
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

  Future<HttpResponse<MacFilter>> getMacFilter({String subcmd = '1'}) async {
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

  Future<HttpResponse<MacFilter>> setMacFilter({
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
