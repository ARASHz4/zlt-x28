class OneNet {
  const OneNet({this.onenet});

  final String? onenet;

  factory OneNet.fromJson(Map<String, dynamic> json) {
    return OneNet(onenet: json['onenet']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (onenet != null) {
      result['onenet'] = onenet;
    }
    return result;
  }

  OneNet copyWith({String? onenet}) {
    return OneNet(onenet: onenet ?? this.onenet);
  }
}
