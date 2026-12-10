import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/device_version_info.dart';
import 'package:zlt_x28/models/sys_info.dart';
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';
import 'package:flutter/foundation.dart';
import 'package:zlt_x28/models/dashboard_info.dart';

class DeviceParseJson extends ParseJson {
  SysStatus? sysStatusResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SysStatus.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  DeviceInfo? deviceInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return DeviceInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SysInfo? sysInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SysInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  DeviceVersionInfo? deviceVersionInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return DeviceVersionInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  DashboardInfo? dashboardInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return DashboardInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }
}
