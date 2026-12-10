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
    return result;
  }
}
