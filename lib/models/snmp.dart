class Snmp {
  const Snmp({
    this.port,
    this.trapPort,
    this.readCommunity,
    this.writeCommunity,
    this.authType,
    this.authUsername,
    this.authPass,
    this.privType,
    this.privPass,
    this.trapIp,
    this.enable,
  });

  final String? port;
  final String? trapPort;
  final String? readCommunity;
  final String? writeCommunity;
  final String? authType;
  final String? authUsername;
  final String? authPass;
  final String? privType;
  final String? privPass;
  final String? trapIp;
  final bool? enable;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Snmp.fromJson(Map<String, dynamic> json) {
    return Snmp(
      port: json['port']?.toString(),
      trapPort: json['trapPort']?.toString(),
      readCommunity: json['readCommunity']?.toString(),
      writeCommunity: json['writeCommunity']?.toString(),
      authType: json['authType']?.toString(),
      authUsername: json['authUsername']?.toString(),
      authPass: json['authPass']?.toString(),
      privType: json['privType']?.toString(),
      privPass: json['privPass']?.toString(),
      trapIp: json['trapIp']?.toString(),
      enable: json['enable'] == null ? null : _on(json['enable']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (port != null) {
      result['port'] = port;
    }
    if (trapPort != null) {
      result['trapPort'] = trapPort;
    }
    if (readCommunity != null) {
      result['readCommunity'] = readCommunity;
    }
    if (writeCommunity != null) {
      result['writeCommunity'] = writeCommunity;
    }
    if (authType != null) {
      result['authType'] = authType;
    }
    if (authUsername != null) {
      result['authUsername'] = authUsername;
    }
    if (authPass != null) {
      result['authPass'] = authPass;
    }
    if (privType != null) {
      result['privType'] = privType;
    }
    if (privPass != null) {
      result['privPass'] = privPass;
    }
    if (trapIp != null) {
      result['trapIp'] = trapIp;
    }
    if (enable != null) {
      result['enable'] = enable == true ? '1' : '0';
    }
    return result;
  }

  Snmp copyWith({
    String? port,
    String? trapPort,
    String? readCommunity,
    String? writeCommunity,
    String? authType,
    String? authUsername,
    String? authPass,
    String? privType,
    String? privPass,
    String? trapIp,
    bool? enable,
  }) {
    return Snmp(
      port: port ?? this.port,
      trapPort: trapPort ?? this.trapPort,
      readCommunity: readCommunity ?? this.readCommunity,
      writeCommunity: writeCommunity ?? this.writeCommunity,
      authType: authType ?? this.authType,
      authUsername: authUsername ?? this.authUsername,
      authPass: authPass ?? this.authPass,
      privType: privType ?? this.privType,
      privPass: privPass ?? this.privPass,
      trapIp: trapIp ?? this.trapIp,
      enable: enable ?? this.enable,
    );
  }
}
