class DstSettings {
  const DstSettings({
    this.dstStartMon,
    this.dstStartDay,
    this.dstStartHour,
    this.dstEndMon,
    this.dstEndDay,
    this.dstEndHour,
    this.dstSwitch,
    this.daylightSavingTime,
  });

  final String? dstStartMon;
  final String? dstStartDay;
  final String? dstStartHour;
  final String? dstEndMon;
  final String? dstEndDay;
  final String? dstEndHour;
  final bool? dstSwitch;
  final String? daylightSavingTime;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory DstSettings.fromJson(Map<String, dynamic> json) {
    return DstSettings(
      dstStartMon: json['dst_start_mon']?.toString(),
      dstStartDay: json['dst_start_day']?.toString(),
      dstStartHour: json['dst_start_hour']?.toString(),
      dstEndMon: json['dst_end_mon']?.toString(),
      dstEndDay: json['dst_end_day']?.toString(),
      dstEndHour: json['dst_end_hour']?.toString(),
      dstSwitch: json['dst_switch'] == null ? null : _on(json['dst_switch']),
      daylightSavingTime: json['daylight_saving_time']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (dstStartMon != null) {
      result['dst_start_mon'] = dstStartMon;
    }
    if (dstStartDay != null) {
      result['dst_start_day'] = dstStartDay;
    }
    if (dstStartHour != null) {
      result['dst_start_hour'] = dstStartHour;
    }
    if (dstEndMon != null) {
      result['dst_end_mon'] = dstEndMon;
    }
    if (dstEndDay != null) {
      result['dst_end_day'] = dstEndDay;
    }
    if (dstEndHour != null) {
      result['dst_end_hour'] = dstEndHour;
    }
    if (dstSwitch != null) {
      result['dst_switch'] = dstSwitch == true ? '1' : '0';
    }
    if (daylightSavingTime != null) {
      result['daylight_saving_time'] = daylightSavingTime;
    }
    return result;
  }

  DstSettings copyWith({
    String? dstStartMon,
    String? dstStartDay,
    String? dstStartHour,
    String? dstEndMon,
    String? dstEndDay,
    String? dstEndHour,
    bool? dstSwitch,
    String? daylightSavingTime,
  }) {
    return DstSettings(
      dstStartMon: dstStartMon ?? this.dstStartMon,
      dstStartDay: dstStartDay ?? this.dstStartDay,
      dstStartHour: dstStartHour ?? this.dstStartHour,
      dstEndMon: dstEndMon ?? this.dstEndMon,
      dstEndDay: dstEndDay ?? this.dstEndDay,
      dstEndHour: dstEndHour ?? this.dstEndHour,
      dstSwitch: dstSwitch ?? this.dstSwitch,
      daylightSavingTime: daylightSavingTime ?? this.daylightSavingTime,
    );
  }
}
