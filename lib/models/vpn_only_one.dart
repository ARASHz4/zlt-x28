class VpnOnlyOne {
  const VpnOnlyOne({
    this.vpnSwitch,
    this.greSwitch,
    this.l2tpv3Switch,
    this.vxlanSwitch,
    this.ipsecSwitch,
    this.ipSecConnectType,
  });

  final String? vpnSwitch;
  final String? greSwitch;
  final String? l2tpv3Switch;
  final String? vxlanSwitch;
  final String? ipsecSwitch;
  final String? ipSecConnectType;

  factory VpnOnlyOne.fromJson(Map<String, dynamic> json) {
    return VpnOnlyOne(
      vpnSwitch: json['vpn_switch']?.toString(),
      greSwitch: json['greSwitch']?.toString(),
      l2tpv3Switch: json['l2tpv3Switch']?.toString(),
      vxlanSwitch: json['vxlanSwitch']?.toString(),
      ipsecSwitch: json['ipsecSwitch']?.toString(),
      ipSecConnectType: json['ipSecConnectType']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (vpnSwitch != null) {
      result['vpn_switch'] = vpnSwitch;
    }
    if (greSwitch != null) {
      result['greSwitch'] = greSwitch;
    }
    if (l2tpv3Switch != null) {
      result['l2tpv3Switch'] = l2tpv3Switch;
    }
    if (vxlanSwitch != null) {
      result['vxlanSwitch'] = vxlanSwitch;
    }
    if (ipsecSwitch != null) {
      result['ipsecSwitch'] = ipsecSwitch;
    }
    if (ipSecConnectType != null) {
      result['ipSecConnectType'] = ipSecConnectType;
    }
    return result;
  }

  VpnOnlyOne copyWith({
    String? vpnSwitch,
    String? greSwitch,
    String? l2tpv3Switch,
    String? vxlanSwitch,
    String? ipsecSwitch,
    String? ipSecConnectType,
  }) {
    return VpnOnlyOne(
      vpnSwitch: vpnSwitch ?? this.vpnSwitch,
      greSwitch: greSwitch ?? this.greSwitch,
      l2tpv3Switch: l2tpv3Switch ?? this.l2tpv3Switch,
      vxlanSwitch: vxlanSwitch ?? this.vxlanSwitch,
      ipsecSwitch: ipsecSwitch ?? this.ipsecSwitch,
      ipSecConnectType: ipSecConnectType ?? this.ipSecConnectType,
    );
  }
}

class L2tpv3Status {
  const L2tpv3Status({this.status});

  final String? status;

  factory L2tpv3Status.fromJson(Map<String, dynamic> json) {
    return L2tpv3Status(status: json['status']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (status != null) {
      result['status'] = status;
    }
    return result;
  }

  L2tpv3Status copyWith({String? status}) {
    return L2tpv3Status(status: status ?? this.status);
  }
}
