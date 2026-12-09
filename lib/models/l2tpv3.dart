class L2tpv3 {
  const L2tpv3({required this.raw, this.success, this.cmd, this.message});

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;

  factory L2tpv3.fromJson(Map<String, dynamic> json) {
    return L2tpv3(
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
