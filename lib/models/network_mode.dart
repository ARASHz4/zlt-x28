class NetworkMode {
  const NetworkMode({
    required this.raw,
    this.success,
    this.cmd,
    this.message,
    this.networkMode,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;
  final String? networkMode;

  factory NetworkMode.fromJson(Map<String, dynamic> json) {
    return NetworkMode(
      raw: json,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      message: json['message']?.toString(),
      networkMode: json['networkMode']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
