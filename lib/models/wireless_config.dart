class WirelessConfig {
  const WirelessConfig({
    this.ssid,
    this.ssid5G,
    this.key,
    this.wifi24Channel,
    this.wifiMasterSwitch,
    this.wifiSames,
    this.wifiwmm,
    this.authenticationType,
    this.cipherSuite,
    this.wifiOpen,
    this.broadcast,
    this.wifiMode,
    this.isEdit,
    this.wifiWorkMode,
    this.channel,
    this.bandWidth,
    this.ssidList = const <String>[],
    this.clientLinkStatus,
    this.reconnectCount,
  });

  final String? ssid;
  final String? ssid5G;
  final String? key;
  final String? wifi24Channel;
  final String? wifiMasterSwitch;
  final String? wifiSames;
  final String? wifiwmm;
  final String? authenticationType;
  final String? cipherSuite;
  final String? wifiOpen;
  final String? broadcast;
  final String? wifiMode;
  final String? isEdit;
  final String? wifiWorkMode;
  final String? channel;
  final String? bandWidth;
  final List<String> ssidList;
  final String? clientLinkStatus;
  final String? reconnectCount;

  static List<String> _ssidList(dynamic value) {
    final result = <String>[];
    if (value is List) {
      for (final item in value) {
        result.add(item.toString());
      }
    } else if (value is Map) {
      for (final item in value.values) {
        result.add(item.toString());
      }
    }
    return result;
  }

  factory WirelessConfig.fromJson(Map<String, dynamic> json) {
    return WirelessConfig(
      ssid: json['ssid']?.toString(),
      ssid5G: json['ssid5G']?.toString(),
      key: json['key']?.toString(),
      wifi24Channel: json['wifi24Channel']?.toString(),
      wifiMasterSwitch: json['wifiMasterSwitch']?.toString(),
      wifiSames: json['wifiSames']?.toString(),
      wifiwmm: json['wifiwmm']?.toString(),
      authenticationType: json['authenticationType']?.toString(),
      cipherSuite: json['cipherSuite']?.toString(),
      wifiOpen: json['wifiOpen']?.toString(),
      broadcast: json['broadcast']?.toString(),
      wifiMode: json['wifiMode']?.toString(),
      isEdit: json['isEdit']?.toString(),
      wifiWorkMode: json['wifiWorkMode']?.toString(),
      channel: json['channel']?.toString(),
      bandWidth: json['bandWidth']?.toString(),
      ssidList: _ssidList(json['ssidList']),
      clientLinkStatus: json['wan_wlan2g_client_link_status']?.toString(),
      reconnectCount: json['wan_wlan_client_reconnect_count']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ssid != null) {
      result['ssid'] = ssid;
    }
    if (ssid5G != null) {
      result['ssid5G'] = ssid5G;
    }
    if (key != null) {
      result['key'] = key;
    }
    if (wifi24Channel != null) {
      result['wifi24Channel'] = wifi24Channel;
    }
    if (wifiMasterSwitch != null) {
      result['wifiMasterSwitch'] = wifiMasterSwitch;
    }
    if (wifiSames != null) {
      result['wifiSames'] = wifiSames;
    }
    if (wifiwmm != null) {
      result['wifiwmm'] = wifiwmm;
    }
    if (authenticationType != null) {
      result['authenticationType'] = authenticationType;
    }
    if (cipherSuite != null) {
      result['cipherSuite'] = cipherSuite;
    }
    if (wifiOpen != null) {
      result['wifiOpen'] = wifiOpen;
    }
    if (broadcast != null) {
      result['broadcast'] = broadcast;
    }
    if (wifiMode != null) {
      result['wifiMode'] = wifiMode;
    }
    if (isEdit != null) {
      result['isEdit'] = isEdit;
    }
    if (wifiWorkMode != null) {
      result['wifiWorkMode'] = wifiWorkMode;
    }
    if (channel != null) {
      result['channel'] = channel;
    }
    if (bandWidth != null) {
      result['bandWidth'] = bandWidth;
    }
    result['ssidList'] = ssidList;
    if (clientLinkStatus != null) {
      result['wan_wlan2g_client_link_status'] = clientLinkStatus;
    }
    if (reconnectCount != null) {
      result['wan_wlan_client_reconnect_count'] = reconnectCount;
    }
    return result;
  }

  WirelessConfig copyWith({
    String? ssid,
    String? ssid5G,
    String? key,
    String? wifi24Channel,
    String? wifiMasterSwitch,
    String? wifiSames,
    String? wifiwmm,
    String? authenticationType,
    String? cipherSuite,
    String? wifiOpen,
    String? broadcast,
    String? wifiMode,
    String? isEdit,
    String? wifiWorkMode,
    String? channel,
    String? bandWidth,
    List<String>? ssidList,
    String? clientLinkStatus,
    String? reconnectCount,
  }) {
    return WirelessConfig(
      ssid: ssid ?? this.ssid,
      ssid5G: ssid5G ?? this.ssid5G,
      key: key ?? this.key,
      wifi24Channel: wifi24Channel ?? this.wifi24Channel,
      wifiMasterSwitch: wifiMasterSwitch ?? this.wifiMasterSwitch,
      wifiSames: wifiSames ?? this.wifiSames,
      wifiwmm: wifiwmm ?? this.wifiwmm,
      authenticationType: authenticationType ?? this.authenticationType,
      cipherSuite: cipherSuite ?? this.cipherSuite,
      wifiOpen: wifiOpen ?? this.wifiOpen,
      broadcast: broadcast ?? this.broadcast,
      wifiMode: wifiMode ?? this.wifiMode,
      isEdit: isEdit ?? this.isEdit,
      wifiWorkMode: wifiWorkMode ?? this.wifiWorkMode,
      channel: channel ?? this.channel,
      bandWidth: bandWidth ?? this.bandWidth,
      ssidList: ssidList ?? this.ssidList,
      clientLinkStatus: clientLinkStatus ?? this.clientLinkStatus,
      reconnectCount: reconnectCount ?? this.reconnectCount,
    );
  }
}
