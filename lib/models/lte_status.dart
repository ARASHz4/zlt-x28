class LteStatus {
  const LteStatus(this._payload);

  final Map<String, dynamic> _payload;

  bool get isEmpty {
    return _payload.isEmpty;
  }

  factory LteStatus.fromJson(Map<String, dynamic> json) {
    return LteStatus(Map<String, dynamic>.from(json));
  }

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>.from(_payload);
  }
}
