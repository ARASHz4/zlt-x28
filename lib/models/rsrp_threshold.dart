class RsrpThreshold {
  const RsrpThreshold({this.rsrpThreshold});

  final String? rsrpThreshold;

  factory RsrpThreshold.fromJson(Map<String, dynamic> json) {
    return RsrpThreshold(rsrpThreshold: json['rsrpThreshold']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (rsrpThreshold != null) {
      result['rsrpThreshold'] = rsrpThreshold;
    }
    return result;
  }

  RsrpThreshold copyWith({String? rsrpThreshold}) {
    return RsrpThreshold(rsrpThreshold: rsrpThreshold ?? this.rsrpThreshold);
  }
}
