class LanInfo {
  const LanInfo({
    this.lanDhcpEnable,
    this.lanIp,
    this.lanMac,
    this.lanNetmask,
    this.dhcpStartIp,
    this.dhcpEndIp,
    this.lanRealIface,
  });

  final String? lanDhcpEnable;
  final String? lanIp;
  final String? lanMac;
  final String? lanNetmask;
  final String? dhcpStartIp;
  final String? dhcpEndIp;
  final String? lanRealIface;

  factory LanInfo.fromJson(Map<String, dynamic> json) {
    return LanInfo(
      lanDhcpEnable: json['lan_dhcp_enable']?.toString(),
      lanIp: json['lan_ip']?.toString(),
      lanMac: json['lan_mac']?.toString(),
      lanNetmask: json['lan_netmask']?.toString(),
      dhcpStartIp: json['dhcp_start_ip']?.toString(),
      dhcpEndIp: json['dhcp_end_ip']?.toString(),
      lanRealIface: json['lan_real_iface']?.toString(),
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
    if (dhcpStartIp != null) {
      result['dhcp_start_ip'] = dhcpStartIp;
    }
    if (dhcpEndIp != null) {
      result['dhcp_end_ip'] = dhcpEndIp;
    }
    if (lanRealIface != null) {
      result['lan_real_iface'] = lanRealIface;
    }
    return result;
  }

  LanInfo copyWith({
    String? lanDhcpEnable,
    String? lanIp,
    String? lanMac,
    String? lanNetmask,
    String? dhcpStartIp,
    String? dhcpEndIp,
    String? lanRealIface,
  }) {
    return LanInfo(
      lanDhcpEnable: lanDhcpEnable ?? this.lanDhcpEnable,
      lanIp: lanIp ?? this.lanIp,
      lanMac: lanMac ?? this.lanMac,
      lanNetmask: lanNetmask ?? this.lanNetmask,
      dhcpStartIp: dhcpStartIp ?? this.dhcpStartIp,
      dhcpEndIp: dhcpEndIp ?? this.dhcpEndIp,
      lanRealIface: lanRealIface ?? this.lanRealIface,
    );
  }
}
