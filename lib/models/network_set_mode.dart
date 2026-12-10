class NetworkSetMode {
  const NetworkSetMode({
    this.deviceMode,
    this.dialMode,
    this.flightMode,
    this.lteCA,
    this.mode5g,
    this.networkMode,
    this.nrCA,
    this.roamingEnable,
  });

  final String? deviceMode;
  final String? dialMode;
  final String? flightMode;
  final String? lteCA;
  final String? mode5g;
  final String? networkMode;
  final String? nrCA;
  final String? roamingEnable;

  factory NetworkSetMode.fromJson(Map<String, dynamic> json) {
    return NetworkSetMode(
      deviceMode: json['deviceMode']?.toString(),
      dialMode: json['dialMode']?.toString(),
      flightMode: json['flightMode']?.toString(),
      lteCA: json['lteCA']?.toString(),
      mode5g: json['mode5g']?.toString(),
      networkMode: json['networkMode']?.toString(),
      nrCA: json['nrCA']?.toString(),
      roamingEnable: json['roamingEnable']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (deviceMode != null) {
      result['deviceMode'] = deviceMode;
    }
    if (dialMode != null) {
      result['dialMode'] = dialMode;
    }
    if (flightMode != null) {
      result['flightMode'] = flightMode;
    }
    if (lteCA != null) {
      result['lteCA'] = lteCA;
    }
    if (mode5g != null) {
      result['mode5g'] = mode5g;
    }
    if (networkMode != null) {
      result['networkMode'] = networkMode;
    }
    if (nrCA != null) {
      result['nrCA'] = nrCA;
    }
    if (roamingEnable != null) {
      result['roamingEnable'] = roamingEnable;
    }
    return result;
  }

  NetworkSetMode copyWith({
    String? deviceMode,
    String? dialMode,
    String? flightMode,
    String? lteCA,
    String? mode5g,
    String? networkMode,
    String? nrCA,
    String? roamingEnable,
  }) {
    return NetworkSetMode(
      deviceMode: deviceMode ?? this.deviceMode,
      dialMode: dialMode ?? this.dialMode,
      flightMode: flightMode ?? this.flightMode,
      lteCA: lteCA ?? this.lteCA,
      mode5g: mode5g ?? this.mode5g,
      networkMode: networkMode ?? this.networkMode,
      nrCA: nrCA ?? this.nrCA,
      roamingEnable: roamingEnable ?? this.roamingEnable,
    );
  }
}
