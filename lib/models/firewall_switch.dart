class FirewallSwitch {
  const FirewallSwitch({this.fwSwitch});

  final String? fwSwitch;

  factory FirewallSwitch.fromJson(Map<String, dynamic> json) {
    return FirewallSwitch(fwSwitch: json['fw_switch']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (fwSwitch != null) {
      result['fw_switch'] = fwSwitch;
    }
    return result;
  }

  FirewallSwitch copyWith({String? fwSwitch}) {
    return FirewallSwitch(fwSwitch: fwSwitch ?? this.fwSwitch);
  }
}
