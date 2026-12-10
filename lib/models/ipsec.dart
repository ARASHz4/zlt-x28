class Ipsec {
  const Ipsec({
    this.ruleName,
    this.connectType,
    this.mtu,
    this.localIp,
    this.localSubnetIp,
    this.localMask,
    this.peerIp,
    this.peerSubnetIp,
    this.peerMask,
    this.ikeVersion,
    this.ikeEncrypt,
    this.ikeDic,
    this.encrypt,
    this.dic,
    this.group,
    this.ikeGroup,
    this.lifeTime,
    this.ikeLifeTime,
    this.ikeDpddelay,
    this.ikeDpdtimeout,
    this.localId,
    this.peerId,
    this.preshare,
    this.vpnMode,
    this.ipsecSwitch,
    this.ikeDpdSwitch,
    this.vpnSwitch,
  });

  final String? ruleName;
  final String? connectType;
  final String? mtu;
  final String? localIp;
  final String? localSubnetIp;
  final String? localMask;
  final String? peerIp;
  final String? peerSubnetIp;
  final String? peerMask;
  final String? ikeVersion;
  final String? ikeEncrypt;
  final String? ikeDic;
  final String? encrypt;
  final String? dic;
  final String? group;
  final String? ikeGroup;
  final String? lifeTime;
  final String? ikeLifeTime;
  final String? ikeDpddelay;
  final String? ikeDpdtimeout;
  final String? localId;
  final String? peerId;
  final String? preshare;
  final String? vpnMode;
  final bool? ipsecSwitch;
  final bool? ikeDpdSwitch;
  final bool? vpnSwitch;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Ipsec.fromJson(Map<String, dynamic> json) {
    return Ipsec(
      ruleName: json['ruleName']?.toString(),
      connectType: json['connectType']?.toString(),
      mtu: json['mtu']?.toString(),
      localIp: json['localIp']?.toString(),
      localSubnetIp: json['localSubnetIp']?.toString(),
      localMask: json['localMask']?.toString(),
      peerIp: json['peerIp']?.toString(),
      peerSubnetIp: json['peerSubnetIp']?.toString(),
      peerMask: json['peerMask']?.toString(),
      ikeVersion: json['ikeVersion']?.toString(),
      ikeEncrypt: json['ikeEncrypt']?.toString(),
      ikeDic: json['ikeDic']?.toString(),
      encrypt: json['encrypt']?.toString(),
      dic: json['dic']?.toString(),
      group: json['group']?.toString(),
      ikeGroup: json['ikeGroup']?.toString(),
      lifeTime: json['lifeTime']?.toString(),
      ikeLifeTime: json['ikeLifeTime']?.toString(),
      ikeDpddelay: json['ikeDpddelay']?.toString(),
      ikeDpdtimeout: json['ikeDpdtimeout']?.toString(),
      localId: json['localId']?.toString(),
      peerId: json['peerId']?.toString(),
      preshare: json['preshare']?.toString(),
      vpnMode: json['vpnMode']?.toString(),
      ipsecSwitch: json['ipsecSwitch'] == null
          ? null
          : _on(json['ipsecSwitch']),
      ikeDpdSwitch: json['ikeDpdSwitch'] == null
          ? null
          : _on(json['ikeDpdSwitch']),
      vpnSwitch: json['vpnSwitch'] == null ? null : _on(json['vpnSwitch']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ruleName != null) {
      result['ruleName'] = ruleName;
    }
    if (connectType != null) {
      result['connectType'] = connectType;
    }
    if (mtu != null) {
      result['mtu'] = mtu;
    }
    if (localIp != null) {
      result['localIp'] = localIp;
    }
    if (localSubnetIp != null) {
      result['localSubnetIp'] = localSubnetIp;
    }
    if (localMask != null) {
      result['localMask'] = localMask;
    }
    if (peerIp != null) {
      result['peerIp'] = peerIp;
    }
    if (peerSubnetIp != null) {
      result['peerSubnetIp'] = peerSubnetIp;
    }
    if (peerMask != null) {
      result['peerMask'] = peerMask;
    }
    if (ikeVersion != null) {
      result['ikeVersion'] = ikeVersion;
    }
    if (ikeEncrypt != null) {
      result['ikeEncrypt'] = ikeEncrypt;
    }
    if (ikeDic != null) {
      result['ikeDic'] = ikeDic;
    }
    if (encrypt != null) {
      result['encrypt'] = encrypt;
    }
    if (dic != null) {
      result['dic'] = dic;
    }
    if (group != null) {
      result['group'] = group;
    }
    if (ikeGroup != null) {
      result['ikeGroup'] = ikeGroup;
    }
    if (lifeTime != null) {
      result['lifeTime'] = lifeTime;
    }
    if (ikeLifeTime != null) {
      result['ikeLifeTime'] = ikeLifeTime;
    }
    if (ikeDpddelay != null) {
      result['ikeDpddelay'] = ikeDpddelay;
    }
    if (ikeDpdtimeout != null) {
      result['ikeDpdtimeout'] = ikeDpdtimeout;
    }
    if (localId != null) {
      result['localId'] = localId;
    }
    if (peerId != null) {
      result['peerId'] = peerId;
    }
    if (preshare != null) {
      result['preshare'] = preshare;
    }
    if (vpnMode != null) {
      result['vpnMode'] = vpnMode;
    }
    if (ipsecSwitch != null) {
      result['ipsecSwitch'] = ipsecSwitch == true ? '1' : '0';
    }
    if (ikeDpdSwitch != null) {
      result['ikeDpdSwitch'] = ikeDpdSwitch == true ? '1' : '0';
    }
    if (vpnSwitch != null) {
      result['vpnSwitch'] = vpnSwitch == true ? '1' : '0';
    }
    return result;
  }

  Ipsec copyWith({
    String? ruleName,
    String? connectType,
    String? mtu,
    String? localIp,
    String? localSubnetIp,
    String? localMask,
    String? peerIp,
    String? peerSubnetIp,
    String? peerMask,
    String? ikeVersion,
    String? ikeEncrypt,
    String? ikeDic,
    String? encrypt,
    String? dic,
    String? group,
    String? ikeGroup,
    String? lifeTime,
    String? ikeLifeTime,
    String? ikeDpddelay,
    String? ikeDpdtimeout,
    String? localId,
    String? peerId,
    String? preshare,
    String? vpnMode,
    bool? ipsecSwitch,
    bool? ikeDpdSwitch,
    bool? vpnSwitch,
  }) {
    return Ipsec(
      ruleName: ruleName ?? this.ruleName,
      connectType: connectType ?? this.connectType,
      mtu: mtu ?? this.mtu,
      localIp: localIp ?? this.localIp,
      localSubnetIp: localSubnetIp ?? this.localSubnetIp,
      localMask: localMask ?? this.localMask,
      peerIp: peerIp ?? this.peerIp,
      peerSubnetIp: peerSubnetIp ?? this.peerSubnetIp,
      peerMask: peerMask ?? this.peerMask,
      ikeVersion: ikeVersion ?? this.ikeVersion,
      ikeEncrypt: ikeEncrypt ?? this.ikeEncrypt,
      ikeDic: ikeDic ?? this.ikeDic,
      encrypt: encrypt ?? this.encrypt,
      dic: dic ?? this.dic,
      group: group ?? this.group,
      ikeGroup: ikeGroup ?? this.ikeGroup,
      lifeTime: lifeTime ?? this.lifeTime,
      ikeLifeTime: ikeLifeTime ?? this.ikeLifeTime,
      ikeDpddelay: ikeDpddelay ?? this.ikeDpddelay,
      ikeDpdtimeout: ikeDpdtimeout ?? this.ikeDpdtimeout,
      localId: localId ?? this.localId,
      peerId: peerId ?? this.peerId,
      preshare: preshare ?? this.preshare,
      vpnMode: vpnMode ?? this.vpnMode,
      ipsecSwitch: ipsecSwitch ?? this.ipsecSwitch,
      ikeDpdSwitch: ikeDpdSwitch ?? this.ikeDpdSwitch,
      vpnSwitch: vpnSwitch ?? this.vpnSwitch,
    );
  }
}
