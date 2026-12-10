import 'package:zlt_x28/models/mac_filter_config.dart';
import 'package:zlt_x28/models/wifi_info.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/models/wlan_5g_tpc.dart';
import 'package:zlt_x28/models/wps_config.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';
import 'package:flutter/foundation.dart';
import 'package:zlt_x28/models/wifi_clients.dart';
import 'package:zlt_x28/models/wifi_init_status.dart';
import 'package:zlt_x28/models/wifi_power.dart';
import 'package:zlt_x28/models/wlan_para.dart';
import 'package:zlt_x28/models/wps_success_state.dart';

class WifiParseJson extends ParseJson {
  WifiInfo? wifiInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WifiInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WirelessConfig? wirelessConfigResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WirelessConfig.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Wireless5gConfig? wireless5gConfigResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Wireless5gConfig.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WirelessAdvance? wirelessAdvanceResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WirelessAdvance.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Wireless5gAdvance? wireless5gAdvanceResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Wireless5gAdvance.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Wlan5gTpc? wlan5gTpcResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Wlan5gTpc.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WpsConfig? wpsConfigResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WpsConfig.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  MacFilterConfig? macFilterConfigResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return MacFilterConfig.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WifiInitStatus? wifiInitStatusResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WifiInitStatus.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  InitPage? initPageResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return InitPage.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WifiPower? wifiPowerResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WifiPower.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WpsSuccessState? wpsSuccessStateResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WpsSuccessState.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WlanPara? wlanParaResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WlanPara.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WifiClientList? wifiClients24Response(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WifiClientList.fromJson(json, 'wlan24g_wifi_info');
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WifiClientList? wifiClients5gResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WifiClientList.fromJson(json, 'wlan5g_wifi_info');
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }
}
