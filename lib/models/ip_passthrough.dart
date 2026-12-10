class IpPassthrough {
  const IpPassthrough({
    this.ipPassSwitch,
    this.mac,
    this.mode,
    this.networkMode,
  });

  final String? ipPassSwitch;
  final String? mac;
  final String? mode;
  final String? networkMode;

  factory IpPassthrough.fromJson(Map<String, dynamic> json) {
    return IpPassthrough(
      ipPassSwitch: json['ipPassSwitch']?.toString(),
      mac: json['mac']?.toString(),
      mode: json['mode']?.toString(),
      networkMode: json['networkMode']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ipPassSwitch != null) {
      result['ipPassSwitch'] = ipPassSwitch;
    }
    if (mac != null) {
      result['mac'] = mac;
    }
    if (mode != null) {
      result['mode'] = mode;
    }
    if (networkMode != null) {
      result['networkMode'] = networkMode;
    }
    return result;
  }

  IpPassthrough copyWith({
    String? ipPassSwitch,
    String? mac,
    String? mode,
    String? networkMode,
  }) {
    return IpPassthrough(
      ipPassSwitch: ipPassSwitch ?? this.ipPassSwitch,
      mac: mac ?? this.mac,
      mode: mode ?? this.mode,
      networkMode: networkMode ?? this.networkMode,
    );
  }
}
