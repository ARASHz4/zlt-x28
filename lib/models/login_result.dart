class LoginResult {
  const LoginResult({
    this.sessionId,
    this.token,
    this.auth,
    this.userLevel,
    this.loginFail,
    this.loginFail2,
    this.loginTimes,
    this.loginTime,
  });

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
    final result = <String, dynamic>{};
    if (sessionId != null) {
      result['sessionId'] = sessionId;
    }
    if (token != null) {
      result['token'] = token;
    }
    if (auth != null) {
      result['AUTH'] = auth;
    }
    if (userLevel != null) {
      result['user_level'] = userLevel;
    }
    if (loginFail != null) {
      result['login_fail'] = loginFail;
    }
    if (loginFail2 != null) {
      result['login_fail2'] = loginFail2;
    }
    if (loginTimes != null) {
      result['login_times'] = loginTimes;
    }
    if (loginTime != null) {
      result['login_time'] = loginTime;
    }
    return result;
  }

  String toDisplayString() {
    final lines = <String>[];
    void add(String label, Object? value) {
      if (value == null) {
        return;
      }
      final text = value.toString();
      if (text.isEmpty) {
        return;
      }
      lines.add('$label: $text');
    }

    add('sessionId', sessionId);
    add('AUTH', auth);
    add('user_level', userLevel);
    add('login_fail', loginFail);
    add('login_fail2', loginFail2);
    add('login_times', loginTimes);
    add('login_time', loginTime);
    return lines.join('\n');
  }

  LoginResult copyWith({
    String? sessionId,
    String? token,
    String? auth,
    String? userLevel,
    String? loginFail,
    String? loginFail2,
    String? loginTimes,
    String? loginTime,
  }) {
    return LoginResult(
      sessionId: sessionId ?? this.sessionId,
      token: token ?? this.token,
      auth: auth ?? this.auth,
      userLevel: userLevel ?? this.userLevel,
      loginFail: loginFail ?? this.loginFail,
      loginFail2: loginFail2 ?? this.loginFail2,
      loginTimes: loginTimes ?? this.loginTimes,
      loginTime: loginTime ?? this.loginTime,
    );
  }
}
