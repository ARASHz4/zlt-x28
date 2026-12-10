import 'package:zlt_x28/models/antenna_status.dart';
import 'package:zlt_x28/models/ddns.dart';
import 'package:zlt_x28/models/display_solution.dart';
import 'package:zlt_x28/models/dm_platform.dart';
import 'package:zlt_x28/models/gre.dart';
import 'package:zlt_x28/models/ip_passthrough.dart';
import 'package:zlt_x28/models/ipsec.dart';
import 'package:zlt_x28/models/ipsec_status.dart';
import 'package:zlt_x28/models/l2tpv3.dart';
import 'package:zlt_x28/models/link_dm.dart';
import 'package:zlt_x28/models/mqtt.dart';
import 'package:zlt_x28/models/multi_ip_passthrough.dart';
import 'package:zlt_x28/models/one_net.dart';
import 'package:zlt_x28/models/pci_lock.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/portal.dart';
import 'package:zlt_x28/models/rsrp_threshold.dart';
import 'package:zlt_x28/models/sip_alg.dart';
import 'package:zlt_x28/models/sleep_settings.dart';
import 'package:zlt_x28/models/snmp.dart';
import 'package:zlt_x28/models/telecom_dm.dart';
import 'package:zlt_x28/models/tr069.dart';
import 'package:zlt_x28/models/tr369.dart';
import 'package:zlt_x28/models/ue_config.dart';
import 'package:zlt_x28/models/voice_advance.dart';
import 'package:zlt_x28/models/voice_basic.dart';
import 'package:zlt_x28/models/voip_advance.dart';
import 'package:zlt_x28/models/vpn_generic.dart';
import 'package:zlt_x28/models/vxlan.dart';
import 'package:zlt_x28/models/warm_control.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class AdvanceParseJson extends ParseJson {
  DisplaySolution? displaySolutionResponse(Map<String, dynamic> json) {
    try {
      return DisplaySolution.fromJson(json);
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

  SleepSettings? sleepSettingsResponse(Map<String, dynamic> json) {
    try {
      return SleepSettings.fromJson(json);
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

  WarmControl? warmControlResponse(Map<String, dynamic> json) {
    try {
      return WarmControl.fromJson(json);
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

  VoiceBasic? voiceBasicResponse(Map<String, dynamic> json) {
    try {
      return VoiceBasic.fromJson(json);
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
}
