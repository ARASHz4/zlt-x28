class WanLinkDetect {
  const WanLinkDetect({
    this.ipVersion,
    this.linkDetectAction,
    this.linkMode,
    this.checkWanLinkDetectMode,
    this.dialWaitTime,
    this.dnsv4Server1,
    this.dnsv4Server2,
    this.dnsv4Server3,
    this.dnsv4ServerSw,
    this.dnsv6Server1,
    this.dnsv6Server2,
    this.dnsv6Server3,
    this.dnsv6ServerSw,
    this.rebootWaitTime,
    this.selectType,
    this.wanLinkDetectCheckTime,
    this.wanLinkDetectIP1,
    this.wanLinkDetectIP2,
    this.wanLinkDetectIP3,
    this.wanLinkDetectSwitch,
    this.wanMode,
  });

  final String? ipVersion;
  final String? linkDetectAction;
  final String? linkMode;
  final String? checkWanLinkDetectMode;
  final String? dialWaitTime;
  final String? dnsv4Server1;
  final String? dnsv4Server2;
  final String? dnsv4Server3;
  final String? dnsv4ServerSw;
  final String? dnsv6Server1;
  final String? dnsv6Server2;
  final String? dnsv6Server3;
  final String? dnsv6ServerSw;
  final String? rebootWaitTime;
  final String? selectType;
  final String? wanLinkDetectCheckTime;
  final String? wanLinkDetectIP1;
  final String? wanLinkDetectIP2;
  final String? wanLinkDetectIP3;
  final String? wanLinkDetectSwitch;
  final String? wanMode;

  factory WanLinkDetect.fromJson(Map<String, dynamic> json) {
    return WanLinkDetect(
      ipVersion: json['IpVersion']?.toString(),
      linkDetectAction: json['LinkDetectAction']?.toString(),
      linkMode: json['LinkMode']?.toString(),
      checkWanLinkDetectMode: json['checkWanLinkDetectMode']?.toString(),
      dialWaitTime: json['dial_wait_time']?.toString(),
      dnsv4Server1: json['dnsv4_server1']?.toString(),
      dnsv4Server2: json['dnsv4_server2']?.toString(),
      dnsv4Server3: json['dnsv4_server3']?.toString(),
      dnsv4ServerSw: json['dnsv4_server_sw']?.toString(),
      dnsv6Server1: json['dnsv6_server1']?.toString(),
      dnsv6Server2: json['dnsv6_server2']?.toString(),
      dnsv6Server3: json['dnsv6_server3']?.toString(),
      dnsv6ServerSw: json['dnsv6_server_sw']?.toString(),
      rebootWaitTime: json['reboot_wait_time']?.toString(),
      selectType: json['selectType']?.toString(),
      wanLinkDetectCheckTime: json['wanLinkDetectCheckTime']?.toString(),
      wanLinkDetectIP1: json['wanLinkDetectIP1']?.toString(),
      wanLinkDetectIP2: json['wanLinkDetectIP2']?.toString(),
      wanLinkDetectIP3: json['wanLinkDetectIP3']?.toString(),
      wanLinkDetectSwitch: json['wanLinkDetectSwitch']?.toString(),
      wanMode: json['wan_mode']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ipVersion != null) {
      result['IpVersion'] = ipVersion;
    }
    if (linkDetectAction != null) {
      result['LinkDetectAction'] = linkDetectAction;
    }
    if (linkMode != null) {
      result['LinkMode'] = linkMode;
    }
    if (checkWanLinkDetectMode != null) {
      result['checkWanLinkDetectMode'] = checkWanLinkDetectMode;
    }
    if (dialWaitTime != null) {
      result['dial_wait_time'] = dialWaitTime;
    }
    if (dnsv4Server1 != null) {
      result['dnsv4_server1'] = dnsv4Server1;
    }
    if (dnsv4Server2 != null) {
      result['dnsv4_server2'] = dnsv4Server2;
    }
    if (dnsv4Server3 != null) {
      result['dnsv4_server3'] = dnsv4Server3;
    }
    if (dnsv4ServerSw != null) {
      result['dnsv4_server_sw'] = dnsv4ServerSw;
    }
    if (dnsv6Server1 != null) {
      result['dnsv6_server1'] = dnsv6Server1;
    }
    if (dnsv6Server2 != null) {
      result['dnsv6_server2'] = dnsv6Server2;
    }
    if (dnsv6Server3 != null) {
      result['dnsv6_server3'] = dnsv6Server3;
    }
    if (dnsv6ServerSw != null) {
      result['dnsv6_server_sw'] = dnsv6ServerSw;
    }
    if (rebootWaitTime != null) {
      result['reboot_wait_time'] = rebootWaitTime;
    }
    if (selectType != null) {
      result['selectType'] = selectType;
    }
    if (wanLinkDetectCheckTime != null) {
      result['wanLinkDetectCheckTime'] = wanLinkDetectCheckTime;
    }
    if (wanLinkDetectIP1 != null) {
      result['wanLinkDetectIP1'] = wanLinkDetectIP1;
    }
    if (wanLinkDetectIP2 != null) {
      result['wanLinkDetectIP2'] = wanLinkDetectIP2;
    }
    if (wanLinkDetectIP3 != null) {
      result['wanLinkDetectIP3'] = wanLinkDetectIP3;
    }
    if (wanLinkDetectSwitch != null) {
      result['wanLinkDetectSwitch'] = wanLinkDetectSwitch;
    }
    if (wanMode != null) {
      result['wan_mode'] = wanMode;
    }
    return result;
  }

  WanLinkDetect copyWith({
    String? ipVersion,
    String? linkDetectAction,
    String? linkMode,
    String? checkWanLinkDetectMode,
    String? dialWaitTime,
    String? dnsv4Server1,
    String? dnsv4Server2,
    String? dnsv4Server3,
    String? dnsv4ServerSw,
    String? dnsv6Server1,
    String? dnsv6Server2,
    String? dnsv6Server3,
    String? dnsv6ServerSw,
    String? rebootWaitTime,
    String? selectType,
    String? wanLinkDetectCheckTime,
    String? wanLinkDetectIP1,
    String? wanLinkDetectIP2,
    String? wanLinkDetectIP3,
    String? wanLinkDetectSwitch,
    String? wanMode,
  }) {
    return WanLinkDetect(
      ipVersion: ipVersion ?? this.ipVersion,
      linkDetectAction: linkDetectAction ?? this.linkDetectAction,
      linkMode: linkMode ?? this.linkMode,
      checkWanLinkDetectMode:
          checkWanLinkDetectMode ?? this.checkWanLinkDetectMode,
      dialWaitTime: dialWaitTime ?? this.dialWaitTime,
      dnsv4Server1: dnsv4Server1 ?? this.dnsv4Server1,
      dnsv4Server2: dnsv4Server2 ?? this.dnsv4Server2,
      dnsv4Server3: dnsv4Server3 ?? this.dnsv4Server3,
      dnsv4ServerSw: dnsv4ServerSw ?? this.dnsv4ServerSw,
      dnsv6Server1: dnsv6Server1 ?? this.dnsv6Server1,
      dnsv6Server2: dnsv6Server2 ?? this.dnsv6Server2,
      dnsv6Server3: dnsv6Server3 ?? this.dnsv6Server3,
      dnsv6ServerSw: dnsv6ServerSw ?? this.dnsv6ServerSw,
      rebootWaitTime: rebootWaitTime ?? this.rebootWaitTime,
      selectType: selectType ?? this.selectType,
      wanLinkDetectCheckTime:
          wanLinkDetectCheckTime ?? this.wanLinkDetectCheckTime,
      wanLinkDetectIP1: wanLinkDetectIP1 ?? this.wanLinkDetectIP1,
      wanLinkDetectIP2: wanLinkDetectIP2 ?? this.wanLinkDetectIP2,
      wanLinkDetectIP3: wanLinkDetectIP3 ?? this.wanLinkDetectIP3,
      wanLinkDetectSwitch: wanLinkDetectSwitch ?? this.wanLinkDetectSwitch,
      wanMode: wanMode ?? this.wanMode,
    );
  }
}
