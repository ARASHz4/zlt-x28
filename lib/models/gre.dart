class Gre {
  const Gre({
    this.greIpValue,
    this.peerIpValue,
    this.tunnel,
    this.url,
    this.greSwitch,
  });

  final String? greIpValue;
  final String? peerIpValue;
  final String? tunnel;
  final String? url;
  final bool? greSwitch;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory Gre.fromJson(Map<String, dynamic> json) {
    return Gre(
      greIpValue: json['greIpValue']?.toString(),
      peerIpValue: json['peerIpValue']?.toString(),
      tunnel: json['tunnel']?.toString(),
      url: json['url']?.toString(),
      greSwitch: json['greSwitch'] == null ? null : _on(json['greSwitch']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (greIpValue != null) {
      result['greIpValue'] = greIpValue;
    }
    if (peerIpValue != null) {
      result['peerIpValue'] = peerIpValue;
    }
    if (tunnel != null) {
      result['tunnel'] = tunnel;
    }
    if (url != null) {
      result['url'] = url;
    }
    if (greSwitch != null) {
      result['greSwitch'] = greSwitch == true ? '1' : '0';
    }
    return result;
  }

  Gre copyWith({
    String? greIpValue,
    String? peerIpValue,
    String? tunnel,
    String? url,
    bool? greSwitch,
  }) {
    return Gre(
      greIpValue: greIpValue ?? this.greIpValue,
      peerIpValue: peerIpValue ?? this.peerIpValue,
      tunnel: tunnel ?? this.tunnel,
      url: url ?? this.url,
      greSwitch: greSwitch ?? this.greSwitch,
    );
  }
}
