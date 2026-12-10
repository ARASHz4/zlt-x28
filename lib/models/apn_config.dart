class ApnConfig {
  const ApnConfig(this._payload);

  final Map<String, dynamic> _payload;

  factory ApnConfig.fromJson(Map<String, dynamic> json) {
    return ApnConfig(Map<String, dynamic>.from(json));
  }

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>.from(_payload);
  }
}
