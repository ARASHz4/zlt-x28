class WirelessAdvanceResponse {
  const WirelessAdvanceResponse({
    required this.raw,
    this.success,
    this.cmd,
    this.message,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;

  factory WirelessAdvanceResponse.fromJson(Map<String, dynamic> json) {
    return WirelessAdvanceResponse(
      raw: json,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      message: json['message']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
