class Wireless5gAdvance {
  const Wireless5gAdvance({
    this.countryCode,
    this.txPower,
    this.channel,
    this.wifiWorkMode,
    this.bandWidth,
    this.maxNum,
    this.eliminateNum,
    this.domainEdit,
    this.wifiOpen,
    this.wifiwmm,
    this.performance,
    this.wifiPMF,
    this.apIsolateSw,
  });

  final String? countryCode;
  final String? txPower;
  final String? channel;
  final String? wifiWorkMode;
  final String? bandWidth;
  final String? maxNum;
  final String? eliminateNum;
  final String? domainEdit;
  final bool? wifiOpen;
  final bool? wifiwmm;
  final bool? performance;
  final bool? wifiPMF;
  final bool? apIsolateSw;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Wireless5gAdvance.fromJson(Map<String, dynamic> json) {
    return Wireless5gAdvance(
      countryCode: json['countryCode']?.toString(),
      txPower: json['txPower']?.toString(),
      channel: json['channel']?.toString(),
      wifiWorkMode: json['wifiWorkMode']?.toString(),
      bandWidth: json['bandWidth']?.toString(),
      maxNum: json['maxNum']?.toString(),
      eliminateNum: json['eliminateNum']?.toString(),
      domainEdit: json['domainEdit']?.toString(),
      wifiOpen: json['wifiOpen'] == null ? null : _on(json['wifiOpen']),
      wifiwmm: json['wifiwmm'] == null ? null : _on(json['wifiwmm']),
      performance: json['performance'] == null
          ? null
          : _on(json['performance']),
      wifiPMF: json['wifiPMF'] == null ? null : _on(json['wifiPMF']),
      apIsolateSw: json['apIsolateSw'] == null
          ? null
          : _on(json['apIsolateSw']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (countryCode != null) {
      result['countryCode'] = countryCode;
    }
    if (txPower != null) {
      result['txPower'] = txPower;
    }
    if (channel != null) {
      result['channel'] = channel;
    }
    if (wifiWorkMode != null) {
      result['wifiWorkMode'] = wifiWorkMode;
    }
    if (bandWidth != null) {
      result['bandWidth'] = bandWidth;
    }
    if (maxNum != null) {
      result['maxNum'] = maxNum;
    }
    if (eliminateNum != null) {
      result['eliminateNum'] = eliminateNum;
    }
    if (domainEdit != null) {
      result['domainEdit'] = domainEdit;
    }
    if (wifiOpen != null) {
      result['wifiOpen'] = wifiOpen;
    }
    if (wifiwmm != null) {
      result['wifiwmm'] = wifiwmm;
    }
    if (performance != null) {
      result['performance'] = performance;
    }
    if (wifiPMF != null) {
      result['wifiPMF'] = wifiPMF;
    }
    if (apIsolateSw != null) {
      result['apIsolateSw'] = apIsolateSw;
    }
    return result;
  }

  Wireless5gAdvance copyWith({
    String? countryCode,
    String? txPower,
    String? channel,
    String? wifiWorkMode,
    String? bandWidth,
    String? maxNum,
    String? eliminateNum,
    String? domainEdit,
    bool? wifiOpen,
    bool? wifiwmm,
    bool? performance,
    bool? wifiPMF,
    bool? apIsolateSw,
  }) {
    return Wireless5gAdvance(
      countryCode: countryCode ?? this.countryCode,
      txPower: txPower ?? this.txPower,
      channel: channel ?? this.channel,
      wifiWorkMode: wifiWorkMode ?? this.wifiWorkMode,
      bandWidth: bandWidth ?? this.bandWidth,
      maxNum: maxNum ?? this.maxNum,
      eliminateNum: eliminateNum ?? this.eliminateNum,
      domainEdit: domainEdit ?? this.domainEdit,
      wifiOpen: wifiOpen ?? this.wifiOpen,
      wifiwmm: wifiwmm ?? this.wifiwmm,
      performance: performance ?? this.performance,
      wifiPMF: wifiPMF ?? this.wifiPMF,
      apIsolateSw: apIsolateSw ?? this.apIsolateSw,
    );
  }
}
