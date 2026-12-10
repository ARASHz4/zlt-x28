class RemoteWebPort {
  const RemoteWebPort({this.remotePort, this.remoteHttpsPort, this.httpType});

  final String? remotePort;
  final String? remoteHttpsPort;
  final String? httpType;

  factory RemoteWebPort.fromJson(Map<String, dynamic> json) {
    return RemoteWebPort(
      remotePort: json['remotePort']?.toString(),
      remoteHttpsPort: json['remoteHttpsPort']?.toString(),
      httpType: json['http_type']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (remotePort != null) {
      result['remotePort'] = remotePort;
    }
    if (remoteHttpsPort != null) {
      result['remoteHttpsPort'] = remoteHttpsPort;
    }
    if (httpType != null) {
      result['http_type'] = httpType;
    }
    return result;
  }

  RemoteWebPort copyWith({
    String? remotePort,
    String? remoteHttpsPort,
    String? httpType,
  }) {
    return RemoteWebPort(
      remotePort: remotePort ?? this.remotePort,
      remoteHttpsPort: remoteHttpsPort ?? this.remoteHttpsPort,
      httpType: httpType ?? this.httpType,
    );
  }
}
