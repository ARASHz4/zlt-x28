class DeviceInfo {
  const DeviceInfo({
    this.deviceTemperature,
    this.iduDevType,
    this.moduleImei,
    this.realFwversion,
    this.moduleHwversion,
    this.macAddress,
    this.boardType,
    this.fakeVersion,
    this.hwversion,
    this.configVersion,
    this.buildDate,
    this.gitBranch,
    this.gitSha,
    this.deviceSn,
    this.simSlot,
    this.verifyStatus,
    this.systemVersion,
    this.imsi,
    this.iccid,
    this.deviceMsisdn,
    this.moduleSn,
    this.cpuUsage,
    this.memory,
    this.memoryLevel,
    this.flashTotal,
    this.flashAvaileble,
    this.flashLevel,
    this.negotiattonRate,
    this.deviceTemperatureLevel,
    this.uptime,
  });

  final String? deviceTemperature;
  final String? iduDevType;
  final String? moduleImei;
  final String? realFwversion;
  final String? moduleHwversion;
  final String? macAddress;
  final String? boardType;
  final String? fakeVersion;
  final String? hwversion;
  final String? configVersion;
  final String? buildDate;
  final String? gitBranch;
  final String? gitSha;
  final String? deviceSn;
  final String? simSlot;
  final String? verifyStatus;
  final String? systemVersion;
  final String? imsi;
  final String? iccid;
  final String? deviceMsisdn;
  final String? moduleSn;
  final String? cpuUsage;
  final String? memory;
  final String? memoryLevel;
  final String? flashTotal;
  final String? flashAvaileble;
  final String? flashLevel;
  final String? negotiattonRate;
  final String? deviceTemperatureLevel;
  final String? uptime;

  factory DeviceInfo.fromJson(Map<String, dynamic> json) {
    return DeviceInfo(
      deviceTemperature: json['device_temperature']?.toString(),
      iduDevType: json['idu_dev_type']?.toString(),
      moduleImei: json['module_imei']?.toString(),
      realFwversion: json['real_fwversion']?.toString(),
      moduleHwversion: json['module_hwversion']?.toString(),
      macAddress: json['mac_address']?.toString(),
      boardType: json['board_type']?.toString(),
      fakeVersion: json['fake_version']?.toString(),
      hwversion: json['hwversion']?.toString(),
      configVersion: json['config_version']?.toString(),
      buildDate: json['build_date']?.toString(),
      gitBranch: json['git_branch']?.toString(),
      gitSha: json['git_sha']?.toString(),
      deviceSn: json['device_sn']?.toString(),
      simSlot: json['sim_slot']?.toString(),
      verifyStatus: json['verify_status']?.toString(),
      systemVersion: json['system_version']?.toString(),
      imsi: json['IMSI']?.toString(),
      iccid: json['ICCID']?.toString(),
      deviceMsisdn: json['device_msisdn']?.toString(),
      moduleSn: json['module_sn']?.toString(),
      cpuUsage: json['cpu_usage']?.toString(),
      memory: json['memory']?.toString(),
      memoryLevel: json['memoryLevel']?.toString(),
      flashTotal: json['flash_total']?.toString(),
      flashAvaileble: json['flash_availeble']?.toString(),
      flashLevel: json['flash_level']?.toString(),
      negotiattonRate: json['negotiatton_rate']?.toString(),
      deviceTemperatureLevel: json['deviceTemperatureLevel']?.toString(),
      uptime: json['uptime']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (deviceTemperature != null) {
      result['device_temperature'] = deviceTemperature;
    }
    if (iduDevType != null) {
      result['idu_dev_type'] = iduDevType;
    }
    if (moduleImei != null) {
      result['module_imei'] = moduleImei;
    }
    if (realFwversion != null) {
      result['real_fwversion'] = realFwversion;
    }
    if (moduleHwversion != null) {
      result['module_hwversion'] = moduleHwversion;
    }
    if (macAddress != null) {
      result['mac_address'] = macAddress;
    }
    if (boardType != null) {
      result['board_type'] = boardType;
    }
    if (fakeVersion != null) {
      result['fake_version'] = fakeVersion;
    }
    if (hwversion != null) {
      result['hwversion'] = hwversion;
    }
    if (configVersion != null) {
      result['config_version'] = configVersion;
    }
    if (buildDate != null) {
      result['build_date'] = buildDate;
    }
    if (gitBranch != null) {
      result['git_branch'] = gitBranch;
    }
    if (gitSha != null) {
      result['git_sha'] = gitSha;
    }
    if (deviceSn != null) {
      result['device_sn'] = deviceSn;
    }
    if (simSlot != null) {
      result['sim_slot'] = simSlot;
    }
    if (verifyStatus != null) {
      result['verify_status'] = verifyStatus;
    }
    if (systemVersion != null) {
      result['system_version'] = systemVersion;
    }
    if (imsi != null) {
      result['IMSI'] = imsi;
    }
    if (iccid != null) {
      result['ICCID'] = iccid;
    }
    if (deviceMsisdn != null) {
      result['device_msisdn'] = deviceMsisdn;
    }
    if (moduleSn != null) {
      result['module_sn'] = moduleSn;
    }
    if (cpuUsage != null) {
      result['cpu_usage'] = cpuUsage;
    }
    if (memory != null) {
      result['memory'] = memory;
    }
    if (memoryLevel != null) {
      result['memoryLevel'] = memoryLevel;
    }
    if (flashTotal != null) {
      result['flash_total'] = flashTotal;
    }
    if (flashAvaileble != null) {
      result['flash_availeble'] = flashAvaileble;
    }
    if (flashLevel != null) {
      result['flash_level'] = flashLevel;
    }
    if (negotiattonRate != null) {
      result['negotiatton_rate'] = negotiattonRate;
    }
    if (deviceTemperatureLevel != null) {
      result['deviceTemperatureLevel'] = deviceTemperatureLevel;
    }
    if (uptime != null) {
      result['uptime'] = uptime;
    }
    return result;
  }

  DeviceInfo copyWith({
    String? deviceTemperature,
    String? iduDevType,
    String? moduleImei,
    String? realFwversion,
    String? moduleHwversion,
    String? macAddress,
    String? boardType,
    String? fakeVersion,
    String? hwversion,
    String? configVersion,
    String? buildDate,
    String? gitBranch,
    String? gitSha,
    String? deviceSn,
    String? simSlot,
    String? verifyStatus,
    String? systemVersion,
    String? imsi,
    String? iccid,
    String? deviceMsisdn,
    String? moduleSn,
    String? cpuUsage,
    String? memory,
    String? memoryLevel,
    String? flashTotal,
    String? flashAvaileble,
    String? flashLevel,
    String? negotiattonRate,
    String? deviceTemperatureLevel,
    String? uptime,
  }) {
    return DeviceInfo(
      deviceTemperature: deviceTemperature ?? this.deviceTemperature,
      iduDevType: iduDevType ?? this.iduDevType,
      moduleImei: moduleImei ?? this.moduleImei,
      realFwversion: realFwversion ?? this.realFwversion,
      moduleHwversion: moduleHwversion ?? this.moduleHwversion,
      macAddress: macAddress ?? this.macAddress,
      boardType: boardType ?? this.boardType,
      fakeVersion: fakeVersion ?? this.fakeVersion,
      hwversion: hwversion ?? this.hwversion,
      configVersion: configVersion ?? this.configVersion,
      buildDate: buildDate ?? this.buildDate,
      gitBranch: gitBranch ?? this.gitBranch,
      gitSha: gitSha ?? this.gitSha,
      deviceSn: deviceSn ?? this.deviceSn,
      simSlot: simSlot ?? this.simSlot,
      verifyStatus: verifyStatus ?? this.verifyStatus,
      systemVersion: systemVersion ?? this.systemVersion,
      imsi: imsi ?? this.imsi,
      iccid: iccid ?? this.iccid,
      deviceMsisdn: deviceMsisdn ?? this.deviceMsisdn,
      moduleSn: moduleSn ?? this.moduleSn,
      cpuUsage: cpuUsage ?? this.cpuUsage,
      memory: memory ?? this.memory,
      memoryLevel: memoryLevel ?? this.memoryLevel,
      flashTotal: flashTotal ?? this.flashTotal,
      flashAvaileble: flashAvaileble ?? this.flashAvaileble,
      flashLevel: flashLevel ?? this.flashLevel,
      negotiattonRate: negotiattonRate ?? this.negotiattonRate,
      deviceTemperatureLevel:
          deviceTemperatureLevel ?? this.deviceTemperatureLevel,
      uptime: uptime ?? this.uptime,
    );
  }
}
