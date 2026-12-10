class SimStatus {
  const SimStatus({
    this.lockPinFlag,
    this.lockPinSwitch,
    this.lockPukFlag,
    this.pinLeftTimes,
    this.pukLeftTimes,
  });

  final String? lockPinFlag;
  final String? lockPinSwitch;
  final String? lockPukFlag;
  final String? pinLeftTimes;
  final String? pukLeftTimes;

  factory SimStatus.fromJson(Map<String, dynamic> json) {
    return SimStatus(
      lockPinFlag: json['lock_pin_flag']?.toString(),
      lockPinSwitch: json['lock_pin_switch']?.toString(),
      lockPukFlag: json['lock_puk_flag']?.toString(),
      pinLeftTimes: json['pin_left_times']?.toString(),
      pukLeftTimes: json['puk_left_times']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (lockPinFlag != null) {
      result['lock_pin_flag'] = lockPinFlag;
    }
    if (lockPinSwitch != null) {
      result['lock_pin_switch'] = lockPinSwitch;
    }
    if (lockPukFlag != null) {
      result['lock_puk_flag'] = lockPukFlag;
    }
    if (pinLeftTimes != null) {
      result['pin_left_times'] = pinLeftTimes;
    }
    if (pukLeftTimes != null) {
      result['puk_left_times'] = pukLeftTimes;
    }
    return result;
  }

  SimStatus copyWith({
    String? lockPinFlag,
    String? lockPinSwitch,
    String? lockPukFlag,
    String? pinLeftTimes,
    String? pukLeftTimes,
  }) {
    return SimStatus(
      lockPinFlag: lockPinFlag ?? this.lockPinFlag,
      lockPinSwitch: lockPinSwitch ?? this.lockPinSwitch,
      lockPukFlag: lockPukFlag ?? this.lockPukFlag,
      pinLeftTimes: pinLeftTimes ?? this.pinLeftTimes,
      pukLeftTimes: pukLeftTimes ?? this.pukLeftTimes,
    );
  }
}
