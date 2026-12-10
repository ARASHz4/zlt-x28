class DateTimeSettings {
  const DateTimeSettings({
    this.systime,
    this.datetime,
    this.timezone,
    this.timeServer,
    this.timeServer2,
    this.timeServer3,
    this.timeServer4,
    this.ntpSwitch,
  });

  final String? systime;
  final String? datetime;
  final String? timezone;
  final String? timeServer;
  final String? timeServer2;
  final String? timeServer3;
  final String? timeServer4;
  final bool? ntpSwitch;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory DateTimeSettings.fromJson(Map<String, dynamic> json) {
    return DateTimeSettings(
      systime: json['systime']?.toString(),
      datetime: json['datetime']?.toString(),
      timezone: json['timezone']?.toString(),
      timeServer: json['timeServer']?.toString(),
      timeServer2: json['timeServer2']?.toString(),
      timeServer3: json['timeServer3']?.toString(),
      timeServer4: json['timeServer4']?.toString(),
      ntpSwitch: json['ntpSwitch'] == null ? null : _on(json['ntpSwitch']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (systime != null) {
      result['systime'] = systime;
    }
    if (datetime != null) {
      result['datetime'] = datetime;
    }
    if (timezone != null) {
      result['timezone'] = timezone;
    }
    if (timeServer != null) {
      result['timeServer'] = timeServer;
    }
    if (timeServer2 != null) {
      result['timeServer2'] = timeServer2;
    }
    if (timeServer3 != null) {
      result['timeServer3'] = timeServer3;
    }
    if (timeServer4 != null) {
      result['timeServer4'] = timeServer4;
    }
    if (ntpSwitch != null) {
      result['ntpSwitch'] = ntpSwitch == true ? '1' : '0';
    }
    return result;
  }

  DateTimeSettings copyWith({
    String? systime,
    String? datetime,
    String? timezone,
    String? timeServer,
    String? timeServer2,
    String? timeServer3,
    String? timeServer4,
    bool? ntpSwitch,
  }) {
    return DateTimeSettings(
      systime: systime ?? this.systime,
      datetime: datetime ?? this.datetime,
      timezone: timezone ?? this.timezone,
      timeServer: timeServer ?? this.timeServer,
      timeServer2: timeServer2 ?? this.timeServer2,
      timeServer3: timeServer3 ?? this.timeServer3,
      timeServer4: timeServer4 ?? this.timeServer4,
      ntpSwitch: ntpSwitch ?? this.ntpSwitch,
    );
  }
}
