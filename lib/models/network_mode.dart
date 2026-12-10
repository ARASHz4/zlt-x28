class NetworkMode {
  const NetworkMode({this.networkMode, this.displayMode});

  final String? networkMode;
  final String? displayMode;

  factory NetworkMode.fromJson(Map<String, dynamic> json) {
    return NetworkMode(
      networkMode: json['networkMode']?.toString(),
      displayMode: json['display_mode']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (networkMode != null) {
      result['networkMode'] = networkMode;
    }
    if (displayMode != null) {
      result['display_mode'] = displayMode;
    }
    return result;
  }

  NetworkMode copyWith({String? networkMode, String? displayMode}) {
    return NetworkMode(
      networkMode: networkMode ?? this.networkMode,
      displayMode: displayMode ?? this.displayMode,
    );
  }
}
