class MultiWanConfig {
  const MultiWanConfig(this._payload);

  final Map<String, dynamic> _payload;

  factory MultiWanConfig.fromJson(Map<String, dynamic> json) {
    return MultiWanConfig(Map<String, dynamic>.from(json));
  }

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>.from(_payload);
  }
}
