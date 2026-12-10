part of 'advance_bloc.dart';

class AdvanceState extends Equatable {
  const AdvanceState({
    required this.loading,
    required this.actionLoading,
    required this.displaySolution,
    required this.ueConfig,
    required this.rsrpThreshold,
    required this.warmControl,
    required this.sleep,
    required this.snmp,
    required this.tr069,
    required this.tr369,
    required this.portal,
    required this.oneNet,
    required this.dmPlatform,
    required this.telecomDm,
    required this.linkDm,
    required this.mqtt,
    required this.ipPassthrough,
    required this.multiIpPassthrough,
    required this.ddns,
    required this.sipAlg,
    required this.pciLock,
    required this.vpnGeneric,
    required this.l2tpv3,
    required this.gre,
    required this.ipsec,
    required this.vxlan,
    required this.voiceAdvance,
    required this.voiceBasic,
    required this.voipAdvance,
    required this.antenna,
    required this.ipsecStatus,
    required this.pciScan,
    required this.sliceConfig,
    required this.esimInfo,
    required this.esimUrlSetting,
    required this.meshSetting,
    required this.vpnOnlyOne,
    required this.l2tpv3Status,
    this.errorMessage,
    this.successMessage,
  });

  const AdvanceState.initial()
    : loading = true,
      actionLoading = false,
      displaySolution = const DisplaySolution(),
      ueConfig = const UeConfig(),
      rsrpThreshold = const RsrpThreshold(),
      warmControl = const WarmControl(),
      sleep = const SleepSettings(),
      snmp = const Snmp(),
      tr069 = const Tr069(),
      tr369 = const Tr369(),
      portal = const Portal(),
      oneNet = const OneNet(),
      dmPlatform = const DmPlatform(),
      telecomDm = const TelecomDm(),
      linkDm = const LinkDm(),
      mqtt = const MqttSettings(),
      ipPassthrough = const IpPassthrough(),
      multiIpPassthrough = const MultiIpPassthrough(),
      ddns = const Ddns(),
      sipAlg = const SipAlg(),
      pciLock = const PciLock(),
      vpnGeneric = const VpnGeneric(),
      l2tpv3 = const L2tpv3(),
      gre = const Gre(),
      ipsec = const Ipsec(),
      vxlan = const Vxlan(),
      voiceAdvance = const VoiceAdvance(),
      voiceBasic = const VoiceBasic(),
      voipAdvance = const VoipAdvance(),
      antenna = const AntennaStatus(),
      ipsecStatus = const IpsecStatus(<String, dynamic>{}),
      pciScan = const PciScan(),
      sliceConfig = const SliceConfig(),
      esimInfo = const EsimInfo(),
      esimUrlSetting = const EsimUrlSetting(),
      meshSetting = const MeshSetting(),
      vpnOnlyOne = const VpnOnlyOne(),
      l2tpv3Status = '',
      errorMessage = null,
      successMessage = null;

  final DisplaySolution displaySolution;
  final UeConfig ueConfig;
  final RsrpThreshold rsrpThreshold;
  final WarmControl warmControl;
  final SleepSettings sleep;
  final Snmp snmp;
  final Tr069 tr069;
  final Tr369 tr369;
  final Portal portal;
  final OneNet oneNet;
  final DmPlatform dmPlatform;
  final TelecomDm telecomDm;
  final LinkDm linkDm;
  final MqttSettings mqtt;
  final IpPassthrough ipPassthrough;
  final MultiIpPassthrough multiIpPassthrough;
  final Ddns ddns;
  final SipAlg sipAlg;
  final PciLock pciLock;
  final VpnGeneric vpnGeneric;
  final L2tpv3 l2tpv3;
  final Gre gre;
  final Ipsec ipsec;
  final Vxlan vxlan;
  final VoiceAdvance voiceAdvance;
  final VoiceBasic voiceBasic;
  final VoipAdvance voipAdvance;
  final AntennaStatus antenna;
  final IpsecStatus ipsecStatus;
  final PciScan pciScan;
  final SliceConfig sliceConfig;
  final EsimInfo esimInfo;
  final EsimUrlSetting esimUrlSetting;
  final MeshSetting meshSetting;
  final VpnOnlyOne vpnOnlyOne;
  final String l2tpv3Status;
  final bool loading;
  final bool actionLoading;
  final String? errorMessage;
  final String? successMessage;

  AdvanceState copyWith({
    bool? loading,
    bool? actionLoading,
    DisplaySolution? displaySolution,
    UeConfig? ueConfig,
    RsrpThreshold? rsrpThreshold,
    WarmControl? warmControl,
    SleepSettings? sleep,
    Snmp? snmp,
    Tr069? tr069,
    Tr369? tr369,
    Portal? portal,
    OneNet? oneNet,
    DmPlatform? dmPlatform,
    TelecomDm? telecomDm,
    LinkDm? linkDm,
    MqttSettings? mqtt,
    IpPassthrough? ipPassthrough,
    MultiIpPassthrough? multiIpPassthrough,
    Ddns? ddns,
    SipAlg? sipAlg,
    PciLock? pciLock,
    VpnGeneric? vpnGeneric,
    L2tpv3? l2tpv3,
    Gre? gre,
    Ipsec? ipsec,
    Vxlan? vxlan,
    VoiceAdvance? voiceAdvance,
    VoiceBasic? voiceBasic,
    VoipAdvance? voipAdvance,
    AntennaStatus? antenna,
    IpsecStatus? ipsecStatus,
    PciScan? pciScan,
    SliceConfig? sliceConfig,
    EsimInfo? esimInfo,
    EsimUrlSetting? esimUrlSetting,
    MeshSetting? meshSetting,
    VpnOnlyOne? vpnOnlyOne,
    String? l2tpv3Status,
    String? errorMessage,
    String? successMessage,
    bool clearError = false,
    bool clearMessage = false,
  }) {
    return AdvanceState(
      loading: loading ?? this.loading,
      actionLoading: actionLoading ?? this.actionLoading,
      displaySolution: displaySolution ?? this.displaySolution,
      ueConfig: ueConfig ?? this.ueConfig,
      rsrpThreshold: rsrpThreshold ?? this.rsrpThreshold,
      warmControl: warmControl ?? this.warmControl,
      sleep: sleep ?? this.sleep,
      snmp: snmp ?? this.snmp,
      tr069: tr069 ?? this.tr069,
      tr369: tr369 ?? this.tr369,
      portal: portal ?? this.portal,
      oneNet: oneNet ?? this.oneNet,
      dmPlatform: dmPlatform ?? this.dmPlatform,
      telecomDm: telecomDm ?? this.telecomDm,
      linkDm: linkDm ?? this.linkDm,
      mqtt: mqtt ?? this.mqtt,
      ipPassthrough: ipPassthrough ?? this.ipPassthrough,
      multiIpPassthrough: multiIpPassthrough ?? this.multiIpPassthrough,
      ddns: ddns ?? this.ddns,
      sipAlg: sipAlg ?? this.sipAlg,
      pciLock: pciLock ?? this.pciLock,
      vpnGeneric: vpnGeneric ?? this.vpnGeneric,
      l2tpv3: l2tpv3 ?? this.l2tpv3,
      gre: gre ?? this.gre,
      ipsec: ipsec ?? this.ipsec,
      vxlan: vxlan ?? this.vxlan,
      voiceAdvance: voiceAdvance ?? this.voiceAdvance,
      voiceBasic: voiceBasic ?? this.voiceBasic,
      voipAdvance: voipAdvance ?? this.voipAdvance,
      antenna: antenna ?? this.antenna,
      ipsecStatus: ipsecStatus ?? this.ipsecStatus,
      pciScan: pciScan ?? this.pciScan,
      sliceConfig: sliceConfig ?? this.sliceConfig,
      esimInfo: esimInfo ?? this.esimInfo,
      esimUrlSetting: esimUrlSetting ?? this.esimUrlSetting,
      meshSetting: meshSetting ?? this.meshSetting,
      vpnOnlyOne: vpnOnlyOne ?? this.vpnOnlyOne,
      l2tpv3Status: l2tpv3Status ?? this.l2tpv3Status,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage: clearMessage
          ? null
          : (successMessage ?? this.successMessage),
    );
  }

  @override
  List<Object?> get props {
    return <Object?>[
      loading,
      actionLoading,
      displaySolution,
      ueConfig,
      rsrpThreshold,
      warmControl,
      sleep,
      snmp,
      tr069,
      tr369,
      portal,
      oneNet,
      dmPlatform,
      telecomDm,
      linkDm,
      mqtt,
      ipPassthrough,
      multiIpPassthrough,
      ddns,
      sipAlg,
      pciLock,
      vpnGeneric,
      l2tpv3,
      gre,
      ipsec,
      vxlan,
      voiceAdvance,
      voiceBasic,
      voipAdvance,
      antenna,
      ipsecStatus,
      pciScan,
      sliceConfig,
      esimInfo,
      esimUrlSetting,
      meshSetting,
      vpnOnlyOne,
      l2tpv3Status,
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}
