class BroadbandConfig {
  const BroadbandConfig({
    this.dhcpv6Mode,
    this.firstDns4,
    this.firstDns6,
    this.gateway4,
    this.gateway6,
    this.ipAddr4,
    this.ipAddr6,
    this.ipAddr6Len,
    this.ipMode,
    this.ipVersion,
    this.linkMode,
    this.mRU,
    this.mTU,
    this.macClone,
    this.natEnable,
    this.passWd,
    this.secDns4,
    this.secDns6,
    this.submask4,
    this.userName,
    this.backupDns1,
    this.backupDns2,
    this.backupGateway,
    this.backupNetmask,
    this.dhcpAutoDns1,
    this.dhcpAutoDns2,
    this.dhcpAutoGateway,
    this.dhcpAutoNetmask,
    this.dhcpSw,
    this.vlanId,
    this.networkMode,
    this.priorityStrategy,
    this.uisMode,
    this.wifiMode2,
    this.wifiMode5,
    this.dhcpBackWs,
    this.vlanSw,
  });

  final String? dhcpv6Mode;
  final String? firstDns4;
  final String? firstDns6;
  final String? gateway4;
  final String? gateway6;
  final String? ipAddr4;
  final String? ipAddr6;
  final String? ipAddr6Len;
  final String? ipMode;
  final String? ipVersion;
  final String? linkMode;
  final String? mRU;
  final String? mTU;
  final String? macClone;
  final String? natEnable;
  final String? passWd;
  final String? secDns4;
  final String? secDns6;
  final String? submask4;
  final String? userName;
  final String? backupDns1;
  final String? backupDns2;
  final String? backupGateway;
  final String? backupNetmask;
  final String? dhcpAutoDns1;
  final String? dhcpAutoDns2;
  final String? dhcpAutoGateway;
  final String? dhcpAutoNetmask;
  final String? dhcpSw;
  final String? vlanId;
  final String? networkMode;
  final String? priorityStrategy;
  final String? uisMode;
  final String? wifiMode2;
  final String? wifiMode5;
  final String? dhcpBackWs;
  final String? vlanSw;

  factory BroadbandConfig.fromJson(Map<String, dynamic> json) {
    return BroadbandConfig(
      dhcpv6Mode: json['Dhcpv6Mode']?.toString(),
      firstDns4: json['FirstDns4']?.toString(),
      firstDns6: json['FirstDns6']?.toString(),
      gateway4: json['Gateway4']?.toString(),
      gateway6: json['Gateway6']?.toString(),
      ipAddr4: json['IpAddr4']?.toString(),
      ipAddr6: json['IpAddr6']?.toString(),
      ipAddr6Len: json['IpAddr6Len']?.toString(),
      ipMode: json['IpMode']?.toString(),
      ipVersion: json['IpVersion']?.toString(),
      linkMode: json['LinkMode']?.toString(),
      mRU: json['MRU']?.toString(),
      mTU: json['MTU']?.toString(),
      macClone: json['MacClone']?.toString(),
      natEnable: json['NatEnable']?.toString(),
      passWd: json['PassWd']?.toString(),
      secDns4: json['SecDns4']?.toString(),
      secDns6: json['SecDns6']?.toString(),
      submask4: json['Submask4']?.toString(),
      userName: json['UserName']?.toString(),
      backupDns1: json['backupDns1']?.toString(),
      backupDns2: json['backupDns2']?.toString(),
      backupGateway: json['backupGateway']?.toString(),
      backupNetmask: json['backupNetmask']?.toString(),
      dhcpAutoDns1: json['dhcpAutoDns1']?.toString(),
      dhcpAutoDns2: json['dhcpAutoDns2']?.toString(),
      dhcpAutoGateway: json['dhcpAutoGateway']?.toString(),
      dhcpAutoNetmask: json['dhcpAutoNetmask']?.toString(),
      dhcpSw: json['dhcpSw']?.toString(),
      vlanId: json['vlanId']?.toString(),
      networkMode: json['networkMode']?.toString(),
      priorityStrategy: json['priorityStrategy']?.toString(),
      uisMode: json['uisMode']?.toString(),
      wifiMode2: json['wifiMode2']?.toString(),
      wifiMode5: json['wifiMode5']?.toString(),
      dhcpBackWs: json['dhcpBackWs']?.toString(),
      vlanSw: json['vlanSw']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (dhcpv6Mode != null) {
      result['Dhcpv6Mode'] = dhcpv6Mode;
    }
    if (firstDns4 != null) {
      result['FirstDns4'] = firstDns4;
    }
    if (firstDns6 != null) {
      result['FirstDns6'] = firstDns6;
    }
    if (gateway4 != null) {
      result['Gateway4'] = gateway4;
    }
    if (gateway6 != null) {
      result['Gateway6'] = gateway6;
    }
    if (ipAddr4 != null) {
      result['IpAddr4'] = ipAddr4;
    }
    if (ipAddr6 != null) {
      result['IpAddr6'] = ipAddr6;
    }
    if (ipAddr6Len != null) {
      result['IpAddr6Len'] = ipAddr6Len;
    }
    if (ipMode != null) {
      result['IpMode'] = ipMode;
    }
    if (ipVersion != null) {
      result['IpVersion'] = ipVersion;
    }
    if (linkMode != null) {
      result['LinkMode'] = linkMode;
    }
    if (mRU != null) {
      result['MRU'] = mRU;
    }
    if (mTU != null) {
      result['MTU'] = mTU;
    }
    if (macClone != null) {
      result['MacClone'] = macClone;
    }
    if (natEnable != null) {
      result['NatEnable'] = natEnable;
    }
    if (passWd != null) {
      result['PassWd'] = passWd;
    }
    if (secDns4 != null) {
      result['SecDns4'] = secDns4;
    }
    if (secDns6 != null) {
      result['SecDns6'] = secDns6;
    }
    if (submask4 != null) {
      result['Submask4'] = submask4;
    }
    if (userName != null) {
      result['UserName'] = userName;
    }
    if (backupDns1 != null) {
      result['backupDns1'] = backupDns1;
    }
    if (backupDns2 != null) {
      result['backupDns2'] = backupDns2;
    }
    if (backupGateway != null) {
      result['backupGateway'] = backupGateway;
    }
    if (backupNetmask != null) {
      result['backupNetmask'] = backupNetmask;
    }
    if (dhcpAutoDns1 != null) {
      result['dhcpAutoDns1'] = dhcpAutoDns1;
    }
    if (dhcpAutoDns2 != null) {
      result['dhcpAutoDns2'] = dhcpAutoDns2;
    }
    if (dhcpAutoGateway != null) {
      result['dhcpAutoGateway'] = dhcpAutoGateway;
    }
    if (dhcpAutoNetmask != null) {
      result['dhcpAutoNetmask'] = dhcpAutoNetmask;
    }
    if (dhcpSw != null) {
      result['dhcpSw'] = dhcpSw;
    }
    if (vlanId != null) {
      result['vlanId'] = vlanId;
    }
    if (networkMode != null) {
      result['networkMode'] = networkMode;
    }
    if (priorityStrategy != null) {
      result['priorityStrategy'] = priorityStrategy;
    }
    if (uisMode != null) {
      result['uisMode'] = uisMode;
    }
    if (wifiMode2 != null) {
      result['wifiMode2'] = wifiMode2;
    }
    if (wifiMode5 != null) {
      result['wifiMode5'] = wifiMode5;
    }
    if (dhcpBackWs != null) {
      result['dhcpBackWs'] = dhcpBackWs;
    }
    if (vlanSw != null) {
      result['vlanSw'] = vlanSw;
    }
    return result;
  }

  BroadbandConfig copyWith({
    String? dhcpv6Mode,
    String? firstDns4,
    String? firstDns6,
    String? gateway4,
    String? gateway6,
    String? ipAddr4,
    String? ipAddr6,
    String? ipAddr6Len,
    String? ipMode,
    String? ipVersion,
    String? linkMode,
    String? mRU,
    String? mTU,
    String? macClone,
    String? natEnable,
    String? passWd,
    String? secDns4,
    String? secDns6,
    String? submask4,
    String? userName,
    String? backupDns1,
    String? backupDns2,
    String? backupGateway,
    String? backupNetmask,
    String? dhcpAutoDns1,
    String? dhcpAutoDns2,
    String? dhcpAutoGateway,
    String? dhcpAutoNetmask,
    String? dhcpSw,
    String? vlanId,
    String? networkMode,
    String? priorityStrategy,
    String? uisMode,
    String? wifiMode2,
    String? wifiMode5,
    String? dhcpBackWs,
    String? vlanSw,
  }) {
    return BroadbandConfig(
      dhcpv6Mode: dhcpv6Mode ?? this.dhcpv6Mode,
      firstDns4: firstDns4 ?? this.firstDns4,
      firstDns6: firstDns6 ?? this.firstDns6,
      gateway4: gateway4 ?? this.gateway4,
      gateway6: gateway6 ?? this.gateway6,
      ipAddr4: ipAddr4 ?? this.ipAddr4,
      ipAddr6: ipAddr6 ?? this.ipAddr6,
      ipAddr6Len: ipAddr6Len ?? this.ipAddr6Len,
      ipMode: ipMode ?? this.ipMode,
      ipVersion: ipVersion ?? this.ipVersion,
      linkMode: linkMode ?? this.linkMode,
      mRU: mRU ?? this.mRU,
      mTU: mTU ?? this.mTU,
      macClone: macClone ?? this.macClone,
      natEnable: natEnable ?? this.natEnable,
      passWd: passWd ?? this.passWd,
      secDns4: secDns4 ?? this.secDns4,
      secDns6: secDns6 ?? this.secDns6,
      submask4: submask4 ?? this.submask4,
      userName: userName ?? this.userName,
      backupDns1: backupDns1 ?? this.backupDns1,
      backupDns2: backupDns2 ?? this.backupDns2,
      backupGateway: backupGateway ?? this.backupGateway,
      backupNetmask: backupNetmask ?? this.backupNetmask,
      dhcpAutoDns1: dhcpAutoDns1 ?? this.dhcpAutoDns1,
      dhcpAutoDns2: dhcpAutoDns2 ?? this.dhcpAutoDns2,
      dhcpAutoGateway: dhcpAutoGateway ?? this.dhcpAutoGateway,
      dhcpAutoNetmask: dhcpAutoNetmask ?? this.dhcpAutoNetmask,
      dhcpSw: dhcpSw ?? this.dhcpSw,
      vlanId: vlanId ?? this.vlanId,
      networkMode: networkMode ?? this.networkMode,
      priorityStrategy: priorityStrategy ?? this.priorityStrategy,
      uisMode: uisMode ?? this.uisMode,
      wifiMode2: wifiMode2 ?? this.wifiMode2,
      wifiMode5: wifiMode5 ?? this.wifiMode5,
      dhcpBackWs: dhcpBackWs ?? this.dhcpBackWs,
      vlanSw: vlanSw ?? this.vlanSw,
    );
  }
}
