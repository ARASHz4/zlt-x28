class WarmControl {
  const WarmControl({this.warmSwitch, this.warmValue});

  final String? warmSwitch;
  final String? warmValue;

  factory WarmControl.fromJson(Map<String, dynamic> json) {
    return WarmControl(
      warmSwitch: json['warmSwitch']?.toString(),
      warmValue: json['warmValue']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (warmSwitch != null) {
      result['warmSwitch'] = warmSwitch;
    }
    if (warmValue != null) {
      result['warmValue'] = warmValue;
    }
    return result;
  }

  WarmControl copyWith({String? warmSwitch, String? warmValue}) {
    return WarmControl(
      warmSwitch: warmSwitch ?? this.warmSwitch,
      warmValue: warmValue ?? this.warmValue,
    );
  }
}
