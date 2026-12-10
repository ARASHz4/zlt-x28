class WpsConfig {
  const WpsConfig({this.wlan2gWpsSwitch});

  final String? wlan2gWpsSwitch;

  factory WpsConfig.fromJson(Map<String, dynamic> json) {
    return WpsConfig(wlan2gWpsSwitch: json['wlan2g_wps_switch']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (wlan2gWpsSwitch != null) {
      result['wlan2g_wps_switch'] = wlan2gWpsSwitch;
    }
    return result;
  }

  WpsConfig copyWith({String? wlan2gWpsSwitch}) {
    return WpsConfig(wlan2gWpsSwitch: wlan2gWpsSwitch ?? this.wlan2gWpsSwitch);
  }
}
