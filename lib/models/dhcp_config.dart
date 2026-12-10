class DhcpConfig {
  const DhcpConfig({
    this.bindPort0,
    this.dhcpServer,
    this.dnsDomainSuffix,
    this.expireTime,
    this.ipBegin,
    this.ipEnd,
    this.ipv6EndIp,
    this.ipv6MainDns,
    this.ipv6Mode,
    this.ipv6StartIp,
    this.ipv6ViceDns,
    this.lanIp,
    this.mainDns,
    this.mtu,
    this.netMask,
    this.relayServerIp1,
    this.relayServerIp2,
    this.relaySw,
    this.supportList,
    this.viceDns,
  });

  final String? bindPort0;
  final String? dhcpServer;
  final String? dnsDomainSuffix;
  final String? expireTime;
  final String? ipBegin;
  final String? ipEnd;
  final String? ipv6EndIp;
  final String? ipv6MainDns;
  final String? ipv6Mode;
  final String? ipv6StartIp;
  final String? ipv6ViceDns;
  final String? lanIp;
  final String? mainDns;
  final String? mtu;
  final String? netMask;
  final String? relayServerIp1;
  final String? relayServerIp2;
  final String? relaySw;
  final String? supportList;
  final String? viceDns;

  factory DhcpConfig.fromJson(Map<String, dynamic> json) {
    return DhcpConfig(
      bindPort0: json['bindPort0']?.toString(),
      dhcpServer: json['dhcpServer']?.toString(),
      dnsDomainSuffix: json['dns_domain_suffix']?.toString(),
      expireTime: json['expireTime']?.toString(),
      ipBegin: json['ipBegin']?.toString(),
      ipEnd: json['ipEnd']?.toString(),
      ipv6EndIp: json['ipv6_endIp']?.toString(),
      ipv6MainDns: json['ipv6_main_dns']?.toString(),
      ipv6Mode: json['ipv6_mode']?.toString(),
      ipv6StartIp: json['ipv6_startIp']?.toString(),
      ipv6ViceDns: json['ipv6_vice_dns']?.toString(),
      lanIp: json['lanIp']?.toString(),
      mainDns: json['main_dns']?.toString(),
      mtu: json['mtu']?.toString(),
      netMask: json['netMask']?.toString(),
      relayServerIp1: json['relay_server_ip1']?.toString(),
      relayServerIp2: json['relay_server_ip2']?.toString(),
      relaySw: json['relay_sw']?.toString(),
      supportList: json['supportList']?.toString(),
      viceDns: json['vice_dns']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (bindPort0 != null) {
      result['bindPort0'] = bindPort0;
    }
    if (dhcpServer != null) {
      result['dhcpServer'] = dhcpServer;
    }
    if (dnsDomainSuffix != null) {
      result['dns_domain_suffix'] = dnsDomainSuffix;
    }
    if (expireTime != null) {
      result['expireTime'] = expireTime;
    }
    if (ipBegin != null) {
      result['ipBegin'] = ipBegin;
    }
    if (ipEnd != null) {
      result['ipEnd'] = ipEnd;
    }
    if (ipv6EndIp != null) {
      result['ipv6_endIp'] = ipv6EndIp;
    }
    if (ipv6MainDns != null) {
      result['ipv6_main_dns'] = ipv6MainDns;
    }
    if (ipv6Mode != null) {
      result['ipv6_mode'] = ipv6Mode;
    }
    if (ipv6StartIp != null) {
      result['ipv6_startIp'] = ipv6StartIp;
    }
    if (ipv6ViceDns != null) {
      result['ipv6_vice_dns'] = ipv6ViceDns;
    }
    if (lanIp != null) {
      result['lanIp'] = lanIp;
    }
    if (mainDns != null) {
      result['main_dns'] = mainDns;
    }
    if (mtu != null) {
      result['mtu'] = mtu;
    }
    if (netMask != null) {
      result['netMask'] = netMask;
    }
    if (relayServerIp1 != null) {
      result['relay_server_ip1'] = relayServerIp1;
    }
    if (relayServerIp2 != null) {
      result['relay_server_ip2'] = relayServerIp2;
    }
    if (relaySw != null) {
      result['relay_sw'] = relaySw;
    }
    if (supportList != null) {
      result['supportList'] = supportList;
    }
    if (viceDns != null) {
      result['vice_dns'] = viceDns;
    }
    return result;
  }
}
