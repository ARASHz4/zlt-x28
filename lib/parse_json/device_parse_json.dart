import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/device_version_info.dart';
import 'package:zlt_x28/models/sys_info.dart';
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class DeviceParseJson extends ParseJson {
  SysStatus? sysStatusResponse(dynamic data) {
    try {
      final json = toMap(data);
      if (json == null) {
        return null;
      }
      return SysStatus.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DeviceInfo? deviceInfoResponse(dynamic data) {
    try {
      final json = toMap(data);
      if (json == null) {
        return null;
      }
      return DeviceInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SysInfo? sysInfoResponse(dynamic data) {
    try {
      final json = toMap(data);
      if (json == null) {
        return null;
      }
      return SysInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  DeviceVersionInfo? deviceVersionInfoResponse(dynamic data) {
    try {
      final json = toMap(data);
      if (json == null) {
        return null;
      }
      return DeviceVersionInfo.fromJson(json);
    } catch (_) {
      return null;
    }
  }
}
