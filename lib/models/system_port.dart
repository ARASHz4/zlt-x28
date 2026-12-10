class SystemPort {
  const SystemPort({this.systemPort});

  final String? systemPort;

  factory SystemPort.fromJson(Map<String, dynamic> json) {
    return SystemPort(systemPort: json['systemPort']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (systemPort != null) {
      result['systemPort'] = systemPort;
    }
    return result;
  }

  SystemPort copyWith({String? systemPort}) {
    return SystemPort(systemPort: systemPort ?? this.systemPort);
  }
}
