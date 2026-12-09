import 'package:zlt_x28/models/login_result.dart';
import 'package:zlt_x28/models/next_login.dart';
import 'package:zlt_x28/models/reset_login_time.dart';
import 'package:zlt_x28/models/logout.dart';
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/models/sys_info.dart';
import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/device_version.dart';
import 'package:zlt_x28/models/wan_info.dart';
import 'package:zlt_x28/models/lan_info.dart';
import 'package:zlt_x28/models/lte_status.dart';
import 'package:zlt_x28/models/wifi_info.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/models/apn_config.dart';
import 'package:zlt_x28/models/data_switch.dart';
import 'package:zlt_x28/models/data_roaming.dart';
import 'package:zlt_x28/models/connect_network.dart';
import 'package:zlt_x28/models/disconnect_network.dart';
import 'package:zlt_x28/models/sms_info.dart';
import 'package:zlt_x28/models/sms_list.dart';
import 'package:zlt_x28/models/send_sms.dart';
import 'package:zlt_x28/models/send_ussd.dart';
import 'package:zlt_x28/models/reboot_device.dart';
import 'package:zlt_x28/models/custom_command.dart';

import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/at_command.dart';
import 'package:zlt_x28/models/operator_select.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/dhcp_config.dart';
import 'package:zlt_x28/models/static_lease.dart';
import 'package:zlt_x28/models/ip_mac_binding.dart';
import 'package:zlt_x28/models/apply_filter.dart';
import 'package:zlt_x28/models/multi_dhcp.dart';
import 'package:zlt_x28/models/vlan_config.dart';
import 'package:zlt_x28/models/route_table.dart';
import 'package:zlt_x28/models/network_set_mode.dart';
import 'package:zlt_x28/models/auto_dial.dart';
import 'package:zlt_x28/models/flight_mode.dart';
import 'package:zlt_x28/models/traffic_limit.dart';
import 'package:zlt_x28/models/broadband_config.dart';
import 'package:zlt_x28/models/multi_wan_config.dart';
import 'package:zlt_x28/models/network_mode_switch.dart';
import 'package:zlt_x28/models/wan_link_detect.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';
import 'package:zlt_x28/models/wlan_5g_tpc.dart';
import 'package:zlt_x28/models/wps_config.dart';
import 'package:zlt_x28/models/wps_pin.dart';
import 'package:zlt_x28/models/open_random_pin.dart';
import 'package:zlt_x28/models/mac_filter.dart';
import 'package:zlt_x28/models/firewall_switch.dart';
import 'package:zlt_x28/models/dmz.dart';
import 'package:zlt_x28/models/remote_web_port.dart';
import 'package:zlt_x28/models/upnp_status.dart';
import 'package:zlt_x28/models/ddos.dart';
import 'package:zlt_x28/models/simple_access.dart';
import 'package:zlt_x28/models/parent_control.dart';
import 'package:zlt_x28/models/port_forward.dart';
import 'package:zlt_x28/models/system_port.dart';
import 'package:zlt_x28/models/ip_port_filter.dart';
import 'package:zlt_x28/models/firewall_mac_filter.dart';
import 'package:zlt_x28/models/port_filter.dart';
import 'package:zlt_x28/models/url_filter.dart';
import 'package:zlt_x28/models/default_filter.dart';
import 'package:zlt_x28/models/mac_default_filter.dart';
import 'package:zlt_x28/models/url_default_filter.dart';
import 'package:zlt_x28/models/speed_limit.dart';
import 'package:zlt_x28/models/game_traffic.dart';
import 'package:zlt_x28/models/sms_setting.dart';
import 'package:zlt_x28/models/phone_book.dart';
import 'package:zlt_x28/models/set_phone_book.dart';
import 'package:zlt_x28/models/delete_phone_book.dart';
import 'package:zlt_x28/models/plmn_scan.dart';
import 'package:zlt_x28/models/plmn_lock.dart';
import 'package:zlt_x28/models/sim_status.dart';
import 'package:zlt_x28/models/modem_pin.dart';
import 'package:zlt_x28/models/unlock_sim.dart';
import 'package:zlt_x28/models/rescan_network.dart';
import 'package:zlt_x28/models/display_solution.dart';
import 'package:zlt_x28/models/ue_config.dart';
import 'package:zlt_x28/models/rsrp_threshold.dart';
import 'package:zlt_x28/models/warm_control.dart';
import 'package:zlt_x28/models/sleep_settings.dart';
import 'package:zlt_x28/models/snmp.dart';
import 'package:zlt_x28/models/tr069.dart';
import 'package:zlt_x28/models/tr369.dart';
import 'package:zlt_x28/models/portal.dart';
import 'package:zlt_x28/models/onenet.dart';
import 'package:zlt_x28/models/dm_platform.dart';
import 'package:zlt_x28/models/telecom_dm.dart';
import 'package:zlt_x28/models/link_dm.dart';
import 'package:zlt_x28/models/mqtt_settings.dart';
import 'package:zlt_x28/models/ip_passthrough.dart';
import 'package:zlt_x28/models/multi_ip_passthrough.dart';
import 'package:zlt_x28/models/ddns.dart';
import 'package:zlt_x28/models/sip_alg.dart';
import 'package:zlt_x28/models/pci_lock.dart';
import 'package:zlt_x28/models/pci_scan.dart';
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
import 'package:zlt_x28/models/change_passwd.dart';
import 'package:zlt_x28/models/change_username.dart';
import 'package:zlt_x28/models/language_change.dart';
import 'package:zlt_x28/models/date_time_settings.dart';
import 'package:zlt_x28/models/sync_client_time.dart';
import 'package:zlt_x28/models/dst_settings.dart';
import 'package:zlt_x28/models/adb_switch.dart';
import 'package:zlt_x28/models/modem_log_switch.dart';
import 'package:zlt_x28/models/sys_service.dart';
import 'package:zlt_x28/models/ssh_settings.dart';
import 'package:zlt_x28/models/comm_log_backup.dart';
import 'package:zlt_x28/models/unormal_reboot.dart';
import 'package:zlt_x28/models/tr069_log_switch.dart';
import 'package:zlt_x28/models/restore_factory.dart';
import 'package:zlt_x28/models/sfp_ipa.dart';
import 'package:zlt_x28/models/lights_out.dart';
import 'package:zlt_x28/models/wifi_schedule.dart';
import 'package:zlt_x28/models/restart_timer.dart';
import 'package:zlt_x28/models/sys_log.dart';
import 'package:zlt_x28/models/log_info.dart';
import 'package:zlt_x28/models/network_tools.dart';
import 'package:zlt_x28/models/file_data.dart';
import 'package:zlt_x28/models/remote_capture.dart';
import 'package:zlt_x28/models/self_check.dart';
import 'package:zlt_x28/models/auto_upgrade.dart';
import 'package:zlt_x28/models/detection_version.dart';
import 'package:zlt_x28/models/fota.dart';
import 'package:zlt_x28/models/lte_calibration.dart';
import 'package:zlt_x28/models/nr_calibration.dart';
import 'package:zlt_x28/models/wcdma_calibration.dart';
import 'package:zlt_x28/models/endc_info.dart';
import 'package:zlt_x28/models/mount_info.dart';
import 'package:zlt_x28/models/multi_apn.dart';
import 'package:zlt_x28/models/apn_info_process.dart';
import 'package:zlt_x28/models/main_apn_move.dart';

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

  NextLogin nextLoginResponse(Map<String, dynamic> json) {
    return NextLogin.fromJson(json);
  }

  LoginResult loginResult(Map<String, dynamic> json) {
    return LoginResult.fromJson(json);
  }

  Logout logoutResponse(Map<String, dynamic> json) {
    return Logout.fromJson(json);
  }

  SysStatus sysStatusResponse(Map<String, dynamic> json) {
    return SysStatus.fromJson(json);
  }

  SysInfo sysInfoResponse(Map<String, dynamic> json) {
    return SysInfo.fromJson(json);
  }

  DeviceInfo deviceInfoResponse(Map<String, dynamic> json) {
    return DeviceInfo.fromJson(json);
  }

  DeviceVersion deviceVersionResponse(Map<String, dynamic> json) {
    return DeviceVersion.fromJson(json);
  }

  WanInfo wanInfoResponse(Map<String, dynamic> json) {
    return WanInfo.fromJson(json);
  }

  LanInfo lanInfoResponse(Map<String, dynamic> json) {
    return LanInfo.fromJson(json);
  }

  LteStatus lteStatusResponse(Map<String, dynamic> json) {
    return LteStatus.fromJson(json);
  }

  WifiInfo wifiInfoResponse(Map<String, dynamic> json) {
    return WifiInfo.fromJson(json);
  }

  WirelessConfig wirelessConfigResponse(Map<String, dynamic> json) {
    return WirelessConfig.fromJson(json);
  }

  ApnConfig apnConfigResponse(Map<String, dynamic> json) {
    return ApnConfig.fromJson(json);
  }

  DataSwitch dataSwitchResponse(Map<String, dynamic> json) {
    return DataSwitch.fromJson(json);
  }

  DataRoaming dataRoamingResponse(Map<String, dynamic> json) {
    return DataRoaming.fromJson(json);
  }

  ConnectNetwork connectNetworkResponse(Map<String, dynamic> json) {
    return ConnectNetwork.fromJson(json);
  }

  DisconnectNetwork disconnectNetworkResponse(Map<String, dynamic> json) {
    return DisconnectNetwork.fromJson(json);
  }

  SmsInfo smsInfoResponse(Map<String, dynamic> json) {
    return SmsInfo.fromJson(json);
  }

  SmsList smsListResponse(Map<String, dynamic> json) {
    return SmsList.fromJson(json, entries: _smsEntries(json));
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

  SendSms sendSmsResponse(Map<String, dynamic> json) {
    return SendSms.fromJson(json);
  }

  SendUssd sendUssdResponse(Map<String, dynamic> json) {
    return SendUssd.fromJson(json);
  }

  RebootDevice rebootDeviceResponse(Map<String, dynamic> json) {
    return RebootDevice.fromJson(json);
  }

  CustomCommand customCommandResponse(Map<String, dynamic> json) {
    return CustomCommand.fromJson(json);
  }

  NetworkMode networkModeResponse(Map<String, dynamic> json) {
    return NetworkMode.fromJson(json);
  }

  BandLock bandLockResponse(Map<String, dynamic> json) {
    return BandLock.fromJson(json);
  }

  CellLock cellLockResponse(Map<String, dynamic> json) {
    return CellLock.fromJson(json);
  }

  NeighborCell neighborCellResponse(Map<String, dynamic> json) {
    return NeighborCell.fromJson(json);
  }

  AtCommand atCommandResponse(Map<String, dynamic> json) {
    return AtCommand.fromJson(json);
  }

  OperatorSelect operatorSelectResponse(Map<String, dynamic> json) {
    return OperatorSelect.fromJson(json);
  }

  NetworkSignal networkSignalResponse(Map<String, dynamic> json) {
    return NetworkSignal.fromJson(json);
  }

  DhcpConfig dhcpConfigResponse(Map<String, dynamic> json) {
    return DhcpConfig.fromJson(json);
  }

  StaticLease staticLeaseResponse(Map<String, dynamic> json) {
    return StaticLease.fromJson(json);
  }

  IpMacBinding ipMacBindingResponse(Map<String, dynamic> json) {
    return IpMacBinding.fromJson(json);
  }

  ApplyFilter applyFilterResponse(Map<String, dynamic> json) {
    return ApplyFilter.fromJson(json);
  }

  MultiDhcp multiDhcpResponse(Map<String, dynamic> json) {
    return MultiDhcp.fromJson(json);
  }

  VlanConfig vlanConfigResponse(Map<String, dynamic> json) {
    return VlanConfig.fromJson(json);
  }

  RouteTable routeTableResponse(Map<String, dynamic> json) {
    return RouteTable.fromJson(json);
  }

  NetworkSetMode networkSetModeResponse(Map<String, dynamic> json) {
    return NetworkSetMode.fromJson(json);
  }

  AutoDial autoDialResponse(Map<String, dynamic> json) {
    return AutoDial.fromJson(json);
  }

  FlightMode flightModeResponse(Map<String, dynamic> json) {
    return FlightMode.fromJson(json);
  }

  TrafficLimit trafficLimitResponse(Map<String, dynamic> json) {
    return TrafficLimit.fromJson(json);
  }

  BroadbandConfig broadbandConfigResponse(Map<String, dynamic> json) {
    return BroadbandConfig.fromJson(json);
  }

  MultiWanConfig multiWanConfigResponse(Map<String, dynamic> json) {
    return MultiWanConfig.fromJson(json);
  }

  NetworkModeSwitch networkModeSwitchResponse(Map<String, dynamic> json) {
    return NetworkModeSwitch.fromJson(json);
  }

  WanLinkDetect wanLinkDetectResponse(Map<String, dynamic> json) {
    return WanLinkDetect.fromJson(json);
  }

  Wireless5gConfig wireless5gConfigResponse(Map<String, dynamic> json) {
    return Wireless5gConfig.fromJson(json);
  }

  WirelessAdvance wirelessAdvanceResponse(Map<String, dynamic> json) {
    return WirelessAdvance.fromJson(json);
  }

  Wireless5gAdvance wireless5gAdvanceResponse(Map<String, dynamic> json) {
    return Wireless5gAdvance.fromJson(json);
  }

  Wlan5gTpc wlan5gTpcResponse(Map<String, dynamic> json) {
    return Wlan5gTpc.fromJson(json);
  }

  WpsConfig wpsConfigResponse(Map<String, dynamic> json) {
    return WpsConfig.fromJson(json);
  }

  WpsPin wpsPinResponse(Map<String, dynamic> json) {
    return WpsPin.fromJson(json);
  }

  OpenRandomPin openRandomPinResponse(Map<String, dynamic> json) {
    return OpenRandomPin.fromJson(json);
  }

  MacFilter macFilterResponse(Map<String, dynamic> json) {
    return MacFilter.fromJson(json);
  }

  FirewallSwitch firewallSwitchResponse(Map<String, dynamic> json) {
    return FirewallSwitch.fromJson(json);
  }

  Dmz dmzResponse(Map<String, dynamic> json) {
    return Dmz.fromJson(json);
  }

  RemoteWebPort remoteWebPortResponse(Map<String, dynamic> json) {
    return RemoteWebPort.fromJson(json);
  }

  UpnpStatus upnpStatusResponse(Map<String, dynamic> json) {
    return UpnpStatus.fromJson(json);
  }

  Ddos ddosResponse(Map<String, dynamic> json) {
    return Ddos.fromJson(json);
  }

  SimpleAccess simpleAccessResponse(Map<String, dynamic> json) {
    return SimpleAccess.fromJson(json);
  }

  ParentControl parentControlResponse(Map<String, dynamic> json) {
    return ParentControl.fromJson(json);
  }

  PortForward portForwardResponse(Map<String, dynamic> json) {
    return PortForward.fromJson(json);
  }

  SystemPort systemPortResponse(Map<String, dynamic> json) {
    return SystemPort.fromJson(json);
  }

  IpPortFilter ipPortFilterResponse(Map<String, dynamic> json) {
    return IpPortFilter.fromJson(json);
  }

  FirewallMacFilter firewallMacFilterResponse(Map<String, dynamic> json) {
    return FirewallMacFilter.fromJson(json);
  }

  PortFilter portFilterResponse(Map<String, dynamic> json) {
    return PortFilter.fromJson(json);
  }

  UrlFilter urlFilterResponse(Map<String, dynamic> json) {
    return UrlFilter.fromJson(json);
  }

  DefaultFilter defaultFilterResponse(Map<String, dynamic> json) {
    return DefaultFilter.fromJson(json);
  }

  MacDefaultFilter macDefaultFilterResponse(Map<String, dynamic> json) {
    return MacDefaultFilter.fromJson(json);
  }

  UrlDefaultFilter urlDefaultFilterResponse(Map<String, dynamic> json) {
    return UrlDefaultFilter.fromJson(json);
  }

  SpeedLimit speedLimitResponse(Map<String, dynamic> json) {
    return SpeedLimit.fromJson(json);
  }

  GameTraffic gameTrafficResponse(Map<String, dynamic> json) {
    return GameTraffic.fromJson(json);
  }

  SmsSetting smsSettingResponse(Map<String, dynamic> json) {
    return SmsSetting.fromJson(json);
  }

  PhoneBook phoneBookResponse(Map<String, dynamic> json) {
    return PhoneBook.fromJson(json);
  }

  SetPhoneBook setPhoneBookResponse(Map<String, dynamic> json) {
    return SetPhoneBook.fromJson(json);
  }

  DeletePhoneBook deletePhoneBookResponse(Map<String, dynamic> json) {
    return DeletePhoneBook.fromJson(json);
  }

  PlmnScan plmnScanResponse(Map<String, dynamic> json) {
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
    return PlmnScan.fromJson(json, entries: entries);
  }

  PlmnLock plmnLockResponse(Map<String, dynamic> json) {
    return PlmnLock.fromJson(json);
  }

  SimStatus simStatusResponse(Map<String, dynamic> json) {
    return SimStatus.fromJson(json);
  }

  ModemPin modemPinResponse(Map<String, dynamic> json) {
    return ModemPin.fromJson(json);
  }

  UnlockSim unlockSimResponse(Map<String, dynamic> json) {
    return UnlockSim.fromJson(json);
  }

  RescanNetwork rescanNetworkResponse(Map<String, dynamic> json) {
    return RescanNetwork.fromJson(json);
  }

  DisplaySolution displaySolutionResponse(Map<String, dynamic> json) {
    return DisplaySolution.fromJson(json);
  }

  UeConfig ueConfigResponse(Map<String, dynamic> json) {
    return UeConfig.fromJson(json);
  }

  RsrpThreshold rsrpThresholdResponse(Map<String, dynamic> json) {
    return RsrpThreshold.fromJson(json);
  }

  WarmControl warmControlResponse(Map<String, dynamic> json) {
    return WarmControl.fromJson(json);
  }

  SleepSettings sleepSettingsResponse(Map<String, dynamic> json) {
    return SleepSettings.fromJson(json);
  }

  Snmp snmpResponse(Map<String, dynamic> json) {
    return Snmp.fromJson(json);
  }

  Tr069 tr069Response(Map<String, dynamic> json) {
    return Tr069.fromJson(json);
  }

  Tr369 tr369Response(Map<String, dynamic> json) {
    return Tr369.fromJson(json);
  }

  Portal portalResponse(Map<String, dynamic> json) {
    return Portal.fromJson(json);
  }

  OneNet oneNetResponse(Map<String, dynamic> json) {
    return OneNet.fromJson(json);
  }

  DmPlatform dmPlatformResponse(Map<String, dynamic> json) {
    return DmPlatform.fromJson(json);
  }

  TelecomDm telecomDmResponse(Map<String, dynamic> json) {
    return TelecomDm.fromJson(json);
  }

  LinkDm linkDmResponse(Map<String, dynamic> json) {
    return LinkDm.fromJson(json);
  }

  MqttSettings mqttSettingsResponse(Map<String, dynamic> json) {
    return MqttSettings.fromJson(json);
  }

  IpPassthrough ipPassthroughResponse(Map<String, dynamic> json) {
    return IpPassthrough.fromJson(json);
  }

  MultiIpPassthrough multiIpPassthroughResponse(Map<String, dynamic> json) {
    return MultiIpPassthrough.fromJson(json);
  }

  Ddns ddnsResponse(Map<String, dynamic> json) {
    return Ddns.fromJson(json);
  }

  SipAlg sipAlgResponse(Map<String, dynamic> json) {
    return SipAlg.fromJson(json);
  }

  PciLock pciLockResponse(Map<String, dynamic> json) {
    return PciLock.fromJson(json);
  }

  PciScan pciScanResponse(Map<String, dynamic> json) {
    return PciScan.fromJson(json);
  }

  AntennaStatus antennaStatusResponse(Map<String, dynamic> json) {
    return AntennaStatus.fromJson(json);
  }

  VpnGeneric vpnGenericResponse(Map<String, dynamic> json) {
    return VpnGeneric.fromJson(json);
  }

  L2tpv3 l2tpv3Response(Map<String, dynamic> json) {
    return L2tpv3.fromJson(json);
  }

  Gre greResponse(Map<String, dynamic> json) {
    return Gre.fromJson(json);
  }

  Ipsec ipsecResponse(Map<String, dynamic> json) {
    return Ipsec.fromJson(json);
  }

  IpsecStatus ipsecStatusResponse(Map<String, dynamic> json) {
    return IpsecStatus.fromJson(json);
  }

  Vxlan vxlanResponse(Map<String, dynamic> json) {
    return Vxlan.fromJson(json);
  }

  VoiceAdvance voiceAdvanceResponse(Map<String, dynamic> json) {
    return VoiceAdvance.fromJson(json);
  }

  VoiceBasic voiceBasicResponse(Map<String, dynamic> json) {
    return VoiceBasic.fromJson(json);
  }

  VoipAdvance voipAdvanceResponse(Map<String, dynamic> json) {
    return VoipAdvance.fromJson(json);
  }

  ChangePasswd changePasswdResponse(Map<String, dynamic> json) {
    return ChangePasswd.fromJson(json);
  }

  ChangeUsername changeUsernameResponse(Map<String, dynamic> json) {
    return ChangeUsername.fromJson(json);
  }

  LanguageChange languageChangeResponse(Map<String, dynamic> json) {
    return LanguageChange.fromJson(json);
  }

  DateTimeSettings dateTimeSettingsResponse(Map<String, dynamic> json) {
    return DateTimeSettings.fromJson(json);
  }

  SyncClientTime syncClientTimeResponse(Map<String, dynamic> json) {
    return SyncClientTime.fromJson(json);
  }

  DstSettings dstSettingsResponse(Map<String, dynamic> json) {
    return DstSettings.fromJson(json);
  }

  AdbSwitch adbSwitchResponse(Map<String, dynamic> json) {
    return AdbSwitch.fromJson(json);
  }

  ModemLogSwitch modemLogSwitchResponse(Map<String, dynamic> json) {
    return ModemLogSwitch.fromJson(json);
  }

  SysService sysServiceResponse(Map<String, dynamic> json) {
    return SysService.fromJson(json);
  }

  SshSettings sshSettingsResponse(Map<String, dynamic> json) {
    return SshSettings.fromJson(json);
  }

  CommLogBackup commLogBackupResponse(Map<String, dynamic> json) {
    return CommLogBackup.fromJson(json);
  }

  UnormalReboot unormalRebootResponse(Map<String, dynamic> json) {
    return UnormalReboot.fromJson(json);
  }

  Tr069LogSwitch tr069LogSwitchResponse(Map<String, dynamic> json) {
    return Tr069LogSwitch.fromJson(json);
  }

  RestoreFactory restoreFactoryResponse(Map<String, dynamic> json) {
    return RestoreFactory.fromJson(json);
  }

  SfpIpa sfpIpaResponse(Map<String, dynamic> json) {
    return SfpIpa.fromJson(json);
  }

  LightsOut lightsOutResponse(Map<String, dynamic> json) {
    return LightsOut.fromJson(json);
  }

  WifiSchedule wifiScheduleResponse(Map<String, dynamic> json) {
    return WifiSchedule.fromJson(json);
  }

  RestartTimer restartTimerResponse(Map<String, dynamic> json) {
    return RestartTimer.fromJson(json);
  }

  SysLog sysLogResponse(Map<String, dynamic> json) {
    return SysLog.fromJson(json);
  }

  LogInfo logInfoResponse(Map<String, dynamic> json) {
    return LogInfo.fromJson(json);
  }

  NetworkTools networkToolsResponse(Map<String, dynamic> json) {
    return NetworkTools.fromJson(json);
  }

  FileData fileDataResponse(Map<String, dynamic> json) {
    return FileData.fromJson(json);
  }

  RemoteCapture remoteCaptureResponse(Map<String, dynamic> json) {
    return RemoteCapture.fromJson(json);
  }

  SelfCheck selfCheckResponse(Map<String, dynamic> json) {
    return SelfCheck.fromJson(json);
  }

  AutoUpgrade autoUpgradeResponse(Map<String, dynamic> json) {
    return AutoUpgrade.fromJson(json);
  }

  DetectionVersion detectionVersionResponse(Map<String, dynamic> json) {
    return DetectionVersion.fromJson(json);
  }

  Fota fotaResponse(Map<String, dynamic> json) {
    return Fota.fromJson(json);
  }

  LteCalibration lteCalibrationResponse(Map<String, dynamic> json) {
    return LteCalibration.fromJson(json);
  }

  NrCalibration nrCalibrationResponse(Map<String, dynamic> json) {
    return NrCalibration.fromJson(json);
  }

  WcdmaCalibration wcdmaCalibrationResponse(Map<String, dynamic> json) {
    return WcdmaCalibration.fromJson(json);
  }

  EndcInfo endcInfoResponse(Map<String, dynamic> json) {
    return EndcInfo.fromJson(json);
  }

  MountInfo mountInfoResponse(Map<String, dynamic> json) {
    return MountInfo.fromJson(json);
  }

  MultiApn multiApnResponse(Map<String, dynamic> json) {
    return MultiApn.fromJson(json);
  }

  ApnInfoProcess apnInfoProcessResponse(Map<String, dynamic> json) {
    return ApnInfoProcess.fromJson(json);
  }

  MainApnMove mainApnMoveResponse(Map<String, dynamic> json) {
    return MainApnMove.fromJson(json);
  }

  ResetLoginTime resetLoginTimeResponse(Map<String, dynamic> json) {
    return ResetLoginTime.fromJson(json);
  }
}
