import 'package:zlt_x28/models/ddos.dart';
import 'package:zlt_x28/models/default_filter.dart';
import 'package:zlt_x28/models/dmz.dart';
import 'package:zlt_x28/models/firewall_mac_filter.dart';
import 'package:zlt_x28/models/firewall_switch.dart';
import 'package:zlt_x28/models/game_traffic.dart';
import 'package:zlt_x28/models/ip_port_filter.dart';
import 'package:zlt_x28/models/mac_default_filter.dart';
import 'package:zlt_x28/models/parent_control.dart';
import 'package:zlt_x28/models/port_filter.dart';
import 'package:zlt_x28/models/port_forward.dart';
import 'package:zlt_x28/models/remote_web_port.dart';
import 'package:zlt_x28/models/simple_access.dart';
import 'package:zlt_x28/models/speed_limit.dart';
import 'package:zlt_x28/models/system_port.dart';
import 'package:zlt_x28/models/upnp_status.dart';
import 'package:zlt_x28/models/url_default_filter.dart';
import 'package:zlt_x28/models/url_filter.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class FirewallParseJson extends ParseJson {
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
}
