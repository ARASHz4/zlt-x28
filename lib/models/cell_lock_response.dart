class CellLockResponse {
  const CellLockResponse({
    required this.raw,
    this.success,
    this.cmd,
    this.message,
    this.lteLockSw,
    this.lteLockFreq,
    this.lteLockPci,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;
  final String? lteLockSw;
  final String? lteLockFreq;
  final String? lteLockPci;

  factory CellLockResponse.fromJson(Map<String, dynamic> json) {
    return CellLockResponse(
      raw: json,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      message: json['message']?.toString(),
      lteLockSw: json['lte_lock_sw']?.toString(),
      lteLockFreq: json['lte_lock_freq']?.toString(),
      lteLockPci: json['lte_lock_pci']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
