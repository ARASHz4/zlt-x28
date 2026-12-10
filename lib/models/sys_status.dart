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
    return result;
  }
}
