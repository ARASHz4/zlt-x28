class Ddns {
  const Ddns({
    this.service,
    this.hostname,
    this.username,
    this.password,
    this.status,
    this.enable,
  });

  final String? service;
  final String? hostname;
  final String? username;
  final String? password;
  final String? status;
  final bool? enable;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Ddns.fromJson(Map<String, dynamic> json) {
    return Ddns(
      service: json['service']?.toString(),
      hostname: json['hostname']?.toString(),
      username: json['username']?.toString(),
      password: json['password']?.toString(),
      status: json['status']?.toString(),
      enable: json['enable'] == null ? null : _on(json['enable']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (service != null) {
      result['service'] = service;
    }
    if (hostname != null) {
      result['hostname'] = hostname;
    }
    if (username != null) {
      result['username'] = username;
    }
    if (password != null) {
      result['password'] = password;
    }
    if (status != null) {
      result['status'] = status;
    }
    if (enable != null) {
      result['enable'] = enable == true ? '1' : '0';
    }
    return result;
  }
}
