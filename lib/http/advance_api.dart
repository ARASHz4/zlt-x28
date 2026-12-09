import 'dart:convert';

import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';
import 'package:zlt_x28/models/display_solution_response.dart';
import 'package:zlt_x28/models/ue_config_response.dart';
import 'package:zlt_x28/models/rsrp_threshold_response.dart';
import 'package:zlt_x28/models/warm_control_response.dart';
import 'package:zlt_x28/models/sleep_settings_response.dart';
import 'package:zlt_x28/models/snmp_response.dart';
import 'package:zlt_x28/models/tr069_response.dart';
import 'package:zlt_x28/models/tr369_response.dart';
import 'package:zlt_x28/models/portal_response.dart';
import 'package:zlt_x28/models/onenet_response.dart';
import 'package:zlt_x28/models/dm_platform_response.dart';
import 'package:zlt_x28/models/telecom_dm_response.dart';
import 'package:zlt_x28/models/link_dm_response.dart';
import 'package:zlt_x28/models/mqtt_settings_response.dart';
import 'package:zlt_x28/models/ip_passthrough_response.dart';
import 'package:zlt_x28/models/multi_ip_passthrough_response.dart';
import 'package:zlt_x28/models/ddns_response.dart';
import 'package:zlt_x28/models/sip_alg_response.dart';
import 'package:zlt_x28/models/pci_lock_response.dart';
import 'package:zlt_x28/models/pci_scan_response.dart';
import 'package:zlt_x28/models/antenna_status_response.dart';
import 'package:zlt_x28/models/vpn_generic_response.dart';
import 'package:zlt_x28/models/l2tpv3_response.dart';
import 'package:zlt_x28/models/gre_response.dart';
import 'package:zlt_x28/models/ipsec_response.dart';
import 'package:zlt_x28/models/ipsec_status_response.dart';
import 'package:zlt_x28/models/vxlan_response.dart';
import 'package:zlt_x28/models/voice_advance_response.dart';
import 'package:zlt_x28/models/voice_basic_response.dart';
import 'package:zlt_x28/models/voip_advance_response.dart';

class AdvanceApi extends RouterApiBase {
  AdvanceApi(super.client);

  Future<HttpResponse<DisplaySolutionResponse>> getDisplaySolution() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 235, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 235);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.displaySolutionResponse(json));
  }

  Future<HttpResponse<DisplaySolutionResponse>> setDisplaySolution({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 235,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 235);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.displaySolutionResponse(json));
  }

  Future<HttpResponse<UeConfigResponse>> getUeConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 287, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 287);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ueConfigResponse(json));
  }

  Future<HttpResponse<UeConfigResponse>> setUeConfig({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 287,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 287);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ueConfigResponse(json));
  }

  Future<HttpResponse<RsrpThresholdResponse>> getRsrpThreshold() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 293, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 293);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.rsrpThresholdResponse(json));
  }

  Future<HttpResponse<RsrpThresholdResponse>> setRsrpThreshold({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 293,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 293);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.rsrpThresholdResponse(json));
  }

  Future<HttpResponse<WarmControlResponse>> getWarmControl() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 372, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 372);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.warmControlResponse(json));
  }

  Future<HttpResponse<WarmControlResponse>> setWarmControl({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 372,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 372);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.warmControlResponse(json));
  }

  Future<HttpResponse<SleepSettingsResponse>> getSleepSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 371, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 371);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sleepSettingsResponse(json));
  }

  Future<HttpResponse<SleepSettingsResponse>> setSleepSettings({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 371,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 371);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sleepSettingsResponse(json));
  }

  Future<HttpResponse<SnmpResponse>> getSnmp() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 344, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 344);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.snmpResponse(json));
  }

  Future<HttpResponse<SnmpResponse>> setSnmp({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 344,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 344);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.snmpResponse(json));
  }

  Future<HttpResponse<Tr069Response>> getTr069() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 212, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 212);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.tr069Response(json));
  }

  Future<HttpResponse<Tr069Response>> setTr069({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 212,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 212);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.tr069Response(json));
  }

  Future<HttpResponse<Tr369Response>> getTr369() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 482, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 482);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.tr369Response(json));
  }

  Future<HttpResponse<Tr369Response>> setTr369({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 482,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 482);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.tr369Response(json));
  }

  Future<HttpResponse<PortalResponse>> getPortal() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 468, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 468);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.portalResponse(json));
  }

  Future<HttpResponse<PortalResponse>> setPortal({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 468,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 468);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.portalResponse(json));
  }

  Future<HttpResponse<OneNetResponse>> getOneNet() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 252, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 252);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.oneNetResponse(json));
  }

  Future<HttpResponse<OneNetResponse>> setOneNet({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 252,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 252);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.oneNetResponse(json));
  }

  Future<HttpResponse<DmPlatformResponse>> getDmPlatform() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 257, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 257);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dmPlatformResponse(json));
  }

  Future<HttpResponse<DmPlatformResponse>> setDmPlatform({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 257,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 257);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.dmPlatformResponse(json));
  }

  Future<HttpResponse<TelecomDmResponse>> getTelecomDm() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 271, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 271);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.telecomDmResponse(json));
  }

  Future<HttpResponse<TelecomDmResponse>> setTelecomDm({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 271,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 271);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.telecomDmResponse(json));
  }

  Future<HttpResponse<LinkDmResponse>> getLinkDm() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 339, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 339);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.linkDmResponse(json));
  }

  Future<HttpResponse<LinkDmResponse>> setLinkDm({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 339,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 339);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.linkDmResponse(json));
  }

  Future<HttpResponse<MqttSettingsResponse>> getMqttSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 299, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 299);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.mqttSettingsResponse(json));
  }

  Future<HttpResponse<MqttSettingsResponse>> setMqttSettings({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 299,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 299);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.mqttSettingsResponse(json));
  }

  Future<HttpResponse<IpPassthroughResponse>> getIpPassthrough() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 251, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 251);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ipPassthroughResponse(json));
  }

  Future<HttpResponse<IpPassthroughResponse>> setIpPassthrough({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 251,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 251);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ipPassthroughResponse(json));
  }

  Future<HttpResponse<MultiIpPassthroughResponse>>
  getMultiIpPassthrough() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 458, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 458);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.multiIpPassthroughResponse(json));
  }

  Future<HttpResponse<MultiIpPassthroughResponse>> setMultiIpPassthrough({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 458,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 458);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.multiIpPassthroughResponse(json));
  }

  Future<HttpResponse<DdnsResponse>> getDdns() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 221, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 221);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ddnsResponse(json));
  }

  Future<HttpResponse<DdnsResponse>> setDdns({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 221,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 221);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ddnsResponse(json));
  }

  Future<HttpResponse<SipAlgResponse>> getSipAlg() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 426, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 426);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sipAlgResponse(json));
  }

  Future<HttpResponse<SipAlgResponse>> setSipAlg({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 426,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 426);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sipAlgResponse(json));
  }

  Future<HttpResponse<PciLockResponse>> getPciLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 341, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 341);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.pciLockResponse(json));
  }

  Future<HttpResponse<PciLockResponse>> setPciLock({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 341,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 341);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.pciLockResponse(json));
  }

  Future<HttpResponse<AntennaStatusResponse>> getAntennaStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 363, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 363);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.antennaStatusResponse(json));
  }

  Future<HttpResponse<VpnGenericResponse>> getVpnGeneric() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 272, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 272);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.vpnGenericResponse(json));
  }

  Future<HttpResponse<VpnGenericResponse>> setVpnGeneric({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 272,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 272);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.vpnGenericResponse(json));
  }

  Future<HttpResponse<L2tpv3Response>> getL2tpv3() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 279, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 279);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.l2tpv3Response(json));
  }

  Future<HttpResponse<L2tpv3Response>> setL2tpv3({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 279,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 279);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.l2tpv3Response(json));
  }

  Future<HttpResponse<GreResponse>> getGre() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 260, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 260);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.greResponse(json));
  }

  Future<HttpResponse<GreResponse>> setGre({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 260,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 260);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.greResponse(json));
  }

  Future<HttpResponse<VxlanResponse>> getVxlan() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 332, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 332);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.vxlanResponse(json));
  }

  Future<HttpResponse<VxlanResponse>> setVxlan({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 332,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 332);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.vxlanResponse(json));
  }

  Future<HttpResponse<VoiceAdvanceResponse>> getVoiceAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 294, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 294);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.voiceAdvanceResponse(json));
  }

  Future<HttpResponse<VoiceAdvanceResponse>> setVoiceAdvance({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 294,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 294);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.voiceAdvanceResponse(json));
  }

  Future<HttpResponse<VoiceBasicResponse>> getVoiceBasic() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 295, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 295);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.voiceBasicResponse(json));
  }

  Future<HttpResponse<VoiceBasicResponse>> setVoiceBasic({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 295,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 295);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.voiceBasicResponse(json));
  }

  Future<HttpResponse<VoipAdvanceResponse>> getVoipAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 297, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 297);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.voipAdvanceResponse(json));
  }

  Future<HttpResponse<VoipAdvanceResponse>> setVoipAdvance({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 297,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 297);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.voipAdvanceResponse(json));
  }

  Future<HttpResponse<IpsecResponse>> getIpsec() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 281,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': 0},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 281);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ipsecResponse(json));
  }

  Future<HttpResponse<IpsecResponse>> setIpsec({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 281,
          method: 'POST',
          extra: <String, dynamic>{...data, 'subcmd': 0},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 281);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ipsecResponse(json));
  }

  Future<HttpResponse<IpsecStatusResponse>> getIpsecStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 281,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': 1},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 281);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.ipsecStatusResponse(json));
  }

  Future<HttpResponse<PciScanResponse>> scanPci() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 342,
          method: 'POST',
          extra: <String, dynamic>{'sccan_pci': '1'},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 342);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.pciScanResponse(json));
  }
}
