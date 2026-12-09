class AtCommandResponse {
  const AtCommandResponse({
    required this.raw,
    this.success,
    this.cmd,
    this.message,
    this.flag,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;
  final String? flag;

  factory AtCommandResponse.fromJson(Map<String, dynamic> json) {
    return AtCommandResponse(
      raw: json,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      message: json['message']?.toString(),
      flag: json['flag']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
