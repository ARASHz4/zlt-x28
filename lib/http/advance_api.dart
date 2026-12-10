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
import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/esim_info.dart';
import 'package:zlt_x28/models/mesh_setting.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/slice_config.dart';
import 'package:zlt_x28/models/vpn_only_one.dart';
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
          // The panel omits interval when the DM switch is off.
          extra: <String, dynamic>{
            'dmp': data.dmp == true ? '1' : '0',
            if (data.dmp == true) 'interval': data.interval ?? '',
          },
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

  String _normalizeMac(String value) {
    final pairs = RegExp(r'[0-9a-fA-F]{2}').allMatches(value).map((match) {
      return match.group(0)!;
    }).toList();
    if (pairs.length != 6) {
      return value.trim();
    }
    return pairs.join(':').toUpperCase();
  }

  Future<HttpError?> setIpPassthrough({required IpPassthrough data}) async {
    final http = await client.dio();
    final enabled = data.ipPassSwitch?.trim() == '1';
    final mode = data.mode?.trim() ?? '0';
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipPassthrough.value,
          method: 'POST',
          // Mirrors the panel: mac only when on and mode 0 (colon
          // uppercased), networkMode is GET-only and never posted.
          extra: <String, dynamic>{
            'ipPassSwitch': enabled ? '1' : '0',
            'mac': enabled && mode == '0' ? _normalizeMac(data.mac ?? '') : '',
            'mode': mode,
          },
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
    final extra = <String, dynamic>{};
    for (var i = 0; i < data.entries.length; i++) {
      final entry = data.entries[i];
      final slot = i + 1;
      extra['ipPassFlag$slot'] = entry.flag == true ? '1' : '0';
      extra['mode$slot'] = entry.mode ?? '0';
      extra['ipPassMac$slot'] = (entry.mode ?? '0') == '0'
          ? _normalizeMac(entry.mac ?? '')
          : '';
    }
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.multiIpPassthrough.value,
          method: 'POST',
          extra: extra,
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
          // Mirrors the panel save: switch only when off, lists when on;
          // lockMode is saved separately via setPciLockMode.
          extra: <String, dynamic>{
            'pciSwitch': data.pciSwitch ?? '0',
            if ((data.pciSwitch ?? '0') != '0') ...<String, dynamic>{
              'pci4gList': data.pci4gList ?? '',
              'pci5gList': data.pci5gList ?? '',
            },
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.pciLock.value,
    );
  }

  Future<HttpError?> setPciLockMode({required String lockMode}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.pciLock.value,
          method: 'POST',
          extra: <String, dynamic>{'lockMode': lockMode},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.pciLock.value,
    );
  }

  Future<HttpResponse<CommandResult?>> setAntennaDirection({
    required String direction,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.antennaStatus.value,
          method: 'POST',
          extra: <String, dynamic>{'subcmd': 2, 'mamualDirection': direction},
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
      Cmd.antennaStatus.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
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
    final mode = data.vpnMode?.trim() ?? '0';
    final Map<String, dynamic> extra;
    if (data.vpnSwitch != true) {
      extra = <String, dynamic>{'vpn_switch': '0'};
    } else if (mode == '1') {
      extra = <String, dynamic>{
        'subcmd': '1',
        'vpn_defualt': data.vpnDefualt ?? '0',
        'vpn_switch': '1',
        'vpn_mode': mode,
        'vpn_nat': data.vpnNat == true ? '1' : '0',
        'vpn_url': data.vpnUrl ?? '',
        'username': data.username ?? '',
        'passwd': data.passwd ?? '',
        'vpn_mtu': data.vpnMtu ?? '',
      };
    } else {
      extra = <String, dynamic>{
        'subcmd': '0',
        'lnsCheckup': data.lnsCheckup == true ? '1' : '0',
        'IPSec': data.ipSec == true ? '1' : '0',
        if (data.ipSec == true) 'presharedKey': data.presharedKey ?? '',
        'lac_tunnel_name': data.lacTunnelName ?? '',
        'lac_local_ip': data.lacLocalIp ?? '',
        'lac_auth_enable': data.lacAuthEnable == true ? '1' : '0',
        if (data.lacAuthEnable == true)
          'lac_challenge_pass': data.lacChallengePass ?? '',
        'lns_auth_enable': data.lnsAuthEnable == true ? '1' : '0',
        if (data.lnsAuthEnable == true) ...<String, dynamic>{
          'lns_tunnel_name': data.lnsTunnelName ?? '',
          'lns_challenge_pass': data.lnsChallengePass ?? '',
        },
        'vpn_defualt': data.vpnDefualt ?? '0',
        'vpn_switch': '1',
        'vpn_mode': mode,
        'vpn_nat': data.vpnNat == true ? '1' : '0',
        'vpn_url': data.vpnUrl ?? '',
        'username': data.username ?? '',
        'passwd': data.passwd ?? '',
        'vpn_mtu': data.vpnMtu ?? '',
      };
    }
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.vpnGeneric.value,
          method: 'POST',
          extra: extra,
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
    final entries = <Map<String, dynamic>>[];
    for (var i = 0; i < data.datas.length; i++) {
      final entry = data.datas[i].copyWith(number: i.toString());
      entries.add(entry.toJson());
    }
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.l2tpv3.value,
          method: 'POST',
          extra: <String, dynamic>{
            'l2tpv3Switch': data.l2tpv3Switch ?? '0',
            'success': true,
            'datas': entries,
          },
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
          // Mirrors the panel: switch only when off; tunnel is fixed.
          extra: data.greSwitch == true
              ? <String, dynamic>{
                  'greSwitch': '1',
                  'url': data.url ?? '',
                  'tunnel': 'tunnel_gre',
                  'peerIpValue': data.peerIpValue ?? '',
                  'greIpValue': data.greIpValue ?? '',
                }
              : <String, dynamic>{'greSwitch': '0'},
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
    final Map<String, dynamic> extra;
    if (data.ipsecSwitch != true) {
      extra = <String, dynamic>{'ipsecSwitch': '0', 'subcmd': 0};
    } else {
      extra = <String, dynamic>{
        'ipsecSwitch': '1',
        'ruleName': data.ruleName ?? '',
        'connectType': data.connectType ?? 'tunnel',
        'mtu': data.mtu ?? '',
        if ((data.connectType ?? 'tunnel') == 'tunnel') ...<String, dynamic>{
          'localIp': data.localIp ?? '',
          'localSubnetIp': data.localSubnetIp ?? '',
          'localMask': data.localMask ?? '',
          'peerSubnetIp': data.peerSubnetIp ?? '',
          'peerMask': data.peerMask ?? '',
        },
        'peerIp': data.peerIp ?? '',
        'ikeVersion': data.ikeVersion ?? '2',
        'ikeEncrypt': data.ikeEncrypt ?? '',
        'ikeDic': data.ikeDic ?? '',
        'preshare': data.preshare ?? '',
        'ikeGroup': data.ikeGroup ?? '',
        'ikeLifeTime': data.ikeLifeTime ?? '',
        'ikeDpdSwitch': data.ikeDpdSwitch == true ? '1' : '0',
        'ikeDpddelay': data.ikeDpddelay ?? '',
        'ikeDpdtimeout': data.ikeDpdtimeout ?? '',
        'lifeTime': data.lifeTime ?? '',
        'encrypt': data.encrypt ?? '',
        'dic': data.dic ?? '',
        'group': data.group ?? '',
        'subcmd': 0,
      };
    }
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.ipsec.value, method: 'POST', extra: extra),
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

  Future<HttpResponse<PciScan?>> scanPci({bool scanAll = false}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.cellScan.value,
          method: 'POST',
          extra: scanAll
              ? <String, dynamic>{'sccan_pci': '1'}
              : <String, dynamic>{},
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

  Future<HttpResponse<SliceConfig?>> getSliceConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sliceConfig.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sliceConfig.value,
      parse.sliceConfigResponse,
    );
  }

  Future<HttpError?> setSliceConfig({required SliceConfig data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sliceConfig.value,
          method: 'POST',
          // Mirrors the panel: only slice_sw when off.
          extra: data.sliceSw == true
              ? <String, dynamic>{
                  'slice_sw': '1',
                  'slice_dnn': data.sliceDnn ?? '',
                  'slice_appid': data.sliceAppid ?? '',
                  'slice_fqdn': data.sliceFqdn ?? '',
                  'ip': data.ip ?? '',
                  'port': data.port ?? '',
                  'proid': data.proid ?? '',
                }
              : <String, dynamic>{'slice_sw': '0'},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.sliceConfig.value,
    );
  }

  Future<HttpResponse<EsimInfo?>> getEsimInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.getEsimInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.getEsimInfo.value,
      parse.esimInfoResponse,
    );
  }

  Future<HttpResponse<CommandResult?>> resetEsimInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.resetEsimInfo.value, method: 'GET'),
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
      Cmd.resetEsimInfo.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> downloadEsimInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.downloadEsimInfo.value, method: 'GET'),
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
      Cmd.downloadEsimInfo.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<EsimUrlSetting?>> getEsimUrlSetting() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.esimUrlSetting.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.esimUrlSetting.value,
      parse.esimUrlSettingResponse,
    );
  }

  Future<HttpError?> setEsimUrlSetting({required String url}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.esimUrlSetting.value,
          method: 'POST',
          extra: <String, dynamic>{'esimUrl': url},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.esimUrlSetting.value,
    );
  }

  Future<HttpResponse<MeshSetting?>> getMeshSetting() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.meshSetting.value,
          method: 'GET',
          extra: <String, dynamic>{'networking': '0'},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.meshSetting.value,
      parse.meshSettingResponse,
    );
  }

  Future<HttpError?> setMeshSetting({required MeshSetting data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.meshSetting.value,
          method: 'POST',
          extra: <String, dynamic>{
            'mesh_switch': data.meshSwitch == true ? '1' : '0',
            'mesh_role': data.meshRole ?? '0',
            'networking': '0',
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.meshSetting.value,
    );
  }

  Future<HttpResponse<VpnOnlyOne?>> getVpnOnlyOne() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.vpnOnlyOne.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.vpnOnlyOne.value,
      parse.vpnOnlyOneResponse,
    );
  }

  Future<HttpResponse<L2tpv3Status?>> getL2tpv3Status() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.getL2tpv3Status.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.getL2tpv3Status.value,
      parse.l2tpv3StatusResponse,
    );
  }
}
