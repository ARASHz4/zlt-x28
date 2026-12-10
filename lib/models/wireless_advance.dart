class WirelessAdvance {
  const WirelessAdvance({
    this.countryCode,
    this.txPower,
    this.channel,
    this.wifiWorkMode,
    this.bandWidth,
    this.maxNum,
    this.eliminateNum,
    this.connectNum,
    this.wifiOpen,
    this.wifiwmm,
    this.performance,
    this.maxNum24Limit,
    this.wifiMode,
  });

  final String? countryCode;
  final String? txPower;
  final String? channel;
  final String? wifiWorkMode;
  final String? bandWidth;
  final String? maxNum;
  final String? eliminateNum;
  final String? connectNum;
  final bool? wifiOpen;
  final bool? wifiwmm;
  final bool? performance;
  final String? maxNum24Limit;
  final String? wifiMode;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory WirelessAdvance.fromJson(Map<String, dynamic> json) {
    return WirelessAdvance(
      countryCode: json['countryCode']?.toString(),
      txPower: json['txPower']?.toString(),
      channel: json['channel']?.toString(),
      wifiWorkMode: json['wifiWorkMode']?.toString(),
      bandWidth: json['bandWidth']?.toString(),
      maxNum: json['maxNum']?.toString(),
      eliminateNum: json['eliminateNum']?.toString(),
      connectNum: json['connectNum']?.toString(),
      wifiOpen: json['wifiOpen'] == null ? null : _on(json['wifiOpen']),
      wifiwmm: json['wifiwmm'] == null ? null : _on(json['wifiwmm']),
      performance: json['performance'] == null
          ? null
          : _on(json['performance']),
      maxNum24Limit: json['maxNum24Limit']?.toString(),
      wifiMode: json['wifiMode']?.toString(),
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
    if (connectNum != null) {
      result['connectNum'] = connectNum;
    }
    if (wifiOpen != null) {
      result['wifiOpen'] = wifiOpen == true ? '1' : '0';
    }
    if (wifiwmm != null) {
      result['wifiwmm'] = wifiwmm == true ? '1' : '0';
    }
    if (performance != null) {
      result['performance'] = performance == true ? '1' : '0';
    }
    if (maxNum24Limit != null) {
      result['maxNum24Limit'] = maxNum24Limit;
    }
    if (wifiMode != null) {
      result['wifiMode'] = wifiMode;
    }
    return result;
  }

  WirelessAdvance copyWith({
    String? countryCode,
    String? txPower,
    String? channel,
    String? wifiWorkMode,
    String? bandWidth,
    String? maxNum,
    String? eliminateNum,
    String? connectNum,
    bool? wifiOpen,
    bool? wifiwmm,
    bool? performance,
    String? maxNum24Limit,
    String? wifiMode,
  }) {
    return WirelessAdvance(
      countryCode: countryCode ?? this.countryCode,
      txPower: txPower ?? this.txPower,
      channel: channel ?? this.channel,
      wifiWorkMode: wifiWorkMode ?? this.wifiWorkMode,
      bandWidth: bandWidth ?? this.bandWidth,
      maxNum: maxNum ?? this.maxNum,
      eliminateNum: eliminateNum ?? this.eliminateNum,
      connectNum: connectNum ?? this.connectNum,
      wifiOpen: wifiOpen ?? this.wifiOpen,
      wifiwmm: wifiwmm ?? this.wifiwmm,
      performance: performance ?? this.performance,
      maxNum24Limit: maxNum24Limit ?? this.maxNum24Limit,
      wifiMode: wifiMode ?? this.wifiMode,
    );
  }
}
