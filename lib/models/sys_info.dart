class SysInfo {
  const SysInfo({
    this.deviceName,
    this.modelName,
    this.language,
    this.realtimeTime,
  });

  final String? deviceName;
  final String? modelName;
  final String? language;
  final String? realtimeTime;

  factory SysInfo.fromJson(Map<String, dynamic> json) {
    return SysInfo(
      deviceName: json['device_name']?.toString(),
      modelName: json['model_name']?.toString(),
      language: json['Language']?.toString(),
      realtimeTime: json['realtime_time']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (deviceName != null) {
      result['device_name'] = deviceName;
    }
    if (modelName != null) {
      result['model_name'] = modelName;
    }
    if (language != null) {
      result['Language'] = language;
    }
    if (realtimeTime != null) {
      result['realtime_time'] = realtimeTime;
    }
    return result;
  }

  SysInfo copyWith({
    String? deviceName,
    String? modelName,
    String? language,
    String? realtimeTime,
  }) {
    return SysInfo(
      deviceName: deviceName ?? this.deviceName,
      modelName: modelName ?? this.modelName,
      language: language ?? this.language,
      realtimeTime: realtimeTime ?? this.realtimeTime,
    );
  }
}
