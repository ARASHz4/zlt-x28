class Dmz {
  const Dmz({this.enabled, this.ip});

  final String? enabled;
  final String? ip;

  factory Dmz.fromJson(Map<String, dynamic> json) {
    return Dmz(
      enabled: json['enabled']?.toString(),
      ip: json['ip']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (enabled != null) {
      result['enabled'] = enabled;
    }
    if (ip != null) {
      result['ip'] = ip;
    }
    return result;
  }

  Dmz copyWith({String? enabled, String? ip}) {
    return Dmz(enabled: enabled ?? this.enabled, ip: ip ?? this.ip);
  }
}
