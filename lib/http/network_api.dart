import 'dart:convert';

import 'package:zlt_x28/models/arp_aging.dart';
import 'package:zlt_x28/models/multi_wan_info.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/wlan_wan_mode.dart';
import 'package:zlt_x28/models/dhcp_client_entry.dart';
import 'package:zlt_x28/models/global_status.dart';
import 'package:zlt_x28/models/wan_link_detect.dart';
import 'package:zlt_x28/models/network_mode_switch.dart';
import 'package:zlt_x28/models/multi_wan_config.dart';
import 'package:zlt_x28/models/broadband_config.dart';
import 'package:zlt_x28/models/traffic_limit.dart';
import 'package:zlt_x28/models/network_set_mode.dart';
import 'package:zlt_x28/models/route_table.dart';
import 'package:zlt_x28/models/vlan_config.dart';
import 'package:zlt_x28/models/multi_dhcp_config.dart';
import 'package:zlt_x28/models/ip_mac_binding.dart';
import 'package:zlt_x28/models/static_lease.dart';
import 'package:zlt_x28/models/dhcp_config.dart';
import 'package:zlt_x28/models/lte_status.dart';
import 'package:zlt_x28/models/lan_info.dart';
import 'package:zlt_x28/models/wan_info.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';
import 'package:zlt_x28/models/data_switch.dart';
import 'package:zlt_x28/models/data_roaming.dart';
import 'package:zlt_x28/models/apn_config.dart';
import 'package:zlt_x28/parse_json/network_parse_json.dart';

class NetworkApi extends ApiBase {
  NetworkApi(super.client);

  final NetworkParseJson parse = NetworkParseJson();

  Future<HttpResponse<WanInfo?>> getWanInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      // Panel uses ROUTER_INFO (133) for WAN data; cmd 206 (WAN_INFO)
      // returns "Parameters of the CMD can't identify" on this firmware.
      data: jsonEncode(
        client.commandData(cmd: Cmd.wanInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wanInfo.value,
      parse.wanInfoResponse,
    );
  }

  Future<HttpResponse<LanInfo?>> getLanInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.lanInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.lanInfo.value,
      parse.lanInfoResponse,
    );
  }

  Future<HttpResponse<LteStatus?>> getLteStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.lteStatus.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.lteStatus.value,
      parse.lteStatusResponse,
    );
  }

  Future<HttpResponse<ApnConfig?>> getApnConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.apnConfig.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.apnConfig.value,
      parse.apnConfigResponse,
    );
  }

  Future<HttpError?> setApnConfig({required ApnConfig data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.apnConfig.value,
          method: 'POST',
          // Panel main-APN save uses subcmd 3.
          extra: <String, dynamic>{...data.toJson(), 'subcmd': 3},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.apnConfig.value,
    );
  }

  Future<HttpResponse<DataSwitch?>> getDataSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.dataSwitch.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.dataSwitch.value,
      parse.dataSwitchResponse,
    );
  }

  Future<HttpError?> setDataSwitch({required DataSwitch data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.dataSwitch.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.dataSwitch.value,
    );
  }

  Future<HttpResponse<DataRoaming?>> getDataRoaming() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.dataRoaming.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.dataRoaming.value,
      parse.dataRoamingResponse,
    );
  }

  Future<HttpError?> setDataRoaming({required DataRoaming data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.dataRoaming.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.dataRoaming.value,
    );
  }

  Future<HttpError?> connectNetwork() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.connectNetwork.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.connectNetwork.value,
    );
  }

  Future<HttpError?> disconnectNetwork() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.disconnectNetwork.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.disconnectNetwork.value,
    );
  }

  Future<HttpResponse<DhcpConfig?>> getDhcpConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.dhcpConfig.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.dhcpConfig.value,
      parse.dhcpConfigResponse,
    );
  }

  Future<HttpError?> setDhcpConfig({required DhcpConfig data}) async {
    final http = await client.dio();
    final dhcpServer = int.tryParse(data.dhcpServer ?? '');
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.dhcpConfig.value,
          method: 'POST',
          // Panel-exact keys; app-only fields (mtu, relay, domain suffix,
          // supportList) are not sent. dhcpServer goes as a number.
          extra: <String, dynamic>{
            'dhcpServer': dhcpServer ?? data.dhcpServer,
            'lanIp': data.lanIp ?? '',
            'netMask': data.netMask ?? '',
            'ipBegin': data.ipBegin ?? '',
            'ipEnd': data.ipEnd ?? '',
            'expireTime': data.expireTime ?? '',
            'main_dns': data.mainDns ?? '',
            'vice_dns': data.viceDns ?? '',
            'bindPort0': data.bindPort0 ?? '',
            'ipv6_mode': data.ipv6Mode ?? '0',
            'ipv6_startIp': data.ipv6StartIp ?? '',
            'ipv6_endIp': data.ipv6EndIp ?? '',
            'ipv6_main_dns': data.ipv6MainDns ?? '',
            'ipv6_vice_dns': data.ipv6ViceDns ?? '',
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.dhcpConfig.value,
    );
  }

  Future<HttpResponse<StaticLease?>> getStaticLease() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.staticLease.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.staticLease.value,
      parse.staticLeaseResponse,
    );
  }

  Future<HttpError?> setStaticLease({
    required List<StaticLeaseEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.staticLease.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.staticLease.value,
    );
  }

  Future<HttpResponse<IpMacBinding?>> getIpMacBinding() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipMacBinding.value,
          method: 'GET',
          extra: <String, dynamic>{'getfun': true},
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.ipMacBinding.value,
      parse.ipMacBindingResponse,
    );
  }

  Future<HttpError?> setIpMacBinding({
    required List<IpMacBindingEntry> datas,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.ipMacBinding.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.ipMacBinding.value,
    );
  }

  Future<HttpError?> applyFilter() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.applyFilter.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.applyFilter.value,
    );
  }

  Future<HttpResponse<MultiDhcpConfig?>> getMultiDhcpConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.multiDhcpConfig.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.multiDhcpConfig.value,
      parse.multiDhcpConfigResponse,
    );
  }

  Future<HttpError?> setMultiDhcpConfig({required MultiDhcpConfig data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.multiDhcpConfig.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.multiDhcpConfig.value,
    );
  }

  Future<HttpResponse<VlanConfig?>> getVlanConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.vlanConfig.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.vlanConfig.value,
      parse.vlanConfigResponse,
    );
  }

  Future<HttpError?> setVlanConfig({required VlanConfig data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.vlanConfig.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.vlanConfig.value,
    );
  }

  Future<HttpResponse<RouteTable?>> getRouteTable() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.routeTable.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.routeTable.value,
      parse.routeTableResponse,
    );
  }

  Future<HttpError?> setRouteTable({required List<RouteEntry> datas}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.routeTable.value,
          method: 'POST',
          extra: <String, dynamic>{
            'success': true,
            'datas': datas.map((entry) {
              return entry.toJson();
            }).toList(),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.routeTable.value,
    );
  }

  Future<HttpResponse<NetworkSetMode?>> getNetworkSetMode() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.networkSetMode.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.networkSetMode.value,
      parse.networkSetModeResponse,
    );
  }

  Future<HttpError?> setAutoDial({required String dialMode}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.autoDial.value,
          method: 'POST',
          extra: <String, dynamic>{'dialMode': dialMode},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.autoDial.value,
    );
  }

  Future<HttpError?> setFlightMode({
    String? flightMode,
    String? lteCA,
    String? nrCA,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.flightMode.value,
          method: 'POST',
          extra: <String, dynamic>{
            'flightMode': ?flightMode,
            'lteCA': ?lteCA,
            'nrCA': ?nrCA,
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.flightMode.value,
    );
  }

  Future<HttpResponse<TrafficLimit?>> getTrafficLimit() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.trafficLimit.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.trafficLimit.value,
      parse.trafficLimitResponse,
    );
  }

  Future<HttpError?> setTrafficLimit({required TrafficLimit data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.trafficLimit.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.trafficLimit.value,
    );
  }

  Future<HttpResponse<BroadbandConfig?>> getBroadbandConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.broadbandConfig.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.broadbandConfig.value,
      parse.broadbandConfigResponse,
    );
  }

  Future<HttpError?> setBroadbandConfig({required BroadbandConfig data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.broadbandConfig.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.broadbandConfig.value,
    );
  }

  Future<HttpResponse<MultiWanConfig?>> getMultiWanConfig() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.multiWanConfig.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.multiWanConfig.value,
      parse.multiWanConfigResponse,
    );
  }

  Future<HttpError?> setMultiWanConfig({required MultiWanConfig data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.multiWanConfig.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.multiWanConfig.value,
    );
  }

  Future<HttpResponse<NetworkModeSwitch?>> getNetworkModeSwitch() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.networkModeSwitch.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.networkModeSwitch.value,
      parse.networkModeSwitchResponse,
    );
  }

  Future<HttpError?> setNetworkModeSwitch({
    required NetworkModeSwitch data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.networkModeSwitch.value,
          method: 'POST',
          // Panel-exact 277 payload; app-only ipPassSwitch and
          // wanLinkDetectSwitch are not part of this save.
          extra: <String, dynamic>{
            'networkMode': data.networkMode ?? '',
            'priorityStrategy': data.priorityStrategy ?? '',
            'wanRouter': data.wanRouter ?? '',
            'wanRouter1': data.wanRouter1 ?? '',
            'wanRouter2': data.wanRouter2 ?? '',
            'wanRouter3': data.wanRouter3 ?? '',
            'apnRouter0': data.apnRouter0 ?? '',
            'apnRouter1': data.apnRouter1 ?? '',
            'apnRouter2': data.apnRouter2 ?? '',
            'apnRouter3': data.apnRouter3 ?? '',
            'wifi2Router': data.wifi2Router ?? '',
            'wifi5Router': data.wifi5Router ?? '',
            'wifiMode2': data.wifiMode2 ?? '',
            'wifiMode5': data.wifiMode5 ?? '',
            'lanMark': data.lanMark ?? '',
            'apnNum': data.apnNum ?? '',
            'wanNum': data.wanNum ?? '',
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.networkModeSwitch.value,
    );
  }

  Future<HttpResponse<WanLinkDetect?>> getWanLinkDetect() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wanLinkDetect.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wanLinkDetect.value,
      parse.wanLinkDetectResponse,
    );
  }

  Future<HttpError?> setWanLinkDetect({required WanLinkDetect data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wanLinkDetect.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wanLinkDetect.value,
    );
  }

  Future<HttpResponse<DhcpClientList?>> getDhcpClients() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.dhcpClientInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.dhcpClientInfo.value,
      parse.dhcpClientListResponse,
    );
  }

  Future<HttpResponse<GlobalStatus?>> getGlobalStatus() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.globalStatus.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.globalStatus.value,
      parse.globalStatusResponse,
    );
  }

  Future<HttpResponse<MultiWanInfo?>> getMultiWanInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.multiWanInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.multiWanInfo.value,
      parse.multiWanInfoResponse,
    );
  }

  Future<HttpResponse<MultiWiredWanInfo?>> getMultiWiredWanInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.multiWiredWanInfo.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.multiWiredWanInfo.value,
      parse.multiWiredWanInfoResponse,
    );
  }

  Future<HttpResponse<ArpAging?>> getArpAging() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.arpAging.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.arpAging.value,
      parse.arpAgingResponse,
    );
  }

  Future<HttpError?> setArpAging({required String arpTime}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.arpAging.value,
          method: 'POST',
          extra: <String, dynamic>{'arpTime': arpTime},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.arpAging.value,
    );
  }

  Future<HttpError?> rescanNetwork() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.rescanNetwork.value, method: 'POST'),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.rescanNetwork.value,
    );
  }

  Future<HttpError?> setSfpIpaSwitch({required String value}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sfpIpa.value,
          method: 'POST',
          extra: <String, dynamic>{'sfpIpaSwitch': value},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.sfpIpa.value);
  }

  Future<HttpResponse<WlanWanMode?>> getWanWlanMode() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.wanWlanMode.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.wanWlanMode.value,
      parse.wlanWanModeResponse,
    );
  }

  Future<HttpError?> setWanWlanMode({required WlanWanMode data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.wanWlanMode.value,
          method: 'POST',
          extra: data.toJson(),
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.wanWlanMode.value,
    );
  }

  Future<HttpResponse<NetworkSignal?>> getNetworkSignal() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.networkSignal.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.networkSignal.value,
      parse.networkSignalResponse,
    );
  }
}
