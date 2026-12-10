class Wireless5gConfig {
  const Wireless5gConfig({
    this.ssid,
    this.key,
    this.wifi5Channel,
    this.wifiOpen,
    this.broadcast,
    this.authenticationType,
  });

  final String? ssid;
  final String? key;
  final String? wifi5Channel;
  final String? wifiOpen;
  final String? broadcast;
  final String? authenticationType;

  factory Wireless5gConfig.fromJson(Map<String, dynamic> json) {
    return Wireless5gConfig(
      ssid: json['ssid']?.toString(),
      key: json['key']?.toString(),
      wifi5Channel: json['wifi5Channel']?.toString(),
      wifiOpen: json['wifiOpen']?.toString(),
      broadcast: json['broadcast']?.toString(),
      authenticationType: json['authenticationType']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ssid != null) {
      result['ssid'] = ssid;
    }
    if (key != null) {
      result['key'] = key;
    }
    if (wifi5Channel != null) {
      result['wifi5Channel'] = wifi5Channel;
    }
    if (wifiOpen != null) {
      result['wifiOpen'] = wifiOpen;
    }
    if (broadcast != null) {
      result['broadcast'] = broadcast;
    }
    if (authenticationType != null) {
      result['authenticationType'] = authenticationType;
    }
    return result;
  }

  Wireless5gConfig copyWith({
    String? ssid,
    String? key,
    String? wifi5Channel,
    String? wifiOpen,
    String? broadcast,
    String? authenticationType,
  }) {
    return Wireless5gConfig(
      ssid: ssid ?? this.ssid,
      key: key ?? this.key,
      wifi5Channel: wifi5Channel ?? this.wifi5Channel,
      wifiOpen: wifiOpen ?? this.wifiOpen,
      broadcast: broadcast ?? this.broadcast,
      authenticationType: authenticationType ?? this.authenticationType,
    );
  }
}
