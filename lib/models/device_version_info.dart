class DeviceVersionInfo {
  const DeviceVersionInfo({
    this.webuiVersion,
    this.uiVersion,
    this.softwareVersion,
    this.realFwversion,
    this.boardType,
    this.hwversion,
    this.buildDate,
    this.configVersion,
  });

  final String? webuiVersion;
  final String? uiVersion;
  final String? softwareVersion;
  final String? realFwversion;
  final String? boardType;
  final String? hwversion;
  final String? buildDate;
  final String? configVersion;

  factory DeviceVersionInfo.fromJson(Map<String, dynamic> json) {
    return DeviceVersionInfo(
      webuiVersion: json['WEBUI_VERSION']?.toString(),
      uiVersion: json['UI_VERSION']?.toString(),
      softwareVersion: json['SOFTWARE_VERSION']?.toString(),
      realFwversion: json['real_fwversion']?.toString(),
      boardType: json['board_type']?.toString(),
      hwversion: json['hwversion']?.toString(),
      buildDate: json['build_date']?.toString(),
      configVersion: json['config_version']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (webuiVersion != null) {
      result['WEBUI_VERSION'] = webuiVersion;
    }
    if (uiVersion != null) {
      result['UI_VERSION'] = uiVersion;
    }
    if (softwareVersion != null) {
      result['SOFTWARE_VERSION'] = softwareVersion;
    }
    if (realFwversion != null) {
      result['real_fwversion'] = realFwversion;
    }
    if (boardType != null) {
      result['board_type'] = boardType;
    }
    if (hwversion != null) {
      result['hwversion'] = hwversion;
    }
    if (buildDate != null) {
      result['build_date'] = buildDate;
    }
    if (configVersion != null) {
      result['config_version'] = configVersion;
    }
    return result;
  }

  DeviceVersionInfo copyWith({
    String? webuiVersion,
    String? uiVersion,
    String? softwareVersion,
    String? realFwversion,
    String? boardType,
    String? hwversion,
    String? buildDate,
    String? configVersion,
  }) {
    return DeviceVersionInfo(
      webuiVersion: webuiVersion ?? this.webuiVersion,
      uiVersion: uiVersion ?? this.uiVersion,
      softwareVersion: softwareVersion ?? this.softwareVersion,
      realFwversion: realFwversion ?? this.realFwversion,
      boardType: boardType ?? this.boardType,
      hwversion: hwversion ?? this.hwversion,
      buildDate: buildDate ?? this.buildDate,
      configVersion: configVersion ?? this.configVersion,
    );
  }
}
