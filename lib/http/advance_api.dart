import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';
import 'package:zlt_x28/models/display_solution.dart';
import 'package:zlt_x28/models/ue_config.dart';
import 'package:zlt_x28/models/rsrp_threshold.dart';
import 'package:zlt_x28/models/warm_control.dart';
import 'package:zlt_x28/models/sleep_settings.dart';
import 'package:zlt_x28/models/snmp.dart';
import 'package:zlt_x28/models/tr069.dart';
import 'package:zlt_x28/models/tr369.dart';
import 'package:zlt_x28/models/portal.dart';
import 'package:zlt_x28/models/one_net.dart';
import 'package:zlt_x28/models/dm_platform.dart';
import 'package:zlt_x28/models/telecom_dm.dart';
import 'package:zlt_x28/models/link_dm.dart';
import 'package:zlt_x28/models/mqtt.dart';
import 'package:zlt_x28/models/ip_passthrough.dart';
import 'package:zlt_x28/models/multi_ip_passthrough.dart';
import 'package:zlt_x28/models/ddns.dart';
import 'package:zlt_x28/models/sip_alg.dart';
import 'package:zlt_x28/models/pci_lock.dart';
import 'package:zlt_x28/models/antenna_status.dart';
import 'package:zlt_x28/models/vpn_generic.dart';
import 'package:zlt_x28/models/l2tpv3.dart';
import 'package:zlt_x28/models/gre.dart';
import 'package:zlt_x28/models/ipsec.dart';
import 'package:zlt_x28/models/ipsec_status.dart';
import 'package:zlt_x28/models/vxlan.dart';
import 'package:zlt_x28/models/voice_advance.dart';
import 'package:zlt_x28/models/voice_basic.dart';
import 'package:zlt_x28/models/voip_advance.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/parse_json/advance_parse_json.dart';

class AdvanceApi extends ApiBase {
  AdvanceApi(super.client);

  final AdvanceParseJson parse = AdvanceParseJson();

  Future<HttpResponse<DisplaySolution?>> getDisplaySolution() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.displaySolution.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.displaySolution.value,
      parse.displaySolutionResponse,
    );
  }

  Future<HttpError?> setDisplaySolution({required String value}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.displaySolution.value,
          method: 'POST',
          extra: <String, dynamic>{'value': value},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.displaySolution.value,
    );
  }

  Future<HttpResponse<UeConfig?>> getUeConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.ueConfig.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.ueConfig.value,
      parse.ueConfigResponse,
    );
  }

  Future<HttpError?> setUeConfig({required UeConfig data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ueConfig.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.ueConfig.value,
    );
  }

  Future<HttpResponse<RsrpThreshold?>> getRsrpThreshold() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.rsrpThreshold.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.rsrpThreshold.value,
      parse.rsrpThresholdResponse,
    );
  }

  Future<HttpError?> setRsrpThreshold({
    required bool enabled,
    required String value,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.rsrpThreshold.value,
          method: 'POST',
          extra: <String, dynamic>{'rsrpThreshold': enabled ? value : '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.rsrpThreshold.value,
    );
  }

  Future<HttpResponse<WarmControl?>> getWarmControl() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.warmControl.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.warmControl.value,
      parse.warmControlResponse,
    );
  }

  Future<HttpError?> setWarmControl({required WarmControl data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.warmControl.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.warmControl.value,
    );
  }

  Future<HttpResponse<SleepSettings?>> getSleepSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sleepSettings.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sleepSettings.value,
      parse.sleepSettingsResponse,
    );
  }

  Future<HttpError?> setSleepSettings({required String sleepTime}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sleepSettings.value,
          method: 'POST',
          extra: <String, dynamic>{'sleepTime': sleepTime},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.sleepSettings.value,
    );
  }

  Future<HttpResponse<Snmp?>> getSnmp() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.snmp.value, method: 'GET')),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.snmp.value,
      parse.snmpResponse,
    );
  }

  Future<HttpError?> setSnmp({required Snmp data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.snmp.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.snmp.value);
  }

  Future<HttpResponse<Tr069?>> getTr069() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.tr069.value, method: 'GET')),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.tr069.value,
      parse.tr069Response,
    );
  }

  Future<HttpError?> setTr069({required Tr069 data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.tr069.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.tr069.value);
  }

  Future<HttpResponse<Tr369?>> getTr369() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.tr369.value, method: 'GET')),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.tr369.value,
      parse.tr369Response,
    );
  }

  Future<HttpError?> setTr369({required Tr369 data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.tr369.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.tr369.value);
  }

  Future<HttpResponse<Portal?>> getPortal() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.portal.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.portal.value,
      parse.portalResponse,
    );
  }

  Future<HttpError?> setPortal({required Portal data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.portal.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.portal.value);
  }

  Future<HttpResponse<OneNet?>> getOneNet() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.oneNet.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.oneNet.value,
      parse.oneNetResponse,
    );
  }

  Future<HttpError?> setOneNet({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.oneNet.value,
          method: 'POST',
          extra: <String, dynamic>{'onenet': enabled ? '1' : '0'},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.oneNet.value);
  }

  Future<HttpResponse<DmPlatform?>> getDmPlatform() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.dmPlatform.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.dmPlatform.value,
      parse.dmPlatformResponse,
    );
  }

  Future<HttpError?> setDmPlatform({required bool enabled}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.dmPlatform.value,
          method: 'POST',
          extra: <String, dynamic>{'dm': enabled ? '1' : '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.dmPlatform.value,
    );
  }

  Future<HttpResponse<TelecomDm?>> getTelecomDm() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.telecomDm.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.telecomDm.value,
      parse.telecomDmResponse,
    );
  }

  Future<HttpError?> setTelecomDm({required TelecomDm data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.telecomDm.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.telecomDm.value,
    );
  }

  Future<HttpResponse<LinkDm?>> getLinkDm() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.linkDm.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.linkDm.value,
      parse.linkDmResponse,
    );
  }

  Future<HttpError?> setLinkDm({required LinkDm data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.linkDm.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.linkDm.value);
  }

  Future<HttpResponse<MqttSettings?>> getMqttSettings() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.mqttSettings.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.mqttSettings.value,
      parse.mqttSettingsResponse,
    );
  }

  Future<HttpError?> setMqttSettings({required MqttSettings data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.mqttSettings.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.mqttSettings.value,
    );
  }

  Future<HttpResponse<IpPassthrough?>> getIpPassthrough() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.ipPassthrough.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.ipPassthrough.value,
      parse.ipPassthroughResponse,
    );
  }

  Future<HttpError?> setIpPassthrough({required IpPassthrough data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipPassthrough.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson(), 'ipPassMac': data.mac},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.ipPassthrough.value,
    );
  }

  Future<HttpResponse<MultiIpPassthrough?>> getMultiIpPassthrough() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.multiIpPassthrough.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.multiIpPassthrough.value,
      parse.multiIpPassthroughResponse,
    );
  }

  Future<HttpError?> setMultiIpPassthrough({
    required MultiIpPassthrough data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.multiIpPassthrough.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.multiIpPassthrough.value,
    );
  }

  Future<HttpResponse<Ddns?>> getDdns() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.ddns.value, method: 'GET')),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.ddns.value,
      parse.ddnsResponse,
    );
  }

  Future<HttpError?> setDdns({required Ddns data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ddns.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.ddns.value);
  }

  Future<HttpResponse<SipAlg?>> getSipAlg() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sipAlg.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sipAlg.value,
      parse.sipAlgResponse,
    );
  }

  Future<HttpError?> setSipAlg({required SipAlg data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sipAlg.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.sipAlg.value);
  }

  Future<HttpResponse<PciLock?>> getPciLock() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.pciLock.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.pciLock.value,
      parse.pciLockResponse,
    );
  }

  Future<HttpError?> setPciLock({required PciLock data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.pciLock.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.pciLock.value,
    );
  }

  Future<HttpResponse<AntennaStatus?>> getAntennaStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.antennaStatus.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.antennaStatus.value,
      parse.antennaStatusResponse,
    );
  }

  Future<HttpResponse<VpnGeneric?>> getVpnGeneric() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.vpnGeneric.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.vpnGeneric.value,
      parse.vpnGenericResponse,
    );
  }

  Future<HttpError?> setVpnGeneric({required VpnGeneric data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.vpnGeneric.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.vpnGeneric.value,
    );
  }

  Future<HttpResponse<L2tpv3?>> getL2tpv3() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.l2tpv3.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.l2tpv3.value,
      parse.l2tpv3Response,
    );
  }

  Future<HttpError?> setL2tpv3({required L2tpv3 data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.l2tpv3.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.l2tpv3.value);
  }

  Future<HttpResponse<Gre?>> getGre() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.gre.value, method: 'GET')),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.gre.value,
      parse.greResponse,
    );
  }

  Future<HttpError?> setGre({required Gre data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.gre.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.gre.value);
  }

  Future<HttpResponse<Vxlan?>> getVxlan() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.vxlan.value, method: 'GET')),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.vxlan.value,
      parse.vxlanResponse,
    );
  }

  Future<HttpError?> setVxlan({required Vxlan data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.vxlan.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.vxlan.value);
  }

  Future<HttpResponse<VoiceAdvance?>> getVoiceAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.voiceAdvance.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.voiceAdvance.value,
      parse.voiceAdvanceResponse,
    );
  }

  Future<HttpError?> setVoiceAdvance({required VoiceAdvance data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.voiceAdvance.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.voiceAdvance.value,
    );
  }

  Future<HttpResponse<VoiceBasic?>> getVoiceBasic() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.voiceBasic.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.voiceBasic.value,
      parse.voiceBasicResponse,
    );
  }

  Future<HttpError?> setVoiceBasic({required VoiceBasic data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.voiceBasic.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.voiceBasic.value,
    );
  }

  Future<HttpResponse<VoipAdvance?>> getVoipAdvance() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.voipAdvance.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.voipAdvance.value,
      parse.voipAdvanceResponse,
    );
  }

  Future<HttpError?> setVoipAdvance({required VoipAdvance data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.voipAdvance.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson()},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.voipAdvance.value,
    );
  }

  Future<HttpResponse<Ipsec?>> getIpsec() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipsec.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': 0},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.ipsec.value,
      parse.ipsecResponse,
    );
  }

  Future<HttpError?> setIpsec({required Ipsec data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipsec.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson(), 'subcmd': 0},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.ipsec.value);
  }

  Future<HttpResponse<IpsecStatus?>> getIpsecStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipsec.value,
          method: 'GET',
          extra: <String, dynamic>{'subcmd': 1},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.ipsec.value,
      parse.ipsecStatusResponse,
    );
  }

  Future<HttpResponse<PciScan?>> scanPci() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.cellScan.value,
          method: 'POST',
          extra: <String, dynamic>{'sccan_pci': '1'},
        ),
      ),
      // The web panel waits up to 200 seconds for a scan result.
      options: Options(receiveTimeout: const Duration(seconds: 200)),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.cellScan.value,
      parse.pciScanResponse,
    );
  }
}
