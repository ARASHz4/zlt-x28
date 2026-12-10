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
import 'package:zlt_x28/models/esim_info.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/mesh_setting.dart';
import 'package:zlt_x28/models/slice_config.dart';
import 'package:zlt_x28/models/vpn_only_one.dart';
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
import 'package:flutter/foundation.dart';

class AdvanceParseJson extends ParseJson {
  DisplaySolution? displaySolutionResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return DisplaySolution.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  RsrpThreshold? rsrpThresholdResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return RsrpThreshold.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SleepSettings? sleepSettingsResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SleepSettings.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  UeConfig? ueConfigResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return UeConfig.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  WarmControl? warmControlResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return WarmControl.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Snmp? snmpResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Snmp.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Tr069? tr069Response(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Tr069.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Tr369? tr369Response(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Tr369.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Portal? portalResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Portal.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  OneNet? oneNetResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return OneNet.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  DmPlatform? dmPlatformResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return DmPlatform.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  TelecomDm? telecomDmResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return TelecomDm.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  LinkDm? linkDmResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return LinkDm.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  MqttSettings? mqttSettingsResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return MqttSettings.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  IpPassthrough? ipPassthroughResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return IpPassthrough.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  MultiIpPassthrough? multiIpPassthroughResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return MultiIpPassthrough.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Ddns? ddnsResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Ddns.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SipAlg? sipAlgResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SipAlg.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  PciLock? pciLockResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return PciLock.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  AntennaStatus? antennaStatusResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return AntennaStatus.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  VpnGeneric? vpnGenericResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return VpnGeneric.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  L2tpv3? l2tpv3Response(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return L2tpv3.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Gre? greResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Gre.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Ipsec? ipsecResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Ipsec.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  IpsecStatus? ipsecStatusResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return IpsecStatus.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  Vxlan? vxlanResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return Vxlan.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  VoiceBasic? voiceBasicResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return VoiceBasic.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  VoiceAdvance? voiceAdvanceResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return VoiceAdvance.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  VoipAdvance? voipAdvanceResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return VoipAdvance.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  PciScan? pciScanResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return PciScan.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SliceConfig? sliceConfigResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SliceConfig.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  EsimInfo? esimInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return EsimInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  EsimUrlSetting? esimUrlSettingResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return EsimUrlSetting.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  MeshSetting? meshSettingResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return MeshSetting.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  VpnOnlyOne? vpnOnlyOneResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return VpnOnlyOne.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  L2tpv3Status? l2tpv3StatusResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return L2tpv3Status.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }
}
