class LanInfo {
  const LanInfo({this.lanDhcpEnable, this.lanIp, this.lanMac, this.lanNetmask});

  final String? lanDhcpEnable;
  final String? lanIp;
  final String? lanMac;
  final String? lanNetmask;

  factory LanInfo.fromJson(Map<String, dynamic> json) {
    return LanInfo(
      lanDhcpEnable: json['lan_dhcp_enable']?.toString(),
      lanIp: json['lan_ip']?.toString(),
      lanMac: json['lan_mac']?.toString(),
      lanNetmask: json['lan_netmask']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (lanDhcpEnable != null) {
      result['lan_dhcp_enable'] = lanDhcpEnable;
    }
    if (lanIp != null) {
      result['lan_ip'] = lanIp;
    }
    if (lanMac != null) {
      result['lan_mac'] = lanMac;
    }
    if (lanNetmask != null) {
      result['lan_netmask'] = lanNetmask;
    }
    return result;
  }

  LanInfo copyWith({
    String? lanDhcpEnable,
    String? lanIp,
    String? lanMac,
    String? lanNetmask,
  }) {
    return LanInfo(
      lanDhcpEnable: lanDhcpEnable ?? this.lanDhcpEnable,
      lanIp: lanIp ?? this.lanIp,
      lanMac: lanMac ?? this.lanMac,
      lanNetmask: lanNetmask ?? this.lanNetmask,
    );
  }
}
