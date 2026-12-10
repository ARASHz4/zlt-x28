class NextLogin {
  const NextLogin({this.token, this.buffer, this.nextLoginTime});

  final String? token;
  final String? buffer;
  final String? nextLoginTime;

  factory NextLogin.fromJson(Map<String, dynamic> json) {
    return NextLogin(
      token: json['token']?.toString(),
      buffer: json['buffer']?.toString(),
      nextLoginTime: json['netx_login_time']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (token != null) {
      result['token'] = token;
    }
    if (buffer != null) {
      result['buffer'] = buffer;
    }
    if (nextLoginTime != null) {
      result['netx_login_time'] = nextLoginTime;
    }
    return result;
  }

  NextLogin copyWith({String? token, String? buffer, String? nextLoginTime}) {
    return NextLogin(
      token: token ?? this.token,
      buffer: buffer ?? this.buffer,
      nextLoginTime: nextLoginTime ?? this.nextLoginTime,
    );
  }
}
