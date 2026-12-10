class RestartTimer {
  const RestartTimer({
    this.restartHour,
    this.restartMinute,
    this.restartSecond,
    this.restartWeek,
    this.timrRestartSwitch,
  });

  final String? restartHour;
  final String? restartMinute;
  final String? restartSecond;
  final String? restartWeek;
  final bool? timrRestartSwitch;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory RestartTimer.fromJson(Map<String, dynamic> json) {
    return RestartTimer(
      restartHour: json['restartHour']?.toString(),
      restartMinute: json['restartMinute']?.toString(),
      restartSecond: json['restartSecond']?.toString(),
      restartWeek: json['restartWeek']?.toString(),
      timrRestartSwitch: json['timrRestartSwitch'] == null
          ? null
          : _on(json['timrRestartSwitch']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (restartHour != null) {
      result['restartHour'] = restartHour;
    }
    if (restartMinute != null) {
      result['restartMinute'] = restartMinute;
    }
    if (restartSecond != null) {
      result['restartSecond'] = restartSecond;
    }
    if (restartWeek != null) {
      result['restartWeek'] = restartWeek;
    }
    if (timrRestartSwitch != null) {
      result['timrRestartSwitch'] = timrRestartSwitch == true ? '1' : '0';
    }
    return result;
  }

  RestartTimer copyWith({
    String? restartHour,
    String? restartMinute,
    String? restartSecond,
    String? restartWeek,
    bool? timrRestartSwitch,
  }) {
    return RestartTimer(
      restartHour: restartHour ?? this.restartHour,
      restartMinute: restartMinute ?? this.restartMinute,
      restartSecond: restartSecond ?? this.restartSecond,
      restartWeek: restartWeek ?? this.restartWeek,
      timrRestartSwitch: timrRestartSwitch ?? this.timrRestartSwitch,
    );
  }
}
