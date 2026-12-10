class WanInfo {
  const WanInfo({
    this.wanDns1,
    this.wanGateway,
    this.wanIp,
    this.wanNetmask,
    this.wanStatus,
  });

  final String? wanDns1;
  final String? wanGateway;
  final String? wanIp;
  final String? wanNetmask;
  final String? wanStatus;

  factory WanInfo.fromJson(Map<String, dynamic> json) {
    final dns1 = json['wan_dns1']?.toString() ?? '';
    final status = json['wan_status']?.toString() ?? '';
    return WanInfo(
      wanDns1: dns1.isNotEmpty ? dns1 : (json['wan_dns']?.toString()),
      wanGateway: json['wan_gateway']?.toString(),
      wanIp: json['wan_ip']?.toString(),
      wanNetmask: json['wan_netmask']?.toString(),
      wanStatus: status.isNotEmpty
          ? status
          : (json['wired_wan_netstatus']?.toString()),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (wanDns1 != null) {
      result['wan_dns1'] = wanDns1;
    }
    if (wanGateway != null) {
      result['wan_gateway'] = wanGateway;
    }
    if (wanIp != null) {
      result['wan_ip'] = wanIp;
    }
    if (wanNetmask != null) {
      result['wan_netmask'] = wanNetmask;
    }
    if (wanStatus != null) {
      result['wan_status'] = wanStatus;
    }
    return result;
  }

  WanInfo copyWith({
    String? wanDns1,
    String? wanGateway,
    String? wanIp,
    String? wanNetmask,
    String? wanStatus,
  }) {
    return WanInfo(
      wanDns1: wanDns1 ?? this.wanDns1,
      wanGateway: wanGateway ?? this.wanGateway,
      wanIp: wanIp ?? this.wanIp,
      wanNetmask: wanNetmask ?? this.wanNetmask,
      wanStatus: wanStatus ?? this.wanStatus,
    );
  }
}
