class WifiInfo {
  const WifiInfo({
    this.wifiEnable,
    this.wifiSsid,
    this.wifiChannel,
    this.wifiMode,
    this.wifiWpa,
  });

  final String? wifiEnable;
  final String? wifiSsid;
  final String? wifiChannel;
  final String? wifiMode;
  final String? wifiWpa;

  factory WifiInfo.fromJson(Map<String, dynamic> json) {
    return WifiInfo(
      wifiEnable: json['wifi_enable']?.toString(),
      wifiSsid: json['wifi_ssid']?.toString(),
      wifiChannel: json['wifi_channel']?.toString(),
      wifiMode: json['wifi_mode']?.toString(),
      wifiWpa: json['wifi_wpa']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (wifiEnable != null) {
      result['wifi_enable'] = wifiEnable;
    }
    if (wifiSsid != null) {
      result['wifi_ssid'] = wifiSsid;
    }
    if (wifiChannel != null) {
      result['wifi_channel'] = wifiChannel;
    }
    if (wifiMode != null) {
      result['wifi_mode'] = wifiMode;
    }
    if (wifiWpa != null) {
      result['wifi_wpa'] = wifiWpa;
    }
    return result;
  }

  WifiInfo copyWith({
    String? wifiEnable,
    String? wifiSsid,
    String? wifiChannel,
    String? wifiMode,
    String? wifiWpa,
  }) {
    return WifiInfo(
      wifiEnable: wifiEnable ?? this.wifiEnable,
      wifiSsid: wifiSsid ?? this.wifiSsid,
      wifiChannel: wifiChannel ?? this.wifiChannel,
      wifiMode: wifiMode ?? this.wifiMode,
      wifiWpa: wifiWpa ?? this.wifiWpa,
    );
  }
}
