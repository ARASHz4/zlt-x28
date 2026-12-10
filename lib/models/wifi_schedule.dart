class WifiSchedule {
  const WifiSchedule({
    this.wifiOnStartHour,
    this.wifiOnStartMin,
    this.wifiOffStartHour,
    this.wifiOffStartMin,
    this.wifiSwitch,
  });

  final String? wifiOnStartHour;
  final String? wifiOnStartMin;
  final String? wifiOffStartHour;
  final String? wifiOffStartMin;
  final bool? wifiSwitch;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory WifiSchedule.fromJson(Map<String, dynamic> json) {
    return WifiSchedule(
      wifiOnStartHour: json['wifi_on_start_hour']?.toString(),
      wifiOnStartMin: json['wifi_on_start_min']?.toString(),
      wifiOffStartHour: json['wifi_off_start_hour']?.toString(),
      wifiOffStartMin: json['wifi_off_start_min']?.toString(),
      wifiSwitch: json['wifiSwitch'] == null ? null : _on(json['wifiSwitch']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (wifiOnStartHour != null) {
      result['wifi_on_start_hour'] = wifiOnStartHour;
    }
    if (wifiOnStartMin != null) {
      result['wifi_on_start_min'] = wifiOnStartMin;
    }
    if (wifiOffStartHour != null) {
      result['wifi_off_start_hour'] = wifiOffStartHour;
    }
    if (wifiOffStartMin != null) {
      result['wifi_off_start_min'] = wifiOffStartMin;
    }
    if (wifiSwitch != null) {
      result['wifiSwitch'] = wifiSwitch == true ? '1' : '0';
    }
    return result;
  }

  WifiSchedule copyWith({
    String? wifiOnStartHour,
    String? wifiOnStartMin,
    String? wifiOffStartHour,
    String? wifiOffStartMin,
    bool? wifiSwitch,
  }) {
    return WifiSchedule(
      wifiOnStartHour: wifiOnStartHour ?? this.wifiOnStartHour,
      wifiOnStartMin: wifiOnStartMin ?? this.wifiOnStartMin,
      wifiOffStartHour: wifiOffStartHour ?? this.wifiOffStartHour,
      wifiOffStartMin: wifiOffStartMin ?? this.wifiOffStartMin,
      wifiSwitch: wifiSwitch ?? this.wifiSwitch,
    );
  }
}
