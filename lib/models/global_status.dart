class GlobalStatus {
  const GlobalStatus({this.localIp});

  final String? localIp;

  factory GlobalStatus.fromJson(Map<String, dynamic> json) {
    return GlobalStatus(localIp: json['localIP']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (localIp != null) {
      result['localIP'] = localIp;
    }
    return result;
  }

  GlobalStatus copyWith({String? localIp}) {
    return GlobalStatus(localIp: localIp ?? this.localIp);
  }
}
