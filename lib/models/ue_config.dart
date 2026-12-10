class UeConfig {
  const UeConfig({this.lteSwitch, this.nrSwitch, this.srsSw});

  final bool? lteSwitch;
  final bool? nrSwitch;
  final bool? srsSw;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory UeConfig.fromJson(Map<String, dynamic> json) {
    return UeConfig(
      lteSwitch: json['lteSwitch'] == null ? null : _on(json['lteSwitch']),
      nrSwitch: json['nrSwitch'] == null ? null : _on(json['nrSwitch']),
      srsSw: json['srs_sw'] == null ? null : _on(json['srs_sw']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (lteSwitch != null) {
      result['lteSwitch'] = lteSwitch == true ? '1' : '0';
    }
    if (nrSwitch != null) {
      result['nrSwitch'] = nrSwitch == true ? '1' : '0';
    }
    if (srsSw != null) {
      result['srs_sw'] = srsSw == true ? '1' : '0';
    }
    return result;
  }

  UeConfig copyWith({bool? lteSwitch, bool? nrSwitch, bool? srsSw}) {
    return UeConfig(
      lteSwitch: lteSwitch ?? this.lteSwitch,
      nrSwitch: nrSwitch ?? this.nrSwitch,
      srsSw: srsSw ?? this.srsSw,
    );
  }
}
