class UnlockSim {
  const UnlockSim({this.functionSwitch, this.remainCount});

  final String? functionSwitch;
  final String? remainCount;

  factory UnlockSim.fromJson(Map<String, dynamic> json) {
    return UnlockSim(
      functionSwitch: json['functionSwitch']?.toString(),
      remainCount: json['remainCount']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (functionSwitch != null) {
      result['functionSwitch'] = functionSwitch;
    }
    if (remainCount != null) {
      result['remainCount'] = remainCount;
    }
    return result;
  }

  UnlockSim copyWith({String? functionSwitch, String? remainCount}) {
    return UnlockSim(
      functionSwitch: functionSwitch ?? this.functionSwitch,
      remainCount: remainCount ?? this.remainCount,
    );
  }
}
