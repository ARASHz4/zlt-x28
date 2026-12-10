class SysStatus {
  const SysStatus({
    this.signalLvl,
    this.networkTypeStr,
    this.uptime,
    this.networkStatus,
    this.iduDevType,
    this.simStatus,
    this.networkOperator,
    this.roamStatus,
    this.dataSwitch,
    this.currentCardType,
    this.wlan2gSwitch,
    this.wlan2gSwitch0,
    this.wlan5gSwitch,
    this.wlan5gSwitch0,
    this.wifiDown,
  });

  final String? signalLvl;
  final String? networkTypeStr;
  final String? uptime;
  final String? networkStatus;
  final String? iduDevType;
  final String? simStatus;
  final String? networkOperator;
  final String? roamStatus;
  final String? dataSwitch;
  final String? currentCardType;
  final String? wlan2gSwitch;
  final String? wlan2gSwitch0;
  final String? wlan5gSwitch;
  final String? wlan5gSwitch0;
  final String? wifiDown;

  factory SysStatus.fromJson(Map<String, dynamic> json) {
    return SysStatus(
      signalLvl: json['signal_lvl']?.toString(),
      networkTypeStr: json['network_type_str']?.toString(),
      uptime: json['uptime']?.toString(),
      networkStatus: json['network_status']?.toString(),
      iduDevType: json['idu_dev_type']?.toString(),
      simStatus: json['sim_status']?.toString(),
      networkOperator: json['network_operator']?.toString(),
      roamStatus: json['roam_status']?.toString(),
      dataSwitch: json['data_switch']?.toString(),
      currentCardType: json['current_card_type']?.toString(),
      wlan2gSwitch: json['wlan2g_switch']?.toString(),
      wlan2gSwitch0: json['wlan2g_switch_0']?.toString(),
      wlan5gSwitch: json['wlan5g_switch']?.toString(),
      wlan5gSwitch0: json['wlan5g_switch_0']?.toString(),
      wifiDown: json['wifiDown']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (signalLvl != null) {
      result['signal_lvl'] = signalLvl;
    }
    if (networkTypeStr != null) {
      result['network_type_str'] = networkTypeStr;
    }
    if (uptime != null) {
      result['uptime'] = uptime;
    }
    if (networkStatus != null) {
      result['network_status'] = networkStatus;
    }
    if (iduDevType != null) {
      result['idu_dev_type'] = iduDevType;
    }
    if (simStatus != null) {
      result['sim_status'] = simStatus;
    }
    if (networkOperator != null) {
      result['network_operator'] = networkOperator;
    }
    if (roamStatus != null) {
      result['roam_status'] = roamStatus;
    }
    if (dataSwitch != null) {
      result['data_switch'] = dataSwitch;
    }
    if (currentCardType != null) {
      result['current_card_type'] = currentCardType;
    }
    if (wlan2gSwitch != null) {
      result['wlan2g_switch'] = wlan2gSwitch;
    }
    if (wlan2gSwitch0 != null) {
      result['wlan2g_switch_0'] = wlan2gSwitch0;
    }
    if (wlan5gSwitch != null) {
      result['wlan5g_switch'] = wlan5gSwitch;
    }
    if (wlan5gSwitch0 != null) {
      result['wlan5g_switch_0'] = wlan5gSwitch0;
    }
    if (wifiDown != null) {
      result['wifiDown'] = wifiDown;
    }
    return result;
  }

  SysStatus copyWith({
    String? signalLvl,
    String? networkTypeStr,
    String? uptime,
    String? networkStatus,
    String? iduDevType,
    String? simStatus,
    String? networkOperator,
    String? roamStatus,
    String? dataSwitch,
    String? currentCardType,
    String? wlan2gSwitch,
    String? wlan2gSwitch0,
    String? wlan5gSwitch,
    String? wlan5gSwitch0,
    String? wifiDown,
  }) {
    return SysStatus(
      signalLvl: signalLvl ?? this.signalLvl,
      networkTypeStr: networkTypeStr ?? this.networkTypeStr,
      uptime: uptime ?? this.uptime,
      networkStatus: networkStatus ?? this.networkStatus,
      iduDevType: iduDevType ?? this.iduDevType,
      simStatus: simStatus ?? this.simStatus,
      networkOperator: networkOperator ?? this.networkOperator,
      roamStatus: roamStatus ?? this.roamStatus,
      dataSwitch: dataSwitch ?? this.dataSwitch,
      currentCardType: currentCardType ?? this.currentCardType,
      wlan2gSwitch: wlan2gSwitch ?? this.wlan2gSwitch,
      wlan2gSwitch0: wlan2gSwitch0 ?? this.wlan2gSwitch0,
      wlan5gSwitch: wlan5gSwitch ?? this.wlan5gSwitch,
      wlan5gSwitch0: wlan5gSwitch0 ?? this.wlan5gSwitch0,
      wifiDown: wifiDown ?? this.wifiDown,
    );
  }
}
