class WifiInitStatus {
  const WifiInitStatus({this.wifiStatus});

  final String? wifiStatus;

  factory WifiInitStatus.fromJson(Map<String, dynamic> json) {
    return WifiInitStatus(wifiStatus: json['wifiStatus']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (wifiStatus != null) {
      result['wifiStatus'] = wifiStatus;
    }
    return result;
  }

  WifiInitStatus copyWith({String? wifiStatus}) {
    return WifiInitStatus(wifiStatus: wifiStatus ?? this.wifiStatus);
  }
}

class InitPage {
  const InitPage({this.wlan5gPreferred});

  final String? wlan5gPreferred;

  factory InitPage.fromJson(Map<String, dynamic> json) {
    return InitPage(wlan5gPreferred: json['wlan5g_preferred']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (wlan5gPreferred != null) {
      result['wlan5g_preferred'] = wlan5gPreferred;
    }
    return result;
  }

  InitPage copyWith({String? wlan5gPreferred}) {
    return InitPage(wlan5gPreferred: wlan5gPreferred ?? this.wlan5gPreferred);
  }
}
