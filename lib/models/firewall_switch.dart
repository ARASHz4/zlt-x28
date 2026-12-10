class FirewallSwitch {
  const FirewallSwitch({this.fwSwitch, this.level});

  final String? fwSwitch;
  final String? level;

  factory FirewallSwitch.fromJson(Map<String, dynamic> json) {
    return FirewallSwitch(
      fwSwitch: json['fw_switch']?.toString(),
      level: json['level']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (fwSwitch != null) {
      result['fw_switch'] = fwSwitch;
    }
    if (level != null) {
      result['level'] = level;
    }
    return result;
  }

  FirewallSwitch copyWith({String? fwSwitch, String? level}) {
    return FirewallSwitch(
      fwSwitch: fwSwitch ?? this.fwSwitch,
      level: level ?? this.level,
    );
  }
}
