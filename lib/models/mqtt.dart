class MqttSettings {
  const MqttSettings({
    this.mqttIp,
    this.mqttPort,
    this.mqttUsername,
    this.mqttPassword,
    this.mqttPublishTopic,
    this.mqttSubscribeTopic,
    this.mqttPublishCount,
    this.mqttSw,
    this.mqttPublishSw,
    this.mqttSubscribeSw,
  });

  final String? mqttIp;
  final String? mqttPort;
  final String? mqttUsername;
  final String? mqttPassword;
  final String? mqttPublishTopic;
  final String? mqttSubscribeTopic;
  final String? mqttPublishCount;
  final bool? mqttSw;
  final bool? mqttPublishSw;
  final bool? mqttSubscribeSw;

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
      mqttPublishTopic: json['mqttPublishTopic']?.toString(),
      mqttSubscribeTopic: json['mqttSubscribeTopic']?.toString(),
      mqttPublishCount: json['mqttPublishCount']?.toString(),
      mqttSw: json['mqttSw'] == null ? null : _on(json['mqttSw']),
      mqttPublishSw: json['mqttPublishSw'] == null
          ? null
          : _on(json['mqttPublishSw']),
      mqttSubscribeSw: json['mqttSubscribeSw'] == null
          ? null
          : _on(json['mqttSubscribeSw']),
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
    if (mqttPublishTopic != null) {
      result['mqttPublishTopic'] = mqttPublishTopic;
    }
    if (mqttSubscribeTopic != null) {
      result['mqttSubscribeTopic'] = mqttSubscribeTopic;
    }
    if (mqttPublishCount != null) {
      result['mqttPublishCount'] = mqttPublishCount;
    }
    if (mqttSw != null) {
      result['mqttSw'] = mqttSw == true ? '1' : '0';
    }
    if (mqttPublishSw != null) {
      result['mqttPublishSw'] = mqttPublishSw == true ? '1' : '0';
    }
    if (mqttSubscribeSw != null) {
      result['mqttSubscribeSw'] = mqttSubscribeSw == true ? '1' : '0';
    }
    return result;
  }
}
