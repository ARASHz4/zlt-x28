class LightsOut {
  const LightsOut({
    this.lightsOutStartHour,
    this.lightsOutStartMin,
    this.lightsOutEndHour,
    this.lightsOutEndMin,
    this.lightsOutSw,
  });

  final String? lightsOutStartHour;
  final String? lightsOutStartMin;
  final String? lightsOutEndHour;
  final String? lightsOutEndMin;
  final bool? lightsOutSw;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory LightsOut.fromJson(Map<String, dynamic> json) {
    return LightsOut(
      lightsOutStartHour: json['lights_out_start_hour']?.toString(),
      lightsOutStartMin: json['lights_out_start_min']?.toString(),
      lightsOutEndHour: json['lights_out_end_hour']?.toString(),
      lightsOutEndMin: json['lights_out_end_min']?.toString(),
      lightsOutSw: json['lights_out_sw'] == null
          ? null
          : _on(json['lights_out_sw']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (lightsOutStartHour != null) {
      result['lights_out_start_hour'] = lightsOutStartHour;
    }
    if (lightsOutStartMin != null) {
      result['lights_out_start_min'] = lightsOutStartMin;
    }
    if (lightsOutEndHour != null) {
      result['lights_out_end_hour'] = lightsOutEndHour;
    }
    if (lightsOutEndMin != null) {
      result['lights_out_end_min'] = lightsOutEndMin;
    }
    if (lightsOutSw != null) {
      result['lights_out_sw'] = lightsOutSw == true ? '1' : '0';
    }
    return result;
  }

  LightsOut copyWith({
    String? lightsOutStartHour,
    String? lightsOutStartMin,
    String? lightsOutEndHour,
    String? lightsOutEndMin,
    bool? lightsOutSw,
  }) {
    return LightsOut(
      lightsOutStartHour: lightsOutStartHour ?? this.lightsOutStartHour,
      lightsOutStartMin: lightsOutStartMin ?? this.lightsOutStartMin,
      lightsOutEndHour: lightsOutEndHour ?? this.lightsOutEndHour,
      lightsOutEndMin: lightsOutEndMin ?? this.lightsOutEndMin,
      lightsOutSw: lightsOutSw ?? this.lightsOutSw,
    );
  }
}
