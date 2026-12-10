class Tr069 {
  const Tr069({
    this.url,
    this.userName,
    this.passwd,
    this.apn,
    this.tr069AuthType,
    this.tr069Version,
    this.connectionRequestPort,
    this.linkUserName,
    this.linkPasswd,
    this.caFile,
    this.caPwd,
    this.noticeInterval,
    this.editDisabled,
    this.needCa,
    this.tr069ConnectStatus,
    this.enabled,
    this.acsAuthEnabled,
    this.cpeAuthEnabled,
    this.autoUpdate,
    this.noticeEnabled,
  });

  final String? url;
  final String? userName;
  final String? passwd;
  final String? apn;
  final String? tr069AuthType;
  final String? tr069Version;
  final String? connectionRequestPort;
  final String? linkUserName;
  final String? linkPasswd;
  final String? caFile;
  final String? caPwd;
  final String? noticeInterval;
  final String? editDisabled;
  final String? needCa;
  final String? tr069ConnectStatus;
  final bool? enabled;
  final bool? acsAuthEnabled;
  final bool? cpeAuthEnabled;
  final bool? autoUpdate;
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
      apn: json['apn']?.toString(),
      tr069AuthType: json['tr069_auth_type']?.toString(),
      tr069Version: json['tr069_version']?.toString(),
      connectionRequestPort: json['connectionRequestPort']?.toString(),
      linkUserName: json['linkUserName']?.toString(),
      linkPasswd: json['linkPasswd']?.toString(),
      caFile: json['caFile']?.toString(),
      caPwd: json['caPwd']?.toString(),
      noticeInterval: json['noticeInterval']?.toString(),
      editDisabled: json['editDisabled']?.toString(),
      needCa: json['needCa']?.toString(),
      tr069ConnectStatus: json['tr069_connect_status']?.toString(),
      enabled: json['enabled'] == null ? null : _on(json['enabled']),
      acsAuthEnabled: json['acsAuthEnabled'] == null
          ? null
          : _on(json['acsAuthEnabled']),
      cpeAuthEnabled: json['cpeAuthEnabled'] == null
          ? null
          : _on(json['cpeAuthEnabled']),
      autoUpdate: json['autoUpdate'] == null ? null : _on(json['autoUpdate']),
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
    if (apn != null) {
      result['apn'] = apn;
    }
    if (tr069AuthType != null) {
      result['tr069_auth_type'] = tr069AuthType;
    }
    if (tr069Version != null) {
      result['tr069_version'] = tr069Version;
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
    if (caFile != null) {
      result['caFile'] = caFile;
    }
    if (caPwd != null) {
      result['caPwd'] = caPwd;
    }
    if (noticeInterval != null) {
      result['noticeInterval'] = noticeInterval;
    }
    if (editDisabled != null) {
      result['editDisabled'] = editDisabled;
    }
    if (needCa != null) {
      result['needCa'] = needCa;
    }
    if (tr069ConnectStatus != null) {
      result['tr069_connect_status'] = tr069ConnectStatus;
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
    if (autoUpdate != null) {
      result['autoUpdate'] = autoUpdate == true ? '1' : '0';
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
    String? apn,
    String? tr069AuthType,
    String? tr069Version,
    String? connectionRequestPort,
    String? linkUserName,
    String? linkPasswd,
    String? caFile,
    String? caPwd,
    String? noticeInterval,
    String? editDisabled,
    String? needCa,
    String? tr069ConnectStatus,
    bool? enabled,
    bool? acsAuthEnabled,
    bool? cpeAuthEnabled,
    bool? autoUpdate,
    bool? noticeEnabled,
  }) {
    return Tr069(
      url: url ?? this.url,
      userName: userName ?? this.userName,
      passwd: passwd ?? this.passwd,
      apn: apn ?? this.apn,
      tr069AuthType: tr069AuthType ?? this.tr069AuthType,
      tr069Version: tr069Version ?? this.tr069Version,
      connectionRequestPort:
          connectionRequestPort ?? this.connectionRequestPort,
      linkUserName: linkUserName ?? this.linkUserName,
      linkPasswd: linkPasswd ?? this.linkPasswd,
      caFile: caFile ?? this.caFile,
      caPwd: caPwd ?? this.caPwd,
      noticeInterval: noticeInterval ?? this.noticeInterval,
      editDisabled: editDisabled ?? this.editDisabled,
      needCa: needCa ?? this.needCa,
      tr069ConnectStatus: tr069ConnectStatus ?? this.tr069ConnectStatus,
      enabled: enabled ?? this.enabled,
      acsAuthEnabled: acsAuthEnabled ?? this.acsAuthEnabled,
      cpeAuthEnabled: cpeAuthEnabled ?? this.cpeAuthEnabled,
      autoUpdate: autoUpdate ?? this.autoUpdate,
      noticeEnabled: noticeEnabled ?? this.noticeEnabled,
    );
  }
}
