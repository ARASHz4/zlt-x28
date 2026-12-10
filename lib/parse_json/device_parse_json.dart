import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/device_version_info.dart';
import 'package:zlt_x28/models/sys_info.dart';
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class DeviceParseJson extends ParseJson {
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
}
