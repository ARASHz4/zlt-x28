class BandLockResponse {
  const BandLockResponse({
    required this.raw,
    this.success,
    this.cmd,
    this.message,
    this.band4gSwitch,
    this.lockBand4g,
    this.band5gSwitch,
    this.lockBand5g,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;
  final String? band4gSwitch;
  final String? lockBand4g;
  final String? band5gSwitch;
  final String? lockBand5g;

  factory BandLockResponse.fromJson(Map<String, dynamic> json) {
    return BandLockResponse(
      raw: json,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      message: json['message']?.toString(),
      band4gSwitch: json['band_4g_switch']?.toString(),
      lockBand4g: json['lock_band_4g']?.toString(),
      band5gSwitch: json['band_5g_switch']?.toString(),
      lockBand5g: json['lock_band_5g']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
