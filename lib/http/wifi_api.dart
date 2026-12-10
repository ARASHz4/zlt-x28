import 'dart:convert';

import 'package:dio/dio.dart';

import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/mac_filter_config.dart';
import 'package:zlt_x28/models/wps_config.dart';
import 'package:zlt_x28/models/wlan_5g_tpc.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/models/wifi_clients.dart';
import 'package:zlt_x28/models/wifi_info.dart';
import 'package:zlt_x28/models/wifi_init_status.dart';
import 'package:zlt_x28/models/wifi_power.dart';
import 'package:zlt_x28/models/wlan_para.dart';
import 'package:zlt_x28/models/wps_success_state.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';
import 'package:zlt_x28/parse_json/wifi_parse_json.dart';
import 'package:zlt_x28/utils/base64_text.dart';

class WifiApi extends ApiBase {
  WifiApi(super.client);

  final WifiParseJson parse = WifiParseJson();

  Future<HttpResponse<WifiInfo?>> getWifiInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wifiInfo.value, method: 'GET'),
      ),
    );
    final result = modelResponse(
      response.statusCode,
      response.data,
      Cmd.wifiInfo.value,
      parse.wifiInfoResponse,
    );
    final info = result.data;
    if (info == null) {
      return result;
    }
    if ((info.wifiSsid ?? '').trim().isNotEmpty) {
      return result;
    }
    // This firmware returns an empty wifi_ssid in the status payload; the
    // real SSID lives (base64-encoded) in the wireless configuration.
    final wireless = await getWirelessConfig();
    final decoded = Base64Text.decode(wireless.data?.ssid).trim();
    if (decoded.isEmpty) {
      return result;
    }
    return HttpSuccess<WifiInfo?>(info.copyWith(wifiSsid: decoded));
  }

  Future<HttpResponse<WifiInfo?>> getWifi5gInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wifi5gInfo.value, method: 'GET'),
      ),
    );
    final result = modelResponse(
      response.statusCode,
      response.data,
      Cmd.wifi5gInfo.value,
      parse.wifiInfoResponse,
    );
    final info = result.data;
    if (info == null) {
      return result;
    }
    if ((info.wifiSsid ?? '').trim().isNotEmpty) {
      return result;
    }
    // Same empty-ssid firmware quirk as getWifiInfo: fall back to the
    // base64 SSID from the 5G wireless configuration (main slot), then
    // to the ssid5G field of the combined wireless configuration.
    final main5g = await getWireless5gConfig(subcmd: 0);
    var decoded = Base64Text.decode(main5g.data?.ssid).trim();
    if (decoded.isEmpty) {
      final wireless = await getWirelessConfig();
      decoded = Base64Text.decode(wireless.data?.ssid5G).trim();
    }
    if (decoded.isEmpty) {
      return result;
    }
    return HttpSuccess<WifiInfo?>(info.copyWith(wifiSsid: decoded));
  }

  Future<HttpResponse<WirelessConfig?>> getWirelessConfig({
    int? subcmd,
    bool advance = false,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wirelessConfig.value,
          method: 'GET',
          extra: <String, dynamic>{
            'subcmd': ?subcmd,
            if (advance) 'wifi_advance': 1,
          },
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wirelessConfig.value,
      parse.wirelessConfigResponse,
    );
  }

  Future<HttpError?> setWirelessConfig({
    required WirelessConfig data,
    int? subcmd,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wirelessConfig.value,
          method: 'POST',
          // Mirrors the panel main/slot save: exactly these keys.
          extra: <String, dynamic>{
            'wifiOpen': data.wifiOpen ?? '0',
            'broadcast': data.broadcast ?? '0',
            'ssid': data.ssid ?? '',
            'key': data.key ?? '',
            'authenticationType': data.authenticationType ?? '0',
            if (data.wifiSames != null) 'wifiSames': data.wifiSames,
            'subcmd': subcmd ?? 0,
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wirelessConfig.value,
    );
  }

  Future<HttpResponse<Wireless5gConfig?>> getWireless5gConfig({
    int subcmd = 0,
    bool advance = false,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wireless5gConfig.value,
          method: 'GET',
          extra: <String, dynamic>{
            'subcmd': subcmd,
            if (advance) 'wifi_advance': 1,
          },
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wireless5gConfig.value,
      parse.wireless5gConfigResponse,
    );
  }

  Future<HttpError?> setWireless5gConfig({
    required Wireless5gConfig data,
    int? subcmd,
  }) async {
    final http = await client.dio();
    final slot = subcmd ?? 0;
    final same = data.wifiSames == true;
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wireless5gConfig.value,
          method: 'POST',
          // Mirrors the panel 5G main save; slot saves omit wifiSames.
          extra: <String, dynamic>{
            'wifiOpen': data.wifiOpen ?? '0',
            'broadcast': data.broadcast ?? '0',
            'ssid': data.ssid ?? '',
            'key': data.key ?? '',
            'authenticationType': data.authenticationType ?? '0',
            if (slot == 0) 'wifiSames': same ? '1' : '0',
            if (slot == 0 && same) ...<String, dynamic>{
              'wifiOpen_24': data.wifiOpen24 ?? '0',
              'broadcast_24': data.broadcast24 ?? '0',
            },
            'subcmd': slot,
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wireless5gConfig.value,
    );
  }

  Future<HttpResponse<WirelessAdvance?>> getWirelessAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wirelessAdvance.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wirelessAdvance.value,
      parse.wirelessAdvanceResponse,
    );
  }

  Future<HttpError?> setWirelessAdvance({required WirelessAdvance data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wirelessAdvance.value,
          method: 'POST',
          extra: <String, dynamic>{
            'wifiOpen': data.wifiOpen == true ? '1' : '0',
            'wifiwmm': data.wifiwmm == true ? '1' : '0',
            'performance': data.performance == true ? '1' : '0',
            'txPower': data.txPower ?? '',
            'channel': data.channel ?? '',
            'countryCode': data.countryCode ?? '',
            'wifiWorkMode': data.wifiWorkMode ?? '',
            'bandWidth': data.bandWidth ?? '',
            'maxNum': data.maxNum ?? '',
            'eliminateNum': data.eliminateNum ?? '',
            'connectNum': data.connectNum ?? '',
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wirelessAdvance.value,
    );
  }

  Future<HttpResponse<Wireless5gAdvance?>> getWireless5gAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wireless5gAdvance.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wireless5gAdvance.value,
      parse.wireless5gAdvanceResponse,
    );
  }

  Future<HttpError?> setWireless5gAdvance({
    required Wireless5gAdvance data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wireless5gAdvance.value,
          method: 'POST',
          extra: <String, dynamic>{
            'wifiOpen': data.wifiOpen == true ? '1' : '0',
            'wifiwmm': data.wifiwmm == true ? '1' : '0',
            'performance': data.performance == true ? '1' : '0',
            'txPower': data.txPower ?? '',
            'channel': data.channel ?? '',
            'countryCode': data.countryCode ?? '',
            'wifiWorkMode': data.wifiWorkMode ?? '',
            'bandWidth': data.bandWidth ?? '',
            'maxNum': data.maxNum ?? '',
            'eliminateNum': data.eliminateNum ?? '',
            'connectNum': data.connectNum ?? '',
            'dfsSwitch': data.dfsSwitch ?? '1',
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wireless5gAdvance.value,
    );
  }

  Future<HttpResponse<Wlan5gTpc?>> getWlan5gTpc() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wlan5gTpc.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wlan5gTpc.value,
      parse.wlan5gTpcResponse,
    );
  }

  Future<HttpError?> setWlan5gTpc({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wlan5gTpc.value,
          method: 'POST',
          extra: <String, dynamic>{'tpcSwitch': enabled ? '1' : '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wlan5gTpc.value,
    );
  }

  Future<HttpResponse<WpsConfig?>> getWpsConfig({int subcmd = 0}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wpsConfig.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': subcmd},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wpsConfig.value,
      parse.wpsConfigResponse,
    );
  }

  Future<HttpError?> setWpsConfig({
    required WpsConfig data,
    int subcmd = 0,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wpsConfig.value,
          method: 'POST',
          extra: subcmd == 1
              ? <String, dynamic>{
                  'wlan5g_wps_switch': data.wlan5gWpsSwitch ?? '0',
                  'subcmd': 1,
                }
              : <String, dynamic>{
                  'wlan2g_wps_switch': data.wlan2gWpsSwitch ?? '0',
                  'subcmd': 0,
                },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wpsConfig.value,
    );
  }

  Future<HttpError?> setWpsPin({String? pin, required int subcmd}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wpsPin.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': subcmd, 'wpsPin': ?pin},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.wpsPin.value);
  }

  Future<HttpResponse<CommandResult?>> openRandomPin({
    bool is5g = false,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.openRandomPin.value,
          method: 'POST',
          extra: is5g ? <String, dynamic>{'wpsType': 1} : <String, dynamic>{},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.openRandomPin.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<MacFilterConfig?>> getMacFilter({
    String subcmd = '1',
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.macFilter.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': subcmd},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.macFilter.value,
      parse.macFilterConfigResponse,
    );
  }

  Future<HttpError?> setMacFilter({
    required String subcmd,
    required MacFilterConfig data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.macFilter.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'subcmd': subcmd,
            'datas': data.toJson(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.macFilter.value,
    );
  }

  Future<HttpResponse<WifiInitStatus?>> getWifiInitStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wifiInitStatus.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wifiInitStatus.value,
      parse.wifiInitStatusResponse,
    );
  }

  Future<HttpResponse<InitPage?>> getInitPage() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.initPage.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.initPage.value,
      parse.initPageResponse,
    );
  }

  Future<HttpResponse<WifiClientList?>> getWifiClients24() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wifi24gListInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wifi24gListInfo.value,
      parse.wifiClients24Response,
    );
  }

  Future<HttpResponse<WifiClientList?>> getWifiClients5g() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wifi5gListInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wifi5gListInfo.value,
      parse.wifiClients5gResponse,
    );
  }

  Future<HttpResponse<WifiPower?>> getWirelessPower() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wirelessPower.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wirelessPower.value,
      parse.wifiPowerResponse,
    );
  }

  Future<HttpError?> setWirelessPower({required String value}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wirelessPower.value,
          method: 'POST',
          extra: <String, dynamic>{'txPower': value, 'txPower5g': value},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wirelessPower.value,
    );
  }

  Future<HttpResponse<WpsSuccessState?>> getWpsSuccessState() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wpsSuccessFlag.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wpsSuccessFlag.value,
      parse.wpsSuccessStateResponse,
    );
  }

  Future<HttpError?> clearWpsSuccessState() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wpsSuccessFlag.value,
          method: 'POST',
          extra: <String, dynamic>{'wps_is_success_state': '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wpsSuccessFlag.value,
    );
  }

  Future<HttpResponse<WlanPara?>> getWlanPara() async {
    final http = await client.dio();
    final response = await http.get(
      '/tmp_wlan_para.json',
      options: Options(responseType: ResponseType.plain),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wirelessConfig.value,
      parse.wlanParaResponse,
    );
  }
}
