class ResetLoginTimeResponse {
  const ResetLoginTimeResponse({
    required this.raw,
    this.success,
    this.cmd,
    this.token,
    this.message,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? token;
  final String? message;

  factory ResetLoginTimeResponse.fromJson(Map<String, dynamic> json) {
    return ResetLoginTimeResponse(
      raw: json,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      token: json['token']?.toString(),
      message: json['message']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
