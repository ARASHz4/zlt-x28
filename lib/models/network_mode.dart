class NetworkMode {
  const NetworkMode({this.networkMode});

  final String? networkMode;

  factory NetworkMode.fromJson(Map<String, dynamic> json) {
    return NetworkMode(networkMode: json['networkMode']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (networkMode != null) {
      result['networkMode'] = networkMode;
    }
    return result;
  }

  NetworkMode copyWith({String? networkMode}) {
    return NetworkMode(networkMode: networkMode ?? this.networkMode);
  }
}
