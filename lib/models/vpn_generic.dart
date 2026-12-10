class VpnGeneric {
  const VpnGeneric({
    this.vpnMode,
    this.vpnUrl,
    this.vpnPeerIp,
    this.vpnLocalIp,
    this.vpnMtu,
    this.vpnDefualt,
    this.username,
    this.passwd,
    this.presharedKey,
    this.lnsTunnelName,
    this.lnsChallengePass,
    this.lacLocalIp,
    this.lacTunnelName,
    this.lacChallengePass,
    this.vpnStatus,
    this.vpnIpsecStatus,
    this.vpnSwitch,
    this.vpnNat,
    this.lnsAuthEnable,
    this.lacAuthEnable,
    this.lnsCheckup,
    this.ipSec,
  });

  final String? vpnMode;
  final String? vpnUrl;
  final String? vpnPeerIp;
  final String? vpnLocalIp;
  final String? vpnMtu;
  final String? vpnDefualt;
  final String? username;
  final String? passwd;
  final String? presharedKey;
  final String? lnsTunnelName;
  final String? lnsChallengePass;
  final String? lacLocalIp;
  final String? lacTunnelName;
  final String? lacChallengePass;
  final String? vpnStatus;
  final String? vpnIpsecStatus;
  final bool? vpnSwitch;
  final bool? vpnNat;
  final bool? lnsAuthEnable;
  final bool? lacAuthEnable;
  final bool? lnsCheckup;
  final bool? ipSec;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory VpnGeneric.fromJson(Map<String, dynamic> json) {
    return VpnGeneric(
      vpnMode: json['vpn_mode']?.toString(),
      vpnUrl: json['vpn_url']?.toString(),
      vpnPeerIp: json['vpn_peer_ip']?.toString(),
      vpnLocalIp: json['vpn_local_ip']?.toString(),
      vpnMtu: json['vpn_mtu']?.toString(),
      vpnDefualt: json['vpn_defualt']?.toString(),
      username: json['username']?.toString(),
      passwd: json['passwd']?.toString(),
      presharedKey: json['presharedKey']?.toString(),
      lnsTunnelName: json['lns_tunnel_name']?.toString(),
      lnsChallengePass: json['lns_challenge_pass']?.toString(),
      lacLocalIp: json['lac_local_ip']?.toString(),
      lacTunnelName: json['lac_tunnel_name']?.toString(),
      lacChallengePass: json['lac_challenge_pass']?.toString(),
      vpnStatus: json['vpn_status']?.toString(),
      vpnIpsecStatus: json['vpn_ipsec_status']?.toString(),
      vpnSwitch: json['vpn_switch'] == null ? null : _on(json['vpn_switch']),
      vpnNat: json['vpn_nat'] == null ? null : _on(json['vpn_nat']),
      lnsAuthEnable: json['lns_auth_enable'] == null
          ? null
          : _on(json['lns_auth_enable']),
      lacAuthEnable: json['lac_auth_enable'] == null
          ? null
          : _on(json['lac_auth_enable']),
      lnsCheckup: json['lnsCheckup'] == null ? null : _on(json['lnsCheckup']),
      ipSec: json['IPSec'] == null ? null : _on(json['IPSec']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (vpnMode != null) {
      result['vpn_mode'] = vpnMode;
    }
    if (vpnUrl != null) {
      result['vpn_url'] = vpnUrl;
    }
    if (vpnPeerIp != null) {
      result['vpn_peer_ip'] = vpnPeerIp;
    }
    if (vpnLocalIp != null) {
      result['vpn_local_ip'] = vpnLocalIp;
    }
    if (vpnMtu != null) {
      result['vpn_mtu'] = vpnMtu;
    }
    if (vpnDefualt != null) {
      result['vpn_defualt'] = vpnDefualt;
    }
    if (username != null) {
      result['username'] = username;
    }
    if (passwd != null) {
      result['passwd'] = passwd;
    }
    if (presharedKey != null) {
      result['presharedKey'] = presharedKey;
    }
    if (lnsTunnelName != null) {
      result['lns_tunnel_name'] = lnsTunnelName;
    }
    if (lnsChallengePass != null) {
      result['lns_challenge_pass'] = lnsChallengePass;
    }
    if (lacLocalIp != null) {
      result['lac_local_ip'] = lacLocalIp;
    }
    if (lacTunnelName != null) {
      result['lac_tunnel_name'] = lacTunnelName;
    }
    if (lacChallengePass != null) {
      result['lac_challenge_pass'] = lacChallengePass;
    }
    if (vpnStatus != null) {
      result['vpn_status'] = vpnStatus;
    }
    if (vpnIpsecStatus != null) {
      result['vpn_ipsec_status'] = vpnIpsecStatus;
    }
    if (vpnSwitch != null) {
      result['vpn_switch'] = vpnSwitch == true ? '1' : '0';
    }
    if (vpnNat != null) {
      result['vpn_nat'] = vpnNat == true ? '1' : '0';
    }
    if (lnsAuthEnable != null) {
      result['lns_auth_enable'] = lnsAuthEnable == true ? '1' : '0';
    }
    if (lacAuthEnable != null) {
      result['lac_auth_enable'] = lacAuthEnable == true ? '1' : '0';
    }
    if (lnsCheckup != null) {
      result['lnsCheckup'] = lnsCheckup == true ? '1' : '0';
    }
    if (ipSec != null) {
      result['IPSec'] = ipSec == true ? '1' : '0';
    }
    return result;
  }

  VpnGeneric copyWith({
    String? vpnMode,
    String? vpnUrl,
    String? vpnPeerIp,
    String? vpnLocalIp,
    String? vpnMtu,
    String? vpnDefualt,
    String? username,
    String? passwd,
    String? presharedKey,
    String? lnsTunnelName,
    String? lnsChallengePass,
    String? lacLocalIp,
    String? lacTunnelName,
    String? lacChallengePass,
    String? vpnStatus,
    String? vpnIpsecStatus,
    bool? vpnSwitch,
    bool? vpnNat,
    bool? lnsAuthEnable,
    bool? lacAuthEnable,
    bool? lnsCheckup,
    bool? ipSec,
  }) {
    return VpnGeneric(
      vpnMode: vpnMode ?? this.vpnMode,
      vpnUrl: vpnUrl ?? this.vpnUrl,
      vpnPeerIp: vpnPeerIp ?? this.vpnPeerIp,
      vpnLocalIp: vpnLocalIp ?? this.vpnLocalIp,
      vpnMtu: vpnMtu ?? this.vpnMtu,
      vpnDefualt: vpnDefualt ?? this.vpnDefualt,
      username: username ?? this.username,
      passwd: passwd ?? this.passwd,
      presharedKey: presharedKey ?? this.presharedKey,
      lnsTunnelName: lnsTunnelName ?? this.lnsTunnelName,
      lnsChallengePass: lnsChallengePass ?? this.lnsChallengePass,
      lacLocalIp: lacLocalIp ?? this.lacLocalIp,
      lacTunnelName: lacTunnelName ?? this.lacTunnelName,
      lacChallengePass: lacChallengePass ?? this.lacChallengePass,
      vpnStatus: vpnStatus ?? this.vpnStatus,
      vpnIpsecStatus: vpnIpsecStatus ?? this.vpnIpsecStatus,
      vpnSwitch: vpnSwitch ?? this.vpnSwitch,
      vpnNat: vpnNat ?? this.vpnNat,
      lnsAuthEnable: lnsAuthEnable ?? this.lnsAuthEnable,
      lacAuthEnable: lacAuthEnable ?? this.lacAuthEnable,
      lnsCheckup: lnsCheckup ?? this.lnsCheckup,
      ipSec: ipSec ?? this.ipSec,
    );
  }
}
