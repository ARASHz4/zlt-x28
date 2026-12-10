import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/apn_info_process.dart';
import 'package:zlt_x28/models/multi_apn.dart';
import 'package:zlt_x28/models/mount_info.dart';
import 'package:zlt_x28/models/endc_info.dart';
import 'package:zlt_x28/models/wcdma_calibration.dart';
import 'package:zlt_x28/models/nr_calibration.dart';
import 'package:zlt_x28/models/lte_calibration.dart';
import 'package:zlt_x28/models/fota.dart';
import 'package:zlt_x28/models/detection_version.dart';
import 'package:zlt_x28/models/auto_upgrade.dart';
import 'package:zlt_x28/models/self_check.dart';
import 'package:zlt_x28/models/remote_capture.dart';
import 'package:zlt_x28/models/log_info.dart';
import 'package:zlt_x28/models/restart_timer.dart';
import 'package:zlt_x28/models/wifi_schedule.dart';
import 'package:zlt_x28/models/lights_out.dart';
import 'package:zlt_x28/models/sfp_ipa.dart';
import 'package:zlt_x28/models/tr069_log_switch.dart';
import 'package:zlt_x28/models/unormal_reboot.dart';
import 'package:zlt_x28/models/comm_log_backup.dart';
import 'package:zlt_x28/models/ssh_settings.dart';
import 'package:zlt_x28/models/sys_service.dart';
import 'package:zlt_x28/models/modem_log_switch.dart';
import 'package:zlt_x28/models/adb_switch.dart';
import 'package:zlt_x28/models/dst_settings.dart';
import 'package:zlt_x28/models/date_time_settings.dart';
import 'package:zlt_x28/models/apn_config.dart';
import 'package:zlt_x28/models/data_roaming.dart';
import 'package:zlt_x28/models/data_switch.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/voip_advance.dart';
import 'package:zlt_x28/models/voice_basic.dart';
import 'package:zlt_x28/models/voice_advance.dart';
import 'package:zlt_x28/models/vxlan.dart';
import 'package:zlt_x28/models/ipsec_status.dart';
import 'package:zlt_x28/models/ipsec.dart';
import 'package:zlt_x28/models/gre.dart';
import 'package:zlt_x28/models/l2tpv3.dart';
import 'package:zlt_x28/models/vpn_generic.dart';
import 'package:zlt_x28/models/antenna_status.dart';
import 'package:zlt_x28/models/pci_lock.dart';
import 'package:zlt_x28/models/sip_alg.dart';
import 'package:zlt_x28/models/ddns.dart';
import 'package:zlt_x28/models/multi_ip_passthrough.dart';
import 'package:zlt_x28/models/ip_passthrough.dart';
import 'package:zlt_x28/models/mqtt.dart';
import 'package:zlt_x28/models/link_dm.dart';
import 'package:zlt_x28/models/telecom_dm.dart';
import 'package:zlt_x28/models/dm_platform.dart';
import 'package:zlt_x28/models/one_net.dart';
import 'package:zlt_x28/models/portal.dart';
import 'package:zlt_x28/models/tr369.dart';
import 'package:zlt_x28/models/tr069.dart';
import 'package:zlt_x28/models/snmp.dart';
import 'package:zlt_x28/models/sleep_settings.dart';
import 'package:zlt_x28/models/warm_control.dart';
import 'package:zlt_x28/models/rsrp_threshold.dart';
import 'package:zlt_x28/models/ue_config.dart';
import 'package:zlt_x28/models/display_solution.dart';
import 'package:zlt_x28/models/url_default_filter.dart';
import 'package:zlt_x28/models/mac_default_filter.dart';
import 'package:zlt_x28/models/default_filter.dart';
import 'package:zlt_x28/models/game_traffic.dart';
import 'package:zlt_x28/models/speed_limit.dart';
import 'package:zlt_x28/models/url_filter.dart';
import 'package:zlt_x28/models/firewall_mac_filter.dart';
import 'package:zlt_x28/models/ip_port_filter.dart';
import 'package:zlt_x28/models/port_filter.dart';
import 'package:zlt_x28/models/system_port.dart';
import 'package:zlt_x28/models/port_forward.dart';
import 'package:zlt_x28/models/parent_control.dart';
import 'package:zlt_x28/models/simple_access.dart';
import 'package:zlt_x28/models/ddos.dart';
import 'package:zlt_x28/models/upnp_status.dart';
import 'package:zlt_x28/models/remote_web_port.dart';
import 'package:zlt_x28/models/dmz.dart';
import 'package:zlt_x28/models/firewall_switch.dart';
import 'package:zlt_x28/models/phone_book.dart';
import 'package:zlt_x28/models/sms_setting.dart';
import 'package:zlt_x28/models/sms_info.dart';
import 'package:zlt_x28/models/unlock_sim.dart';
import 'package:zlt_x28/models/sim_status.dart';
import 'package:zlt_x28/models/plmn_lock.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/mac_filter_config.dart';
import 'package:zlt_x28/models/wps_config.dart';
import 'package:zlt_x28/models/wlan_5g_tpc.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/models/wifi_info.dart';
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
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/sys_info.dart';
import 'package:zlt_x28/models/device_version_info.dart';

import 'package:zlt_x28/models/login_result.dart';
import 'package:zlt_x28/models/next_login.dart';
import 'package:zlt_x28/models/reset_login_time.dart';
import 'package:zlt_x28/models/sms_list.dart';

import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/at_command.dart';
import 'package:zlt_x28/models/plmn_scan.dart';

import 'dart:convert';

class ParseJson {
  CommandResult? commandResult(Map<String, dynamic> json) {
    try {
      return CommandResult.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic>? rawMap(String body) {
    try {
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
    } catch (_) {
      return null;
    }
  }

  NextLogin? nextLoginResponse(Map<String, dynamic> json) {
    try {
      return NextLogin.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LoginResult? loginResult(Map<String, dynamic> json) {
    try {
      return LoginResult.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SmsList? smsListResponse(Map<String, dynamic> json) {
    try {
      return SmsList.fromJson(json, entries: _smsEntries(json));
    } catch (_) {
      return null;
    }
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

  NetworkMode? networkModeResponse(Map<String, dynamic> json) {
    try {
      return NetworkMode.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  BandLock? bandLockResponse(Map<String, dynamic> json) {
    try {
      return BandLock.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  CellLock? cellLockResponse(Map<String, dynamic> json) {
    try {
      return CellLock.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  NeighborCell? neighborCellResponse(Map<String, dynamic> json) {
    try {
      return NeighborCell.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  AtCommand? atCommandResponse(Map<String, dynamic> json) {
    try {
      return AtCommand.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  PlmnScan? plmnScanResponse(Map<String, dynamic> json) {
    try {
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
    } catch (_) {
      return null;
    }
  }

  ResetLoginTime? resetLoginTimeResponse(Map<String, dynamic> json) {
    try {
      return ResetLoginTime.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SysStatus? sysStatusResponse(Map<String, dynamic> json) {
    try {
      return SysStatus.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DeviceInfo? deviceInfoResponse(Map<String, dynamic> json) {
    try {
      return DeviceInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SysInfo? sysInfoResponse(Map<String, dynamic> json) {
    try {
      return SysInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DeviceVersionInfo? deviceVersionInfoResponse(Map<String, dynamic> json) {
    try {
      return DeviceVersionInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WanInfo? wanInfoResponse(Map<String, dynamic> json) {
    try {
      return WanInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LanInfo? lanInfoResponse(Map<String, dynamic> json) {
    try {
      return LanInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LteStatus? lteStatusResponse(Map<String, dynamic> json) {
    try {
      return LteStatus.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DhcpConfig? dhcpConfigResponse(Map<String, dynamic> json) {
    try {
      return DhcpConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  StaticLease? staticLeaseResponse(Map<String, dynamic> json) {
    try {
      return StaticLease.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  IpMacBinding? ipMacBindingResponse(Map<String, dynamic> json) {
    try {
      return IpMacBinding.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MultiDhcpConfig? multiDhcpConfigResponse(Map<String, dynamic> json) {
    try {
      return MultiDhcpConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  VlanConfig? vlanConfigResponse(Map<String, dynamic> json) {
    try {
      return VlanConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  RouteTable? routeTableResponse(Map<String, dynamic> json) {
    try {
      return RouteTable.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  NetworkSetMode? networkSetModeResponse(Map<String, dynamic> json) {
    try {
      return NetworkSetMode.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  TrafficLimit? trafficLimitResponse(Map<String, dynamic> json) {
    try {
      return TrafficLimit.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  BroadbandConfig? broadbandConfigResponse(Map<String, dynamic> json) {
    try {
      return BroadbandConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MultiWanConfig? multiWanConfigResponse(Map<String, dynamic> json) {
    try {
      return MultiWanConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  NetworkModeSwitch? networkModeSwitchResponse(Map<String, dynamic> json) {
    try {
      return NetworkModeSwitch.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WanLinkDetect? wanLinkDetectResponse(Map<String, dynamic> json) {
    try {
      return WanLinkDetect.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WifiInfo? wifiInfoResponse(Map<String, dynamic> json) {
    try {
      return WifiInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WirelessConfig? wirelessConfigResponse(Map<String, dynamic> json) {
    try {
      return WirelessConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Wireless5gConfig? wireless5gConfigResponse(Map<String, dynamic> json) {
    try {
      return Wireless5gConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WirelessAdvance? wirelessAdvanceResponse(Map<String, dynamic> json) {
    try {
      return WirelessAdvance.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Wireless5gAdvance? wireless5gAdvanceResponse(Map<String, dynamic> json) {
    try {
      return Wireless5gAdvance.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Wlan5gTpc? wlan5gTpcResponse(Map<String, dynamic> json) {
    try {
      return Wlan5gTpc.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WpsConfig? wpsConfigResponse(Map<String, dynamic> json) {
    try {
      return WpsConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MacFilterConfig? macFilterConfigResponse(Map<String, dynamic> json) {
    try {
      return MacFilterConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  NetworkSignal? networkSignalResponse(Map<String, dynamic> json) {
    try {
      return NetworkSignal.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  PlmnLock? plmnLockResponse(Map<String, dynamic> json) {
    try {
      return PlmnLock.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SimStatus? simStatusResponse(Map<String, dynamic> json) {
    try {
      return SimStatus.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  UnlockSim? unlockSimResponse(Map<String, dynamic> json) {
    try {
      return UnlockSim.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SmsInfo? smsInfoResponse(Map<String, dynamic> json) {
    try {
      return SmsInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SmsSetting? smsSettingResponse(Map<String, dynamic> json) {
    try {
      return SmsSetting.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  PhoneBook? phoneBookResponse(Map<String, dynamic> json) {
    try {
      return PhoneBook.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  FirewallSwitch? firewallSwitchResponse(Map<String, dynamic> json) {
    try {
      return FirewallSwitch.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Dmz? dmzResponse(Map<String, dynamic> json) {
    try {
      return Dmz.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  RemoteWebPort? remoteWebPortResponse(Map<String, dynamic> json) {
    try {
      return RemoteWebPort.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  UpnpStatus? upnpStatusResponse(Map<String, dynamic> json) {
    try {
      return UpnpStatus.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Ddos? ddosResponse(Map<String, dynamic> json) {
    try {
      return Ddos.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SimpleAccess? simpleAccessResponse(Map<String, dynamic> json) {
    try {
      return SimpleAccess.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  ParentControl? parentControlResponse(Map<String, dynamic> json) {
    try {
      return ParentControl.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  PortForward? portForwardResponse(Map<String, dynamic> json) {
    try {
      return PortForward.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SystemPort? systemPortResponse(Map<String, dynamic> json) {
    try {
      return SystemPort.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  IpPortFilter? ipPortFilterResponse(Map<String, dynamic> json) {
    try {
      return IpPortFilter.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  FirewallMacFilter? firewallMacFilterResponse(Map<String, dynamic> json) {
    try {
      return FirewallMacFilter.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  PortFilter? portFilterResponse(Map<String, dynamic> json) {
    try {
      return PortFilter.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  UrlFilter? urlFilterResponse(Map<String, dynamic> json) {
    try {
      return UrlFilter.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SpeedLimit? speedLimitResponse(Map<String, dynamic> json) {
    try {
      return SpeedLimit.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  GameTraffic? gameTrafficResponse(Map<String, dynamic> json) {
    try {
      return GameTraffic.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DefaultFilter? defaultFilterResponse(Map<String, dynamic> json) {
    try {
      return DefaultFilter.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MacDefaultFilter? macDefaultFilterResponse(Map<String, dynamic> json) {
    try {
      return MacDefaultFilter.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  UrlDefaultFilter? urlDefaultFilterResponse(Map<String, dynamic> json) {
    try {
      return UrlDefaultFilter.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DisplaySolution? displaySolutionResponse(Map<String, dynamic> json) {
    try {
      return DisplaySolution.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  UeConfig? ueConfigResponse(Map<String, dynamic> json) {
    try {
      return UeConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  RsrpThreshold? rsrpThresholdResponse(Map<String, dynamic> json) {
    try {
      return RsrpThreshold.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WarmControl? warmControlResponse(Map<String, dynamic> json) {
    try {
      return WarmControl.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SleepSettings? sleepSettingsResponse(Map<String, dynamic> json) {
    try {
      return SleepSettings.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Snmp? snmpResponse(Map<String, dynamic> json) {
    try {
      return Snmp.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Tr069? tr069Response(Map<String, dynamic> json) {
    try {
      return Tr069.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Tr369? tr369Response(Map<String, dynamic> json) {
    try {
      return Tr369.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Portal? portalResponse(Map<String, dynamic> json) {
    try {
      return Portal.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  OneNet? oneNetResponse(Map<String, dynamic> json) {
    try {
      return OneNet.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DmPlatform? dmPlatformResponse(Map<String, dynamic> json) {
    try {
      return DmPlatform.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  TelecomDm? telecomDmResponse(Map<String, dynamic> json) {
    try {
      return TelecomDm.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LinkDm? linkDmResponse(Map<String, dynamic> json) {
    try {
      return LinkDm.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MqttSettings? mqttSettingsResponse(Map<String, dynamic> json) {
    try {
      return MqttSettings.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  IpPassthrough? ipPassthroughResponse(Map<String, dynamic> json) {
    try {
      return IpPassthrough.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MultiIpPassthrough? multiIpPassthroughResponse(Map<String, dynamic> json) {
    try {
      return MultiIpPassthrough.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Ddns? ddnsResponse(Map<String, dynamic> json) {
    try {
      return Ddns.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SipAlg? sipAlgResponse(Map<String, dynamic> json) {
    try {
      return SipAlg.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  PciLock? pciLockResponse(Map<String, dynamic> json) {
    try {
      return PciLock.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  AntennaStatus? antennaStatusResponse(Map<String, dynamic> json) {
    try {
      return AntennaStatus.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  VpnGeneric? vpnGenericResponse(Map<String, dynamic> json) {
    try {
      return VpnGeneric.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  L2tpv3? l2tpv3Response(Map<String, dynamic> json) {
    try {
      return L2tpv3.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Gre? greResponse(Map<String, dynamic> json) {
    try {
      return Gre.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Ipsec? ipsecResponse(Map<String, dynamic> json) {
    try {
      return Ipsec.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  IpsecStatus? ipsecStatusResponse(Map<String, dynamic> json) {
    try {
      return IpsecStatus.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Vxlan? vxlanResponse(Map<String, dynamic> json) {
    try {
      return Vxlan.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  VoiceAdvance? voiceAdvanceResponse(Map<String, dynamic> json) {
    try {
      return VoiceAdvance.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  VoiceBasic? voiceBasicResponse(Map<String, dynamic> json) {
    try {
      return VoiceBasic.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  VoipAdvance? voipAdvanceResponse(Map<String, dynamic> json) {
    try {
      return VoipAdvance.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  PciScan? pciScanResponse(Map<String, dynamic> json) {
    try {
      return PciScan.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DataSwitch? dataSwitchResponse(Map<String, dynamic> json) {
    try {
      return DataSwitch.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DataRoaming? dataRoamingResponse(Map<String, dynamic> json) {
    try {
      return DataRoaming.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  ApnConfig? apnConfigResponse(Map<String, dynamic> json) {
    try {
      return ApnConfig.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DateTimeSettings? dateTimeSettingsResponse(Map<String, dynamic> json) {
    try {
      return DateTimeSettings.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DstSettings? dstSettingsResponse(Map<String, dynamic> json) {
    try {
      return DstSettings.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  AdbSwitch? adbSwitchResponse(Map<String, dynamic> json) {
    try {
      return AdbSwitch.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  ModemLogSwitch? modemLogSwitchResponse(Map<String, dynamic> json) {
    try {
      return ModemLogSwitch.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SysService? sysServiceResponse(Map<String, dynamic> json) {
    try {
      return SysService.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SshSettings? sshSettingsResponse(Map<String, dynamic> json) {
    try {
      return SshSettings.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  CommLogBackup? commLogBackupResponse(Map<String, dynamic> json) {
    try {
      return CommLogBackup.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  UnormalReboot? unormalRebootResponse(Map<String, dynamic> json) {
    try {
      return UnormalReboot.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Tr069LogSwitch? tr069LogSwitchResponse(Map<String, dynamic> json) {
    try {
      return Tr069LogSwitch.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SfpIpa? sfpIpaResponse(Map<String, dynamic> json) {
    try {
      return SfpIpa.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LightsOut? lightsOutResponse(Map<String, dynamic> json) {
    try {
      return LightsOut.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WifiSchedule? wifiScheduleResponse(Map<String, dynamic> json) {
    try {
      return WifiSchedule.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  RestartTimer? restartTimerResponse(Map<String, dynamic> json) {
    try {
      return RestartTimer.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LogInfo? logInfoResponse(Map<String, dynamic> json) {
    try {
      return LogInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  RemoteCapture? remoteCaptureResponse(Map<String, dynamic> json) {
    try {
      return RemoteCapture.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SelfCheck? selfCheckResponse(Map<String, dynamic> json) {
    try {
      return SelfCheck.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  AutoUpgrade? autoUpgradeResponse(Map<String, dynamic> json) {
    try {
      return AutoUpgrade.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DetectionVersion? detectionVersionResponse(Map<String, dynamic> json) {
    try {
      return DetectionVersion.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Fota? fotaResponse(Map<String, dynamic> json) {
    try {
      return Fota.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LteCalibration? lteCalibrationResponse(Map<String, dynamic> json) {
    try {
      return LteCalibration.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  NrCalibration? nrCalibrationResponse(Map<String, dynamic> json) {
    try {
      return NrCalibration.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  WcdmaCalibration? wcdmaCalibrationResponse(Map<String, dynamic> json) {
    try {
      return WcdmaCalibration.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  EndcInfo? endcInfoResponse(Map<String, dynamic> json) {
    try {
      return EndcInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MountInfo? mountInfoResponse(Map<String, dynamic> json) {
    try {
      return MountInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  MultiApn? multiApnResponse(Map<String, dynamic> json) {
    try {
      return MultiApn.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  ApnInfoProcess? apnInfoProcessResponse(Map<String, dynamic> json) {
    try {
      return ApnInfoProcess.fromJson(json);
    } catch (_) {
      return null;
    }
  }
}
