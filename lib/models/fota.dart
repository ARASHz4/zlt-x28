class Fota {
  const Fota({
    this.url,
    this.username,
    this.password,
    this.serverRule,
    this.checkTime,
    this.idleTime,
    this.backupUrl,
    this.fotaSwitch,
  });

  final String? url;
  final String? username;
  final String? password;
  final String? serverRule;
  final String? checkTime;
  final String? idleTime;
  final String? backupUrl;
  final bool? fotaSwitch;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Fota.fromJson(Map<String, dynamic> json) {
    return Fota(
      url: json['url']?.toString(),
      username: json['username']?.toString(),
      password: json['password']?.toString(),
      serverRule: json['serverRule']?.toString(),
      checkTime: json['checkTime']?.toString(),
      idleTime: json['idleTime']?.toString(),
      backupUrl: json['backupUrl']?.toString(),
      fotaSwitch: json['fotaSwitch'] == null ? null : _on(json['fotaSwitch']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (url != null) {
      result['url'] = url;
    }
    if (username != null) {
      result['username'] = username;
    }
    if (password != null) {
      result['password'] = password;
    }
    if (serverRule != null) {
      result['serverRule'] = serverRule;
    }
    if (checkTime != null) {
      result['checkTime'] = checkTime;
    }
    if (idleTime != null) {
      result['idleTime'] = idleTime;
    }
    if (backupUrl != null) {
      result['backupUrl'] = backupUrl;
    }
    if (fotaSwitch != null) {
      result['fotaSwitch'] = fotaSwitch == true ? '1' : '0';
    }
    return result;
  }

  Fota copyWith({
    String? url,
    String? username,
    String? password,
    String? serverRule,
    String? checkTime,
    String? idleTime,
    String? backupUrl,
    bool? fotaSwitch,
  }) {
    return Fota(
      url: url ?? this.url,
      username: username ?? this.username,
      password: password ?? this.password,
      serverRule: serverRule ?? this.serverRule,
      checkTime: checkTime ?? this.checkTime,
      idleTime: idleTime ?? this.idleTime,
      backupUrl: backupUrl ?? this.backupUrl,
      fotaSwitch: fotaSwitch ?? this.fotaSwitch,
    );
  }
}
