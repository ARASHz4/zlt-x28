class AdbSwitch {
  const AdbSwitch({this.adbSwitch});

  final String? adbSwitch;

  factory AdbSwitch.fromJson(Map<String, dynamic> json) {
    return AdbSwitch(adbSwitch: json['adbSwitch']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (adbSwitch != null) {
      result['adbSwitch'] = adbSwitch;
    }
    return result;
  }

  AdbSwitch copyWith({String? adbSwitch}) {
    return AdbSwitch(adbSwitch: adbSwitch ?? this.adbSwitch);
  }
}
