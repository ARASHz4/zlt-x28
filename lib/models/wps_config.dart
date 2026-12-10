class WpsConfig {
  const WpsConfig({this.wlan2gWpsSwitch, this.wlan5gWpsSwitch, this.wifiOpen});

  final String? wlan2gWpsSwitch;
  final String? wlan5gWpsSwitch;
  final String? wifiOpen;

  factory WpsConfig.fromJson(Map<String, dynamic> json) {
    return WpsConfig(
      wlan2gWpsSwitch: json['wlan2g_wps_switch']?.toString(),
      wlan5gWpsSwitch: json['wlan5g_wps_switch']?.toString(),
      wifiOpen: json['wifiOpen']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (wlan2gWpsSwitch != null) {
      result['wlan2g_wps_switch'] = wlan2gWpsSwitch;
    }
    if (wlan5gWpsSwitch != null) {
      result['wlan5g_wps_switch'] = wlan5gWpsSwitch;
    }
    if (wifiOpen != null) {
      result['wifiOpen'] = wifiOpen;
    }
    return result;
  }

  WpsConfig copyWith({
    String? wlan2gWpsSwitch,
    String? wlan5gWpsSwitch,
    String? wifiOpen,
  }) {
    return WpsConfig(
      wlan2gWpsSwitch: wlan2gWpsSwitch ?? this.wlan2gWpsSwitch,
      wlan5gWpsSwitch: wlan5gWpsSwitch ?? this.wlan5gWpsSwitch,
      wifiOpen: wifiOpen ?? this.wifiOpen,
    );
  }
}
