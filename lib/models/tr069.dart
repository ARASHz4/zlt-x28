class Tr069 {
  const Tr069({
    this.url,
    this.userName,
    this.passwd,
    this.tr069AuthType,
    this.connectionRequestPort,
    this.linkUserName,
    this.linkPasswd,
    this.noticeInterval,
    this.tr069ConnectStatus,
    this.enabled,
    this.acsAuthEnabled,
    this.cpeAuthEnabled,
    this.noticeEnabled,
  });

  final String? url;
  final String? userName;
  final String? passwd;
  final String? tr069AuthType;
  final String? connectionRequestPort;
  final String? linkUserName;
  final String? linkPasswd;
  final String? noticeInterval;
  final String? tr069ConnectStatus;
  final bool? enabled;
  final bool? acsAuthEnabled;
  final bool? cpeAuthEnabled;
  final bool? noticeEnabled;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Tr069.fromJson(Map<String, dynamic> json) {
    return Tr069(
      url: json['url']?.toString(),
      userName: json['userName']?.toString(),
      passwd: json['passwd']?.toString(),
      tr069AuthType: json['tr069_auth_type']?.toString(),
      connectionRequestPort: json['connectionRequestPort']?.toString(),
      linkUserName: json['linkUserName']?.toString(),
      linkPasswd: json['linkPasswd']?.toString(),
      noticeInterval: json['noticeInterval']?.toString(),
      tr069ConnectStatus: json['tr069_connect_status']?.toString(),
      enabled: json['enabled'] == null ? null : _on(json['enabled']),
      acsAuthEnabled: json['acsAuthEnabled'] == null
          ? null
          : _on(json['acsAuthEnabled']),
      cpeAuthEnabled: json['cpeAuthEnabled'] == null
          ? null
          : _on(json['cpeAuthEnabled']),
      noticeEnabled: json['noticeEnabled'] == null
          ? null
          : _on(json['noticeEnabled']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (url != null) {
      result['url'] = url;
    }
    if (userName != null) {
      result['userName'] = userName;
    }
    if (passwd != null) {
      result['passwd'] = passwd;
    }
    if (connectionRequestPort != null) {
      result['connectionRequestPort'] = connectionRequestPort;
    }
    if (linkUserName != null) {
      result['linkUserName'] = linkUserName;
    }
    if (linkPasswd != null) {
      result['linkPasswd'] = linkPasswd;
    }
    if (noticeInterval != null) {
      result['noticeInterval'] = noticeInterval;
    }
    if (enabled != null) {
      result['enabled'] = enabled == true ? '1' : '0';
    }
    if (acsAuthEnabled != null) {
      result['acsAuthEnabled'] = acsAuthEnabled == true ? '1' : '0';
    }
    if (cpeAuthEnabled != null) {
      result['cpeAuthEnabled'] = cpeAuthEnabled == true ? '1' : '0';
    }
    if (noticeEnabled != null) {
      result['noticeEnabled'] = noticeEnabled == true ? '1' : '0';
    }
    return result;
  }

  Tr069 copyWith({
    String? url,
    String? userName,
    String? passwd,
    String? tr069AuthType,
    String? connectionRequestPort,
    String? linkUserName,
    String? linkPasswd,
    String? noticeInterval,
    String? tr069ConnectStatus,
    bool? enabled,
    bool? acsAuthEnabled,
    bool? cpeAuthEnabled,
    bool? noticeEnabled,
  }) {
    return Tr069(
      url: url ?? this.url,
      userName: userName ?? this.userName,
      passwd: passwd ?? this.passwd,
      tr069AuthType: tr069AuthType ?? this.tr069AuthType,
      connectionRequestPort:
          connectionRequestPort ?? this.connectionRequestPort,
      linkUserName: linkUserName ?? this.linkUserName,
      linkPasswd: linkPasswd ?? this.linkPasswd,
      noticeInterval: noticeInterval ?? this.noticeInterval,
      tr069ConnectStatus: tr069ConnectStatus ?? this.tr069ConnectStatus,
      enabled: enabled ?? this.enabled,
      acsAuthEnabled: acsAuthEnabled ?? this.acsAuthEnabled,
      cpeAuthEnabled: cpeAuthEnabled ?? this.cpeAuthEnabled,
      noticeEnabled: noticeEnabled ?? this.noticeEnabled,
    );
  }
}
