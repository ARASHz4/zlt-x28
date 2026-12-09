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
}
