import 'package:zlt_x28/models/apn_config.dart';
import 'package:zlt_x28/models/broadband_config.dart';
import 'package:zlt_x28/models/data_roaming.dart';
import 'package:zlt_x28/models/data_switch.dart';
import 'package:zlt_x28/models/dhcp_config.dart';
import 'package:zlt_x28/models/ip_mac_binding.dart';
import 'package:zlt_x28/models/lan_info.dart';
import 'package:zlt_x28/models/lte_status.dart';
import 'package:zlt_x28/models/multi_dhcp_config.dart';
import 'package:zlt_x28/models/multi_wan_config.dart';
import 'package:zlt_x28/models/network_mode_switch.dart';
import 'package:zlt_x28/models/network_set_mode.dart';
import 'package:zlt_x28/models/route_table.dart';
import 'package:zlt_x28/models/static_lease.dart';
import 'package:zlt_x28/models/traffic_limit.dart';
import 'package:zlt_x28/models/vlan_config.dart';
import 'package:zlt_x28/models/wan_info.dart';
import 'package:zlt_x28/models/wan_link_detect.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class NetworkParseJson extends ParseJson {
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
}
