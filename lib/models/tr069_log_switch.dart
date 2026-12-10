class Tr069LogSwitch {
  const Tr069LogSwitch({this.switchValue});

  final String? switchValue;

  factory Tr069LogSwitch.fromJson(Map<String, dynamic> json) {
    return Tr069LogSwitch(switchValue: json['switch']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (switchValue != null) {
      result['switch'] = switchValue;
    }
    return result;
  }

  Tr069LogSwitch copyWith({String? switchValue}) {
    return Tr069LogSwitch(switchValue: switchValue ?? this.switchValue);
  }
}
