class SelfCheck {
  const SelfCheck(this._payload);

  final Map<String, dynamic> _payload;

  bool get isEmpty {
    return _payload.isEmpty;
  }

  factory SelfCheck.fromJson(Map<String, dynamic> json) {
    return SelfCheck(Map<String, dynamic>.from(json));
  }

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>.from(_payload);
  }
}
