class Tr369 {
  const Tr369({
    this.url,
    this.port,
    this.loginName,
    this.loginPsw,
    this.version,
    this.tr369Version,
    this.transProto,
    this.mtp,
    this.publishTopic,
    this.publishTopicFormat,
    this.subscriTopic,
    this.subscriTopicFormat,
    this.endPointID,
    this.enabled,
  });

  final String? url;
  final String? port;
  final String? loginName;
  final String? loginPsw;
  final String? version;
  final String? tr369Version;
  final String? transProto;
  final String? mtp;
  final String? publishTopic;
  final String? publishTopicFormat;
  final String? subscriTopic;
  final String? subscriTopicFormat;
  final String? endPointID;
  final bool? enabled;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Tr369.fromJson(Map<String, dynamic> json) {
    return Tr369(
      url: json['url']?.toString(),
      port: json['port']?.toString(),
      loginName: json['loginName']?.toString(),
      loginPsw: json['loginPsw']?.toString(),
      version: json['version']?.toString(),
      tr369Version: json['tr369_version']?.toString(),
      transProto: json['transProto']?.toString(),
      mtp: json['mtp']?.toString(),
      publishTopic: json['publishTopic']?.toString(),
      publishTopicFormat: json['publishTopicFormat']?.toString(),
      subscriTopic: json['subscriTopic']?.toString(),
      subscriTopicFormat: json['subscriTopicFormat']?.toString(),
      endPointID: json['endPointID']?.toString(),
      enabled: json['enabled'] == null ? null : _on(json['enabled']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (url != null) {
      result['url'] = url;
    }
    if (port != null) {
      result['port'] = port;
    }
    if (loginName != null) {
      result['loginName'] = loginName;
    }
    if (loginPsw != null) {
      result['loginPsw'] = loginPsw;
    }
    if (version != null) {
      result['version'] = version;
    }
    if (tr369Version != null) {
      result['tr369_version'] = tr369Version;
    }
    if (transProto != null) {
      result['transProto'] = transProto;
    }
    if (mtp != null) {
      result['mtp'] = mtp;
    }
    if (publishTopic != null) {
      result['publishTopic'] = publishTopic;
    }
    if (publishTopicFormat != null) {
      result['publishTopicFormat'] = publishTopicFormat;
    }
    if (subscriTopic != null) {
      result['subscriTopic'] = subscriTopic;
    }
    if (subscriTopicFormat != null) {
      result['subscriTopicFormat'] = subscriTopicFormat;
    }
    if (endPointID != null) {
      result['endPointID'] = endPointID;
    }
    if (enabled != null) {
      result['enabled'] = enabled == true ? '1' : '0';
    }
    return result;
  }

  Tr369 copyWith({
    String? url,
    String? port,
    String? loginName,
    String? loginPsw,
    String? version,
    String? tr369Version,
    String? transProto,
    String? mtp,
    String? publishTopic,
    String? publishTopicFormat,
    String? subscriTopic,
    String? subscriTopicFormat,
    String? endPointID,
    bool? enabled,
  }) {
    return Tr369(
      url: url ?? this.url,
      port: port ?? this.port,
      loginName: loginName ?? this.loginName,
      loginPsw: loginPsw ?? this.loginPsw,
      version: version ?? this.version,
      tr369Version: tr369Version ?? this.tr369Version,
      transProto: transProto ?? this.transProto,
      mtp: mtp ?? this.mtp,
      publishTopic: publishTopic ?? this.publishTopic,
      publishTopicFormat: publishTopicFormat ?? this.publishTopicFormat,
      subscriTopic: subscriTopic ?? this.subscriTopic,
      subscriTopicFormat: subscriTopicFormat ?? this.subscriTopicFormat,
      endPointID: endPointID ?? this.endPointID,
      enabled: enabled ?? this.enabled,
    );
  }
}
