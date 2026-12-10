class Portal {
  const Portal({
    this.serverHostname,
    this.serverHttpPort,
    this.serverSslPort,
    this.portalPort,
    this.fragmentPortal,
    this.fragmentLogin,
    this.fragmentAuth,
    this.fragmentPath,
    this.fragmentPing,
    this.heartTime,
    this.whiteList,
    this.protalSw,
  });

  final String? serverHostname;
  final String? serverHttpPort;
  final String? serverSslPort;
  final String? portalPort;
  final String? fragmentPortal;
  final String? fragmentLogin;
  final String? fragmentAuth;
  final String? fragmentPath;
  final String? fragmentPing;
  final String? heartTime;
  final String? whiteList;
  final bool? protalSw;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Portal.fromJson(Map<String, dynamic> json) {
    return Portal(
      serverHostname: json['serverHostname']?.toString(),
      serverHttpPort: json['serverHttpPort']?.toString(),
      serverSslPort: json['serverSslPort']?.toString(),
      portalPort: json['portalPort']?.toString(),
      fragmentPortal: json['fragmentPortal']?.toString(),
      fragmentLogin: json['fragmentLogin']?.toString(),
      fragmentAuth: json['fragmentAuth']?.toString(),
      fragmentPath: json['fragmentPath']?.toString(),
      fragmentPing: json['fragmentPing']?.toString(),
      heartTime: json['heartTime']?.toString(),
      whiteList: json['whiteList']?.toString(),
      protalSw: json['protalSw'] == null ? null : _on(json['protalSw']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (serverHostname != null) {
      result['serverHostname'] = serverHostname;
    }
    if (serverHttpPort != null) {
      result['serverHttpPort'] = serverHttpPort;
    }
    if (serverSslPort != null) {
      result['serverSslPort'] = serverSslPort;
    }
    if (portalPort != null) {
      result['portalPort'] = portalPort;
    }
    if (fragmentPortal != null) {
      result['fragmentPortal'] = fragmentPortal;
    }
    if (fragmentLogin != null) {
      result['fragmentLogin'] = fragmentLogin;
    }
    if (fragmentAuth != null) {
      result['fragmentAuth'] = fragmentAuth;
    }
    if (fragmentPath != null) {
      result['fragmentPath'] = fragmentPath;
    }
    if (fragmentPing != null) {
      result['fragmentPing'] = fragmentPing;
    }
    if (heartTime != null) {
      result['heartTime'] = heartTime;
    }
    if (whiteList != null) {
      result['whiteList'] = whiteList;
    }
    if (protalSw != null) {
      result['protalSw'] = protalSw == true ? '1' : '0';
    }
    return result;
  }

  Portal copyWith({
    String? serverHostname,
    String? serverHttpPort,
    String? serverSslPort,
    String? portalPort,
    String? fragmentPortal,
    String? fragmentLogin,
    String? fragmentAuth,
    String? fragmentPath,
    String? fragmentPing,
    String? heartTime,
    String? whiteList,
    bool? protalSw,
  }) {
    return Portal(
      serverHostname: serverHostname ?? this.serverHostname,
      serverHttpPort: serverHttpPort ?? this.serverHttpPort,
      serverSslPort: serverSslPort ?? this.serverSslPort,
      portalPort: portalPort ?? this.portalPort,
      fragmentPortal: fragmentPortal ?? this.fragmentPortal,
      fragmentLogin: fragmentLogin ?? this.fragmentLogin,
      fragmentAuth: fragmentAuth ?? this.fragmentAuth,
      fragmentPath: fragmentPath ?? this.fragmentPath,
      fragmentPing: fragmentPing ?? this.fragmentPing,
      heartTime: heartTime ?? this.heartTime,
      whiteList: whiteList ?? this.whiteList,
      protalSw: protalSw ?? this.protalSw,
    );
  }
}
