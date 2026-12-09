class LoginResult {
  const LoginResult({
    required this.raw,
    this.success,
    this.cmd,
    this.message,
    this.sessionId,
    this.token,
    this.auth,
    this.userLevel,
    this.loginFail,
    this.loginFail2,
    this.loginTimes,
    this.loginTime,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;
  final String? sessionId;
  final String? token;
  final String? auth;
  final String? userLevel;
  final String? loginFail;
  final String? loginFail2;
  final String? loginTimes;
  final String? loginTime;

  factory LoginResult.fromJson(Map<String, dynamic> json) {
    return LoginResult(
      raw: json,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      message: json['message']?.toString(),
      sessionId: json['sessionId']?.toString(),
      token: json['token']?.toString(),
      auth: json['AUTH']?.toString(),
      userLevel: json['user_level']?.toString(),
      loginFail: json['login_fail']?.toString(),
      loginFail2: json['login_fail2']?.toString(),
      loginTimes: json['login_times']?.toString(),
      loginTime: json['login_time']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }

  String toDisplayString() {
    final lines = <String>[];
    void add(String label, Object? value) {
      if (value == null) return;
      final s = value.toString();
      if (s.isEmpty) return;
      lines.add('$label: $s');
    }

    add('success', success);
    add('cmd', cmd);
    add('message', message);
    add('sessionId', sessionId);
    add('AUTH', auth);
    add('user_level', userLevel);
    add('login_fail', loginFail);
    add('login_fail2', loginFail2);
    add('login_times', loginTimes);
    add('login_time', loginTime);

    if (lines.isEmpty) return raw.toString();
    return lines.join('\n');
  }
}
