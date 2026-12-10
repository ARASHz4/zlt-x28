class Wireless5gConfig {
  const Wireless5gConfig({
    this.ssid,
    this.key,
    this.wifi5Channel,
    this.wifiOpen,
    this.broadcast,
    this.authenticationType,
    this.wifiSames,
    this.wifiOpen24,
    this.broadcast24,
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
  final String? key;
  final String? wifi5Channel;
  final String? wifiOpen;
  final String? broadcast;
  final String? authenticationType;
  final bool? wifiSames;
  final String? wifiOpen24;
  final String? broadcast24;
  final String? wifiMode;
  final String? isEdit;
  final String? wifiWorkMode;
  final String? channel;
  final String? bandWidth;
  final List<String> ssidList;
  final String? clientLinkStatus;
  final String? reconnectCount;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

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

  factory Wireless5gConfig.fromJson(Map<String, dynamic> json) {
    return Wireless5gConfig(
      ssid: json['ssid']?.toString(),
      key: json['key']?.toString(),
      wifi5Channel: json['wifi5Channel']?.toString(),
      wifiOpen: json['wifiOpen']?.toString(),
      broadcast: json['broadcast']?.toString(),
      authenticationType: json['authenticationType']?.toString(),
      wifiSames: json['wifiSames'] == null ? null : _on(json['wifiSames']),
      wifiOpen24: json['wifiOpen_24']?.toString(),
      broadcast24: json['broadcast_24']?.toString(),
      wifiMode: json['wifiMode']?.toString(),
      isEdit: json['isEdit']?.toString(),
      wifiWorkMode: json['wifiWorkMode']?.toString(),
      channel: json['channel']?.toString(),
      bandWidth: json['bandWidth']?.toString(),
      ssidList: _ssidList(json['ssidList']),
      clientLinkStatus: json['wan_wlan5g_client_link_status']?.toString(),
      reconnectCount: json['wan_wlan_client_reconnect_count']?.toString(),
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
    if (wifiSames != null) {
      result['wifiSames'] = wifiSames == true ? '1' : '0';
    }
    if (wifiOpen24 != null) {
      result['wifiOpen_24'] = wifiOpen24;
    }
    if (broadcast24 != null) {
      result['broadcast_24'] = broadcast24;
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
      result['wan_wlan5g_client_link_status'] = clientLinkStatus;
    }
    if (reconnectCount != null) {
      result['wan_wlan_client_reconnect_count'] = reconnectCount;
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
    bool? wifiSames,
    String? wifiOpen24,
    String? broadcast24,
    String? wifiMode,
    String? isEdit,
    String? wifiWorkMode,
    String? channel,
    String? bandWidth,
    List<String>? ssidList,
    String? clientLinkStatus,
    String? reconnectCount,
  }) {
    return Wireless5gConfig(
      ssid: ssid ?? this.ssid,
      key: key ?? this.key,
      wifi5Channel: wifi5Channel ?? this.wifi5Channel,
      wifiOpen: wifiOpen ?? this.wifiOpen,
      broadcast: broadcast ?? this.broadcast,
      authenticationType: authenticationType ?? this.authenticationType,
      wifiSames: wifiSames ?? this.wifiSames,
      wifiOpen24: wifiOpen24 ?? this.wifiOpen24,
      broadcast24: broadcast24 ?? this.broadcast24,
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
