class Vxlan {
  const Vxlan({
    this.tunnelName,
    this.remoteIP,
    this.dstport,
    this.vni,
    this.vxlanSwitch,
  });

  final String? tunnelName;
  final String? remoteIP;
  final String? dstport;
  final String? vni;
  final bool? vxlanSwitch;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Vxlan.fromJson(Map<String, dynamic> json) {
    return Vxlan(
      tunnelName: json['tunnelName']?.toString(),
      remoteIP: json['remoteIP']?.toString(),
      dstport: json['dstport']?.toString(),
      vni: json['vni']?.toString(),
      vxlanSwitch: json['vxlanSwitch'] == null
          ? null
          : _on(json['vxlanSwitch']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (tunnelName != null) {
      result['tunnelName'] = tunnelName;
    }
    if (remoteIP != null) {
      result['remoteIP'] = remoteIP;
    }
    if (dstport != null) {
      result['dstport'] = dstport;
    }
    if (vni != null) {
      result['vni'] = vni;
    }
    if (vxlanSwitch != null) {
      result['vxlanSwitch'] = vxlanSwitch == true ? '1' : '0';
    }
    return result;
  }

  Vxlan copyWith({
    String? tunnelName,
    String? remoteIP,
    String? dstport,
    String? vni,
    bool? vxlanSwitch,
  }) {
    return Vxlan(
      tunnelName: tunnelName ?? this.tunnelName,
      remoteIP: remoteIP ?? this.remoteIP,
      dstport: dstport ?? this.dstport,
      vni: vni ?? this.vni,
      vxlanSwitch: vxlanSwitch ?? this.vxlanSwitch,
    );
  }
}
