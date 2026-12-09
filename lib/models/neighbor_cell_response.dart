class NeighborCellResponse {
  const NeighborCellResponse({
    required this.raw,
    this.success,
    this.cmd,
    this.message,
    this.pcid4g,
    this.earfcn4g,
    this.rsrp4g,
    this.eci,
  });

  final Map<String, dynamic> raw;
  final bool? success;
  final int? cmd;
  final String? message;
  final String? pcid4g;
  final String? earfcn4g;
  final String? rsrp4g;
  final String? eci;

  factory NeighborCellResponse.fromJson(Map<String, dynamic> json) {
    return NeighborCellResponse(
      raw: json,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      message: json['message']?.toString(),
      pcid4g: json['pcid_4g']?.toString(),
      earfcn4g: json['earfcn_4g']?.toString(),
      rsrp4g: json['rsrp_4g']?.toString(),
      eci: json['eci']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
