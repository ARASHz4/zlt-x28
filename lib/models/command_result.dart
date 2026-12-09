class CommandResult {
  const CommandResult({
    required this.raw,
    this.success,
    this.cmd,
    this.message,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;

  static CommandResult? fromJson(Map<String, dynamic> json) {
    try {
      return CommandResult(
        raw: json,
        success: json['success'] is bool ? json['success'] as bool : null,
        cmd: json['cmd'] is int
            ? json['cmd'] as int
            : int.tryParse(json['cmd']?.toString() ?? ''),
        message: json['message']?.toString(),
      );
    } catch (_) {
      return null;
    }
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
