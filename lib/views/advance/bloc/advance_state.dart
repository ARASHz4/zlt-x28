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
    this.errorMessage,
    this.successMessage,
  });

  const AdvanceState.initial()
    : loading = true,
      actionLoading = false,
      displaySolution = const <String, dynamic>{},
      ueConfig = const <String, dynamic>{},
      rsrpThreshold = const <String, dynamic>{},
      warmControl = const <String, dynamic>{},
      sleep = const <String, dynamic>{},
      snmp = const <String, dynamic>{},
      tr069 = const <String, dynamic>{},
      tr369 = const <String, dynamic>{},
      portal = const <String, dynamic>{},
      oneNet = const <String, dynamic>{},
      dmPlatform = const <String, dynamic>{},
      telecomDm = const <String, dynamic>{},
      linkDm = const <String, dynamic>{},
      mqtt = const <String, dynamic>{},
      ipPassthrough = const <String, dynamic>{},
      multiIpPassthrough = const <String, dynamic>{},
      ddns = const <String, dynamic>{},
      sipAlg = const <String, dynamic>{},
      pciLock = const <String, dynamic>{},
      vpnGeneric = const <String, dynamic>{},
      l2tpv3 = const <String, dynamic>{},
      gre = const <String, dynamic>{},
      ipsec = const <String, dynamic>{},
      vxlan = const <String, dynamic>{},
      voiceAdvance = const <String, dynamic>{},
      voiceBasic = const <String, dynamic>{},
      voipAdvance = const <String, dynamic>{},
      antenna = const <String, dynamic>{},
      ipsecStatus = const <String, dynamic>{},
      pciScan = const <String, dynamic>{},
      errorMessage = null,
      successMessage = null;

  final Map<String, dynamic> displaySolution;
  final Map<String, dynamic> ueConfig;
  final Map<String, dynamic> rsrpThreshold;
  final Map<String, dynamic> warmControl;
  final Map<String, dynamic> sleep;
  final Map<String, dynamic> snmp;
  final Map<String, dynamic> tr069;
  final Map<String, dynamic> tr369;
  final Map<String, dynamic> portal;
  final Map<String, dynamic> oneNet;
  final Map<String, dynamic> dmPlatform;
  final Map<String, dynamic> telecomDm;
  final Map<String, dynamic> linkDm;
  final Map<String, dynamic> mqtt;
  final Map<String, dynamic> ipPassthrough;
  final Map<String, dynamic> multiIpPassthrough;
  final Map<String, dynamic> ddns;
  final Map<String, dynamic> sipAlg;
  final Map<String, dynamic> pciLock;
  final Map<String, dynamic> vpnGeneric;
  final Map<String, dynamic> l2tpv3;
  final Map<String, dynamic> gre;
  final Map<String, dynamic> ipsec;
  final Map<String, dynamic> vxlan;
  final Map<String, dynamic> voiceAdvance;
  final Map<String, dynamic> voiceBasic;
  final Map<String, dynamic> voipAdvance;
  final Map<String, dynamic> antenna;
  final Map<String, dynamic> ipsecStatus;
  final Map<String, dynamic> pciScan;
  final bool loading;
  final bool actionLoading;
  final String? errorMessage;
  final String? successMessage;

  AdvanceState copyWith({
    bool? loading,
    bool? actionLoading,
    Map<String, dynamic>? displaySolution,
    Map<String, dynamic>? ueConfig,
    Map<String, dynamic>? rsrpThreshold,
    Map<String, dynamic>? warmControl,
    Map<String, dynamic>? sleep,
    Map<String, dynamic>? snmp,
    Map<String, dynamic>? tr069,
    Map<String, dynamic>? tr369,
    Map<String, dynamic>? portal,
    Map<String, dynamic>? oneNet,
    Map<String, dynamic>? dmPlatform,
    Map<String, dynamic>? telecomDm,
    Map<String, dynamic>? linkDm,
    Map<String, dynamic>? mqtt,
    Map<String, dynamic>? ipPassthrough,
    Map<String, dynamic>? multiIpPassthrough,
    Map<String, dynamic>? ddns,
    Map<String, dynamic>? sipAlg,
    Map<String, dynamic>? pciLock,
    Map<String, dynamic>? vpnGeneric,
    Map<String, dynamic>? l2tpv3,
    Map<String, dynamic>? gre,
    Map<String, dynamic>? ipsec,
    Map<String, dynamic>? vxlan,
    Map<String, dynamic>? voiceAdvance,
    Map<String, dynamic>? voiceBasic,
    Map<String, dynamic>? voipAdvance,
    Map<String, dynamic>? antenna,
    Map<String, dynamic>? ipsecStatus,
    Map<String, dynamic>? pciScan,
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
      errorMessage ?? '',
      successMessage ?? '',
    ];
  }
}
