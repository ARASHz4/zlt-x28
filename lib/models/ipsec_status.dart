class IpsecStatus {
  const IpsecStatus(this._payload);

  final Map<String, dynamic> _payload;

  bool get isEmpty {
    return _payload.isEmpty;
  }

  factory IpsecStatus.fromJson(Map<String, dynamic> json) {
    return IpsecStatus(Map<String, dynamic>.from(json));
  }

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>.from(_payload);
  }
}
