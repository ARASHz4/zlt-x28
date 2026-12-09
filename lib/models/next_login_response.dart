class NextLoginResponse {
  const NextLoginResponse({
    required this.raw,
    this.success,
    this.cmd,
    this.token,
    this.buffer,
    this.nextLoginTime,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? token;
  final String? buffer;
  final String? nextLoginTime;

  factory NextLoginResponse.fromJson(Map<String, dynamic> json) {
    return NextLoginResponse(
      raw: json,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      token: json['token']?.toString(),
      buffer: json['buffer']?.toString(),
      nextLoginTime: json['netx_login_time']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
