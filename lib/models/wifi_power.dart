class WifiPower {
  const WifiPower({this.txPower, this.txPower5g});

  final String? txPower;
  final String? txPower5g;

  factory WifiPower.fromJson(Map<String, dynamic> json) {
    return WifiPower(
      txPower: json['txPower']?.toString(),
      txPower5g: json['txPower5g']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (txPower != null) {
      result['txPower'] = txPower;
    }
    if (txPower5g != null) {
      result['txPower5g'] = txPower5g;
    }
    return result;
  }

  WifiPower copyWith({String? txPower, String? txPower5g}) {
    return WifiPower(
      txPower: txPower ?? this.txPower,
      txPower5g: txPower5g ?? this.txPower5g,
    );
  }
}
