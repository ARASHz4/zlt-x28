class UnormalReboot {
  const UnormalReboot({this.sysUnormalRebootSwitch});

  final String? sysUnormalRebootSwitch;

  factory UnormalReboot.fromJson(Map<String, dynamic> json) {
    return UnormalReboot(
      sysUnormalRebootSwitch: json['sysUnormalRebootSwitch']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (sysUnormalRebootSwitch != null) {
      result['sysUnormalRebootSwitch'] = sysUnormalRebootSwitch;
    }
    return result;
  }

  UnormalReboot copyWith({String? sysUnormalRebootSwitch}) {
    return UnormalReboot(
      sysUnormalRebootSwitch:
          sysUnormalRebootSwitch ?? this.sysUnormalRebootSwitch,
    );
  }
}
