class MqttSettings {
  const MqttSettings({
    this.mqttIp,
    this.mqttPort,
    this.mqttUsername,
    this.mqttPassword,
    this.mqttSw,
  });

  final String? mqttIp;
  final String? mqttPort;
  final String? mqttUsername;
  final String? mqttPassword;
  final bool? mqttSw;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory MqttSettings.fromJson(Map<String, dynamic> json) {
    return MqttSettings(
      mqttIp: json['mqttIp']?.toString(),
      mqttPort: json['mqttPort']?.toString(),
      mqttUsername: json['mqttUsername']?.toString(),
      mqttPassword: json['mqttPassword']?.toString(),
      mqttSw: json['mqttSw'] == null ? null : _on(json['mqttSw']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (mqttIp != null) {
      result['mqttIp'] = mqttIp;
    }
    if (mqttPort != null) {
      result['mqttPort'] = mqttPort;
    }
    if (mqttUsername != null) {
      result['mqttUsername'] = mqttUsername;
    }
    if (mqttPassword != null) {
      result['mqttPassword'] = mqttPassword;
    }
    if (mqttSw != null) {
      result['mqttSw'] = mqttSw == true ? '1' : '0';
    }
    return result;
  }

  MqttSettings copyWith({
    String? mqttIp,
    String? mqttPort,
    String? mqttUsername,
    String? mqttPassword,
    bool? mqttSw,
  }) {
    return MqttSettings(
      mqttIp: mqttIp ?? this.mqttIp,
      mqttPort: mqttPort ?? this.mqttPort,
      mqttUsername: mqttUsername ?? this.mqttUsername,
      mqttPassword: mqttPassword ?? this.mqttPassword,
      mqttSw: mqttSw ?? this.mqttSw,
    );
  }
}
