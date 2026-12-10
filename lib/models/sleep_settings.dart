class SleepSettings {
  const SleepSettings({this.sleepTime});

  final String? sleepTime;

  factory SleepSettings.fromJson(Map<String, dynamic> json) {
    return SleepSettings(sleepTime: json['sleepTime']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (sleepTime != null) {
      result['sleepTime'] = sleepTime;
    }
    return result;
  }

  SleepSettings copyWith({String? sleepTime}) {
    return SleepSettings(sleepTime: sleepTime ?? this.sleepTime);
  }
}
