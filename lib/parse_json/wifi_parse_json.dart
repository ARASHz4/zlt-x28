import 'package:zlt_x28/models/mac_filter_config.dart';
import 'package:zlt_x28/models/wifi_info.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/models/wlan_5g_tpc.dart';
import 'package:zlt_x28/models/wps_config.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class WifiParseJson extends ParseJson {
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
}
