class WanInfo {
  const WanInfo({
    this.wanDns1,
    this.wanGateway,
    this.wanIp,
    this.wanNetmask,
    this.wanStatus,
    this.wanMac,
    this.wanDns2,
    this.wanIpv6Ip,
    this.wanIpv6Dns,
    this.wanIpv6Dns2,
    this.wiredWanIp,
    this.wiredWanNetmask,
    this.wiredWanGateway,
    this.wiredWanMac,
    this.wiredWanDns,
    this.wiredWanDns2,
    this.wlanWanIp,
    this.wlanWanNetmask,
    this.wlanWanGateway,
    this.wlanWanMac,
    this.wlanWanDns,
    this.wlanWanDns2,
  });

  final String? wanDns1;
  final String? wanGateway;
  final String? wanIp;
  final String? wanNetmask;
  final String? wanStatus;
  final String? wanMac;
  final String? wanDns2;
  final String? wanIpv6Ip;
  final String? wanIpv6Dns;
  final String? wanIpv6Dns2;
  final String? wiredWanIp;
  final String? wiredWanNetmask;
  final String? wiredWanGateway;
  final String? wiredWanMac;
  final String? wiredWanDns;
  final String? wiredWanDns2;
  final String? wlanWanIp;
  final String? wlanWanNetmask;
  final String? wlanWanGateway;
  final String? wlanWanMac;
  final String? wlanWanDns;
  final String? wlanWanDns2;

  static String? _clean(dynamic value) {
    final text = value?.toString().trim() ?? '';
    if (text.isEmpty || text == 'NULL') {
      return null;
    }
    return text;
  }

  static String? _pick(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = _clean(json[key]);
      if (value != null) {
        return value;
      }
    }
    return null;
  }

  factory WanInfo.fromJson(Map<String, dynamic> json) {
    return WanInfo(
      wanDns1: _pick(json, <String>['wan_dns1', 'wan_dns']),
      wanGateway: _clean(json['wan_gateway']),
      wanIp: _clean(json['wan_ip']),
      wanNetmask: _clean(json['wan_netmask']),
      wanStatus: _pick(json, <String>['wan_status', 'wired_wan_netstatus']),
      wanMac: _clean(json['wan_mac']),
      wanDns2: _clean(json['wan_dns2']),
      wanIpv6Ip: _clean(json['wan_ipv6_ip']),
      wanIpv6Dns: _clean(json['wan_ipv6_dns']),
      wanIpv6Dns2: _clean(json['wan_ipv6_dns2']),
      wiredWanIp: _clean(json['wired_wan_ip']),
      wiredWanNetmask: _clean(json['wired_wan_netmask']),
      wiredWanGateway: _clean(json['wired_wan_gateway']),
      wiredWanMac: _clean(json['wired_wan_mac']),
      wiredWanDns: _clean(json['wired_wan_dns']),
      wiredWanDns2: _clean(json['wired_wan_dns2']),
      wlanWanIp: _clean(json['wlan_wan_ip']),
      wlanWanNetmask: _clean(json['wlan_wan_netmask']),
      wlanWanGateway: _clean(json['wlan_wan_gateway']),
      wlanWanMac: _clean(json['wlan_wan_mac']),
      wlanWanDns: _clean(json['wlan_wan_dns']),
      wlanWanDns2: _clean(json['wlan_wan_dns2']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    void put(String key, String? value) {
      if (value != null) {
        result[key] = value;
      }
    }

    put('wan_dns1', wanDns1);
    put('wan_gateway', wanGateway);
    put('wan_ip', wanIp);
    put('wan_netmask', wanNetmask);
    put('wan_status', wanStatus);
    put('wan_mac', wanMac);
    put('wan_dns2', wanDns2);
    put('wan_ipv6_ip', wanIpv6Ip);
    put('wan_ipv6_dns', wanIpv6Dns);
    put('wan_ipv6_dns2', wanIpv6Dns2);
    put('wired_wan_ip', wiredWanIp);
    put('wired_wan_netmask', wiredWanNetmask);
    put('wired_wan_gateway', wiredWanGateway);
    put('wired_wan_mac', wiredWanMac);
    put('wired_wan_dns', wiredWanDns);
    put('wired_wan_dns2', wiredWanDns2);
    put('wlan_wan_ip', wlanWanIp);
    put('wlan_wan_netmask', wlanWanNetmask);
    put('wlan_wan_gateway', wlanWanGateway);
    put('wlan_wan_mac', wlanWanMac);
    put('wlan_wan_dns', wlanWanDns);
    put('wlan_wan_dns2', wlanWanDns2);
    return result;
  }

  WanInfo copyWith({
    String? wanDns1,
    String? wanGateway,
    String? wanIp,
    String? wanNetmask,
    String? wanStatus,
    String? wanMac,
    String? wanDns2,
    String? wanIpv6Ip,
    String? wanIpv6Dns,
    String? wanIpv6Dns2,
    String? wiredWanIp,
    String? wiredWanNetmask,
    String? wiredWanGateway,
    String? wiredWanMac,
    String? wiredWanDns,
    String? wiredWanDns2,
    String? wlanWanIp,
    String? wlanWanNetmask,
    String? wlanWanGateway,
    String? wlanWanMac,
    String? wlanWanDns,
    String? wlanWanDns2,
  }) {
    return WanInfo(
      wanDns1: wanDns1 ?? this.wanDns1,
      wanGateway: wanGateway ?? this.wanGateway,
      wanIp: wanIp ?? this.wanIp,
      wanNetmask: wanNetmask ?? this.wanNetmask,
      wanStatus: wanStatus ?? this.wanStatus,
      wanMac: wanMac ?? this.wanMac,
      wanDns2: wanDns2 ?? this.wanDns2,
      wanIpv6Ip: wanIpv6Ip ?? this.wanIpv6Ip,
      wanIpv6Dns: wanIpv6Dns ?? this.wanIpv6Dns,
      wanIpv6Dns2: wanIpv6Dns2 ?? this.wanIpv6Dns2,
      wiredWanIp: wiredWanIp ?? this.wiredWanIp,
      wiredWanNetmask: wiredWanNetmask ?? this.wiredWanNetmask,
      wiredWanGateway: wiredWanGateway ?? this.wiredWanGateway,
      wiredWanMac: wiredWanMac ?? this.wiredWanMac,
      wiredWanDns: wiredWanDns ?? this.wiredWanDns,
      wiredWanDns2: wiredWanDns2 ?? this.wiredWanDns2,
      wlanWanIp: wlanWanIp ?? this.wlanWanIp,
      wlanWanNetmask: wlanWanNetmask ?? this.wlanWanNetmask,
      wlanWanGateway: wlanWanGateway ?? this.wlanWanGateway,
      wlanWanMac: wlanWanMac ?? this.wlanWanMac,
      wlanWanDns: wlanWanDns ?? this.wlanWanDns,
      wlanWanDns2: wlanWanDns2 ?? this.wlanWanDns2,
    );
  }
}
