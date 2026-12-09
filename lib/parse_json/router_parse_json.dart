import 'package:zlt_x28/models/login_result.dart';
import 'package:zlt_x28/models/next_login_response.dart';
import 'package:zlt_x28/models/logout_response.dart';
import 'package:zlt_x28/models/sys_status_response.dart';
import 'package:zlt_x28/models/sys_info_response.dart';
import 'package:zlt_x28/models/device_info_response.dart';
import 'package:zlt_x28/models/device_version_response.dart';
import 'package:zlt_x28/models/wan_info_response.dart';
import 'package:zlt_x28/models/lan_info_response.dart';
import 'package:zlt_x28/models/lte_status_response.dart';
import 'package:zlt_x28/models/wifi_info_response.dart';
import 'package:zlt_x28/models/wireless_config_response.dart';
import 'package:zlt_x28/models/apn_config_response.dart';
import 'package:zlt_x28/models/data_switch_response.dart';
import 'package:zlt_x28/models/data_roaming_response.dart';
import 'package:zlt_x28/models/connect_network_response.dart';
import 'package:zlt_x28/models/disconnect_network_response.dart';
import 'package:zlt_x28/models/sms_info_response.dart';
import 'package:zlt_x28/models/sms_list_response.dart';
import 'package:zlt_x28/models/send_sms_response.dart';
import 'package:zlt_x28/models/send_ussd_response.dart';
import 'package:zlt_x28/models/reboot_device_response.dart';
import 'package:zlt_x28/models/custom_command_response.dart';

import 'package:zlt_x28/models/network_mode_response.dart';
import 'package:zlt_x28/models/band_lock_response.dart';
import 'package:zlt_x28/models/cell_lock_response.dart';
import 'package:zlt_x28/models/neighbor_cell_response.dart';
import 'package:zlt_x28/models/at_command_response.dart';
import 'package:zlt_x28/models/operator_select_response.dart';
import 'package:zlt_x28/models/network_signal_response.dart';
import 'package:zlt_x28/models/dhcp_config_response.dart';
import 'package:zlt_x28/models/static_lease_response.dart';
import 'package:zlt_x28/models/ip_mac_binding_response.dart';
import 'package:zlt_x28/models/apply_filter_response.dart';
import 'package:zlt_x28/models/multi_dhcp_response.dart';
import 'package:zlt_x28/models/vlan_config_response.dart';
import 'package:zlt_x28/models/route_table_response.dart';
import 'package:zlt_x28/models/network_set_mode_response.dart';
import 'package:zlt_x28/models/auto_dial_response.dart';
import 'package:zlt_x28/models/flight_mode_response.dart';
import 'package:zlt_x28/models/traffic_limit_response.dart';
import 'package:zlt_x28/models/broadband_config_response.dart';
import 'package:zlt_x28/models/multi_wan_config_response.dart';
import 'package:zlt_x28/models/network_mode_switch_response.dart';
import 'package:zlt_x28/models/wan_link_detect_response.dart';
import 'package:zlt_x28/models/wireless_5g_config_response.dart';
import 'package:zlt_x28/models/wireless_advance_response.dart';
import 'package:zlt_x28/models/wireless_5g_advance_response.dart';
import 'package:zlt_x28/models/wlan_5g_tpc_response.dart';
import 'package:zlt_x28/models/wps_config_response.dart';
import 'package:zlt_x28/models/wps_pin_response.dart';
import 'package:zlt_x28/models/open_random_pin_response.dart';
import 'package:zlt_x28/models/mac_filter_response.dart';
import 'package:zlt_x28/models/firewall_switch_response.dart';
import 'package:zlt_x28/models/dmz_response.dart';
import 'package:zlt_x28/models/remote_web_port_response.dart';
import 'package:zlt_x28/models/upnp_status_response.dart';
import 'package:zlt_x28/models/ddos_response.dart';
import 'package:zlt_x28/models/simple_access_response.dart';
import 'package:zlt_x28/models/parent_control_response.dart';
import 'package:zlt_x28/models/port_forward_response.dart';
import 'package:zlt_x28/models/system_port_response.dart';
import 'package:zlt_x28/models/ip_port_filter_response.dart';
import 'package:zlt_x28/models/firewall_mac_filter_response.dart';
import 'package:zlt_x28/models/port_filter_response.dart';
import 'package:zlt_x28/models/url_filter_response.dart';
import 'package:zlt_x28/models/default_filter_response.dart';
import 'package:zlt_x28/models/mac_default_filter_response.dart';
import 'package:zlt_x28/models/url_default_filter_response.dart';
import 'package:zlt_x28/models/speed_limit_response.dart';
import 'package:zlt_x28/models/game_traffic_response.dart';
import 'package:zlt_x28/models/sms_setting_response.dart';
import 'package:zlt_x28/models/phone_book_response.dart';
import 'package:zlt_x28/models/set_phone_book_response.dart';
import 'package:zlt_x28/models/delete_phone_book_response.dart';
import 'package:zlt_x28/models/plmn_scan_response.dart';
import 'package:zlt_x28/models/plmn_lock_response.dart';
import 'package:zlt_x28/models/sim_status_response.dart';
import 'package:zlt_x28/models/modem_pin_response.dart';
import 'package:zlt_x28/models/unlock_sim_response.dart';
import 'package:zlt_x28/models/rescan_network_response.dart';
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

import 'dart:convert';

class RouterParseJson {
  Map<String, dynamic>? rawMap(String body) {
    final trimmed = body.trim();
    if (trimmed.isEmpty) return null;
    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      return <String, dynamic>{'value': decoded};
    } catch (_) {
      final start = trimmed.indexOf('{');
      final end = trimmed.lastIndexOf('}');
      if (start >= 0 && end > start) {
        try {
          final decoded = jsonDecode(trimmed.substring(start, end + 1));
          if (decoded is Map<String, dynamic>) return decoded;
          if (decoded is Map) return Map<String, dynamic>.from(decoded);
        } catch (_) {}
      }
      return null;
    }
  }

  NextLoginResponse nextLoginResponse(Map<String, dynamic> json) {
    return NextLoginResponse.fromJson(json);
  }

  LoginResult loginResult(Map<String, dynamic> json) {
    return LoginResult.fromJson(json);
  }

  LogoutResponse logoutResponse(Map<String, dynamic> json) {
    return LogoutResponse.fromJson(json);
  }

  SysStatusResponse sysStatusResponse(Map<String, dynamic> json) {
    return SysStatusResponse.fromJson(json);
  }

  SysInfoResponse sysInfoResponse(Map<String, dynamic> json) {
    return SysInfoResponse.fromJson(json);
  }

  DeviceInfoResponse deviceInfoResponse(Map<String, dynamic> json) {
    return DeviceInfoResponse.fromJson(json);
  }

  DeviceVersionResponse deviceVersionResponse(Map<String, dynamic> json) {
    return DeviceVersionResponse.fromJson(json);
  }

  WanInfoResponse wanInfoResponse(Map<String, dynamic> json) {
    return WanInfoResponse.fromJson(json);
  }

  LanInfoResponse lanInfoResponse(Map<String, dynamic> json) {
    return LanInfoResponse.fromJson(json);
  }

  LteStatusResponse lteStatusResponse(Map<String, dynamic> json) {
    return LteStatusResponse.fromJson(json);
  }

  WifiInfoResponse wifiInfoResponse(Map<String, dynamic> json) {
    return WifiInfoResponse.fromJson(json);
  }

  WirelessConfigResponse wirelessConfigResponse(Map<String, dynamic> json) {
    return WirelessConfigResponse.fromJson(json);
  }

  ApnConfigResponse apnConfigResponse(Map<String, dynamic> json) {
    return ApnConfigResponse.fromJson(json);
  }

  DataSwitchResponse dataSwitchResponse(Map<String, dynamic> json) {
    return DataSwitchResponse.fromJson(json);
  }

  DataRoamingResponse dataRoamingResponse(Map<String, dynamic> json) {
    return DataRoamingResponse.fromJson(json);
  }

  ConnectNetworkResponse connectNetworkResponse(Map<String, dynamic> json) {
    return ConnectNetworkResponse.fromJson(json);
  }

  DisconnectNetworkResponse disconnectNetworkResponse(
    Map<String, dynamic> json,
  ) {
    return DisconnectNetworkResponse.fromJson(json);
  }

  SmsInfoResponse smsInfoResponse(Map<String, dynamic> json) {
    return SmsInfoResponse.fromJson(json);
  }

  SmsListResponse smsListResponse(Map<String, dynamic> json) {
    return SmsListResponse.fromJson(json, entries: _smsEntries(json));
  }

  String _decodeSmsToken(String token) {
    var value = token.trim();
    if (value.isEmpty) {
      return '';
    }
    final remainder = value.length % 4;
    if (remainder != 0) {
      value = value.padRight(value.length + (4 - remainder), '=');
    }
    try {
      return utf8.decode(base64Decode(value), allowMalformed: true);
    } catch (_) {
      return token;
    }
  }

  SmsEntry? _smsEntryFromToken(String token) {
    final decoded = _decodeSmsToken(token);
    if (decoded.trim().isEmpty) {
      return null;
    }
    final parts = decoded.split(' ');
    if (parts.length < 3) {
      return null;
    }
    var text = '';
    if (parts.length > 5) {
      text = parts.sublist(5).join(' ');
    }
    return SmsEntry(
      index: parts[0],
      flag: parts[1],
      phoneNumber: parts[2].replaceAll(r'$', ' '),
      date: parts.length > 3 ? parts[3] : '',
      time: parts.length > 4 ? parts[4] : '',
      text: text,
    );
  }

  List<SmsEntry> _smsEntries(Map<String, dynamic> json) {
    final entries = <SmsEntry>[];
    final rawList = json['sms_list'];
    if (rawList is String) {
      if (rawList.trim().isEmpty) {
        return entries;
      }
      for (final token in rawList.split(',')) {
        if (token.trim().isEmpty) {
          continue;
        }
        final entry = _smsEntryFromToken(token);
        if (entry != null) {
          entries.add(entry);
        }
      }
      return entries;
    }
    if (rawList is List) {
      for (final item in rawList) {
        if (item is String) {
          final entry = _smsEntryFromToken(item);
          if (entry != null) {
            entries.add(entry);
          }
        } else if (item is Map) {
          final map = Map<String, dynamic>.from(item);
          entries.add(
            SmsEntry(
              index: map['index']?.toString() ?? '',
              flag: map['flag']?.toString() ?? '',
              phoneNumber: (map['phone_number']?.toString() ?? '').replaceAll(
                r'$',
                ' ',
              ),
              date: map['date']?.toString() ?? '',
              time: map['time']?.toString() ?? '',
              text: map['text']?.toString() ?? '',
            ),
          );
        }
      }
    }
    return entries;
  }

  SendSmsResponse sendSmsResponse(Map<String, dynamic> json) {
    return SendSmsResponse.fromJson(json);
  }

  SendUssdResponse sendUssdResponse(Map<String, dynamic> json) {
    return SendUssdResponse.fromJson(json);
  }

  RebootDeviceResponse rebootDeviceResponse(Map<String, dynamic> json) {
    return RebootDeviceResponse.fromJson(json);
  }

  CustomCommandResponse customCommandResponse(Map<String, dynamic> json) {
    return CustomCommandResponse.fromJson(json);
  }

  NetworkModeResponse networkModeResponse(Map<String, dynamic> json) {
    return NetworkModeResponse.fromJson(json);
  }

  BandLockResponse bandLockResponse(Map<String, dynamic> json) {
    return BandLockResponse.fromJson(json);
  }

  CellLockResponse cellLockResponse(Map<String, dynamic> json) {
    return CellLockResponse.fromJson(json);
  }

  NeighborCellResponse neighborCellResponse(Map<String, dynamic> json) {
    return NeighborCellResponse.fromJson(json);
  }

  AtCommandResponse atCommandResponse(Map<String, dynamic> json) {
    return AtCommandResponse.fromJson(json);
  }

  OperatorSelectResponse operatorSelectResponse(Map<String, dynamic> json) {
    return OperatorSelectResponse.fromJson(json);
  }

  NetworkSignalResponse networkSignalResponse(Map<String, dynamic> json) {
    return NetworkSignalResponse.fromJson(json);
  }

  DhcpConfigResponse dhcpConfigResponse(Map<String, dynamic> json) {
    return DhcpConfigResponse.fromJson(json);
  }

  StaticLeaseResponse staticLeaseResponse(Map<String, dynamic> json) {
    return StaticLeaseResponse.fromJson(json);
  }

  IpMacBindingResponse ipMacBindingResponse(Map<String, dynamic> json) {
    return IpMacBindingResponse.fromJson(json);
  }

  ApplyFilterResponse applyFilterResponse(Map<String, dynamic> json) {
    return ApplyFilterResponse.fromJson(json);
  }

  MultiDhcpResponse multiDhcpResponse(Map<String, dynamic> json) {
    return MultiDhcpResponse.fromJson(json);
  }

  VlanConfigResponse vlanConfigResponse(Map<String, dynamic> json) {
    return VlanConfigResponse.fromJson(json);
  }

  RouteTableResponse routeTableResponse(Map<String, dynamic> json) {
    return RouteTableResponse.fromJson(json);
  }

  NetworkSetModeResponse networkSetModeResponse(Map<String, dynamic> json) {
    return NetworkSetModeResponse.fromJson(json);
  }

  AutoDialResponse autoDialResponse(Map<String, dynamic> json) {
    return AutoDialResponse.fromJson(json);
  }

  FlightModeResponse flightModeResponse(Map<String, dynamic> json) {
    return FlightModeResponse.fromJson(json);
  }

  TrafficLimitResponse trafficLimitResponse(Map<String, dynamic> json) {
    return TrafficLimitResponse.fromJson(json);
  }

  BroadbandConfigResponse broadbandConfigResponse(Map<String, dynamic> json) {
    return BroadbandConfigResponse.fromJson(json);
  }

  MultiWanConfigResponse multiWanConfigResponse(Map<String, dynamic> json) {
    return MultiWanConfigResponse.fromJson(json);
  }

  NetworkModeSwitchResponse networkModeSwitchResponse(
    Map<String, dynamic> json,
  ) {
    return NetworkModeSwitchResponse.fromJson(json);
  }

  WanLinkDetectResponse wanLinkDetectResponse(Map<String, dynamic> json) {
    return WanLinkDetectResponse.fromJson(json);
  }

  Wireless5gConfigResponse wireless5gConfigResponse(Map<String, dynamic> json) {
    return Wireless5gConfigResponse.fromJson(json);
  }

  WirelessAdvanceResponse wirelessAdvanceResponse(Map<String, dynamic> json) {
    return WirelessAdvanceResponse.fromJson(json);
  }

  Wireless5gAdvanceResponse wireless5gAdvanceResponse(
    Map<String, dynamic> json,
  ) {
    return Wireless5gAdvanceResponse.fromJson(json);
  }

  Wlan5gTpcResponse wlan5gTpcResponse(Map<String, dynamic> json) {
    return Wlan5gTpcResponse.fromJson(json);
  }

  WpsConfigResponse wpsConfigResponse(Map<String, dynamic> json) {
    return WpsConfigResponse.fromJson(json);
  }

  WpsPinResponse wpsPinResponse(Map<String, dynamic> json) {
    return WpsPinResponse.fromJson(json);
  }

  OpenRandomPinResponse openRandomPinResponse(Map<String, dynamic> json) {
    return OpenRandomPinResponse.fromJson(json);
  }

  MacFilterResponse macFilterResponse(Map<String, dynamic> json) {
    return MacFilterResponse.fromJson(json);
  }

  FirewallSwitchResponse firewallSwitchResponse(Map<String, dynamic> json) {
    return FirewallSwitchResponse.fromJson(json);
  }

  DmzResponse dmzResponse(Map<String, dynamic> json) {
    return DmzResponse.fromJson(json);
  }

  RemoteWebPortResponse remoteWebPortResponse(Map<String, dynamic> json) {
    return RemoteWebPortResponse.fromJson(json);
  }

  UpnpStatusResponse upnpStatusResponse(Map<String, dynamic> json) {
    return UpnpStatusResponse.fromJson(json);
  }

  DdosResponse ddosResponse(Map<String, dynamic> json) {
    return DdosResponse.fromJson(json);
  }

  SimpleAccessResponse simpleAccessResponse(Map<String, dynamic> json) {
    return SimpleAccessResponse.fromJson(json);
  }

  ParentControlResponse parentControlResponse(Map<String, dynamic> json) {
    return ParentControlResponse.fromJson(json);
  }

  PortForwardResponse portForwardResponse(Map<String, dynamic> json) {
    return PortForwardResponse.fromJson(json);
  }

  SystemPortResponse systemPortResponse(Map<String, dynamic> json) {
    return SystemPortResponse.fromJson(json);
  }

  IpPortFilterResponse ipPortFilterResponse(Map<String, dynamic> json) {
    return IpPortFilterResponse.fromJson(json);
  }

  FirewallMacFilterResponse firewallMacFilterResponse(
    Map<String, dynamic> json,
  ) {
    return FirewallMacFilterResponse.fromJson(json);
  }

  PortFilterResponse portFilterResponse(Map<String, dynamic> json) {
    return PortFilterResponse.fromJson(json);
  }

  UrlFilterResponse urlFilterResponse(Map<String, dynamic> json) {
    return UrlFilterResponse.fromJson(json);
  }

  DefaultFilterResponse defaultFilterResponse(Map<String, dynamic> json) {
    return DefaultFilterResponse.fromJson(json);
  }

  MacDefaultFilterResponse macDefaultFilterResponse(Map<String, dynamic> json) {
    return MacDefaultFilterResponse.fromJson(json);
  }

  UrlDefaultFilterResponse urlDefaultFilterResponse(Map<String, dynamic> json) {
    return UrlDefaultFilterResponse.fromJson(json);
  }

  SpeedLimitResponse speedLimitResponse(Map<String, dynamic> json) {
    return SpeedLimitResponse.fromJson(json);
  }

  GameTrafficResponse gameTrafficResponse(Map<String, dynamic> json) {
    return GameTrafficResponse.fromJson(json);
  }

  SmsSettingResponse smsSettingResponse(Map<String, dynamic> json) {
    return SmsSettingResponse.fromJson(json);
  }

  PhoneBookResponse phoneBookResponse(Map<String, dynamic> json) {
    return PhoneBookResponse.fromJson(json);
  }

  SetPhoneBookResponse setPhoneBookResponse(Map<String, dynamic> json) {
    return SetPhoneBookResponse.fromJson(json);
  }

  DeletePhoneBookResponse deletePhoneBookResponse(Map<String, dynamic> json) {
    return DeletePhoneBookResponse.fromJson(json);
  }

  PlmnScanResponse plmnScanResponse(Map<String, dynamic> json) {
    final entries = <PlmnEntry>[];
    final rawList = json['sccan_plmn_list']?.toString() ?? '';
    if (rawList.isNotEmpty) {
      for (final token in rawList.split('|')) {
        if (token.trim().isEmpty) {
          continue;
        }
        final parts = token.split(',');
        if (parts.length < 2) {
          continue;
        }
        entries.add(
          PlmnEntry(
            status: parts.isNotEmpty ? parts[0].trim() : '',
            name: parts.length > 1 ? parts[1].trim() : '',
            field2: parts.length > 2 ? parts[2].trim() : '',
            plmn: parts.length > 3 ? parts[3].trim() : '',
            act: parts.length > 4 ? parts[4].trim() : '',
          ),
        );
      }
    }
    return PlmnScanResponse.fromJson(json, entries: entries);
  }

  PlmnLockResponse plmnLockResponse(Map<String, dynamic> json) {
    return PlmnLockResponse.fromJson(json);
  }

  SimStatusResponse simStatusResponse(Map<String, dynamic> json) {
    return SimStatusResponse.fromJson(json);
  }

  ModemPinResponse modemPinResponse(Map<String, dynamic> json) {
    return ModemPinResponse.fromJson(json);
  }

  UnlockSimResponse unlockSimResponse(Map<String, dynamic> json) {
    return UnlockSimResponse.fromJson(json);
  }

  RescanNetworkResponse rescanNetworkResponse(Map<String, dynamic> json) {
    return RescanNetworkResponse.fromJson(json);
  }

  DisplaySolutionResponse displaySolutionResponse(Map<String, dynamic> json) {
    return DisplaySolutionResponse.fromJson(json);
  }

  UeConfigResponse ueConfigResponse(Map<String, dynamic> json) {
    return UeConfigResponse.fromJson(json);
  }

  RsrpThresholdResponse rsrpThresholdResponse(Map<String, dynamic> json) {
    return RsrpThresholdResponse.fromJson(json);
  }

  WarmControlResponse warmControlResponse(Map<String, dynamic> json) {
    return WarmControlResponse.fromJson(json);
  }

  SleepSettingsResponse sleepSettingsResponse(Map<String, dynamic> json) {
    return SleepSettingsResponse.fromJson(json);
  }

  SnmpResponse snmpResponse(Map<String, dynamic> json) {
    return SnmpResponse.fromJson(json);
  }

  Tr069Response tr069Response(Map<String, dynamic> json) {
    return Tr069Response.fromJson(json);
  }

  Tr369Response tr369Response(Map<String, dynamic> json) {
    return Tr369Response.fromJson(json);
  }

  PortalResponse portalResponse(Map<String, dynamic> json) {
    return PortalResponse.fromJson(json);
  }

  OneNetResponse oneNetResponse(Map<String, dynamic> json) {
    return OneNetResponse.fromJson(json);
  }

  DmPlatformResponse dmPlatformResponse(Map<String, dynamic> json) {
    return DmPlatformResponse.fromJson(json);
  }

  TelecomDmResponse telecomDmResponse(Map<String, dynamic> json) {
    return TelecomDmResponse.fromJson(json);
  }

  LinkDmResponse linkDmResponse(Map<String, dynamic> json) {
    return LinkDmResponse.fromJson(json);
  }

  MqttSettingsResponse mqttSettingsResponse(Map<String, dynamic> json) {
    return MqttSettingsResponse.fromJson(json);
  }

  IpPassthroughResponse ipPassthroughResponse(Map<String, dynamic> json) {
    return IpPassthroughResponse.fromJson(json);
  }

  MultiIpPassthroughResponse multiIpPassthroughResponse(
    Map<String, dynamic> json,
  ) {
    return MultiIpPassthroughResponse.fromJson(json);
  }

  DdnsResponse ddnsResponse(Map<String, dynamic> json) {
    return DdnsResponse.fromJson(json);
  }

  SipAlgResponse sipAlgResponse(Map<String, dynamic> json) {
    return SipAlgResponse.fromJson(json);
  }

  PciLockResponse pciLockResponse(Map<String, dynamic> json) {
    return PciLockResponse.fromJson(json);
  }

  PciScanResponse pciScanResponse(Map<String, dynamic> json) {
    return PciScanResponse.fromJson(json);
  }

  AntennaStatusResponse antennaStatusResponse(Map<String, dynamic> json) {
    return AntennaStatusResponse.fromJson(json);
  }

  VpnGenericResponse vpnGenericResponse(Map<String, dynamic> json) {
    return VpnGenericResponse.fromJson(json);
  }

  L2tpv3Response l2tpv3Response(Map<String, dynamic> json) {
    return L2tpv3Response.fromJson(json);
  }

  GreResponse greResponse(Map<String, dynamic> json) {
    return GreResponse.fromJson(json);
  }

  IpsecResponse ipsecResponse(Map<String, dynamic> json) {
    return IpsecResponse.fromJson(json);
  }

  IpsecStatusResponse ipsecStatusResponse(Map<String, dynamic> json) {
    return IpsecStatusResponse.fromJson(json);
  }

  VxlanResponse vxlanResponse(Map<String, dynamic> json) {
    return VxlanResponse.fromJson(json);
  }

  VoiceAdvanceResponse voiceAdvanceResponse(Map<String, dynamic> json) {
    return VoiceAdvanceResponse.fromJson(json);
  }

  VoiceBasicResponse voiceBasicResponse(Map<String, dynamic> json) {
    return VoiceBasicResponse.fromJson(json);
  }

  VoipAdvanceResponse voipAdvanceResponse(Map<String, dynamic> json) {
    return VoipAdvanceResponse.fromJson(json);
  }
}
