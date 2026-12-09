class WanInfo {
  const WanInfo({required this.raw, this.success, this.cmd, this.message});

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;

  factory WanInfo.fromJson(Map<String, dynamic> json) {
    return WanInfo(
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
