class Wlan5gTpc {
  const Wlan5gTpc({this.tpcSwitch});

  final String? tpcSwitch;

  factory Wlan5gTpc.fromJson(Map<String, dynamic> json) {
    return Wlan5gTpc(tpcSwitch: json['tpcSwitch']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (tpcSwitch != null) {
      result['tpcSwitch'] = tpcSwitch;
    }
    return result;
  }

  Wlan5gTpc copyWith({String? tpcSwitch}) {
    return Wlan5gTpc(tpcSwitch: tpcSwitch ?? this.tpcSwitch);
  }
}
