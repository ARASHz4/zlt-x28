class Gre {
  const Gre({
    this.greIpValue,
    this.peerIpValue,
    this.tunnel,
    this.url,
    this.workLevel,
    this.greDefaultGW,
    this.greStatus,
    this.greSwitch,
    this.greNatSwitch,
    this.l2tpv3Switch,
  });

  final String? greIpValue;
  final String? peerIpValue;
  final String? tunnel;
  final String? url;
  final String? workLevel;
  final String? greDefaultGW;
  final String? greStatus;
  final bool? greSwitch;
  final bool? greNatSwitch;
  final bool? l2tpv3Switch;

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
      workLevel: json['workLevel']?.toString(),
      greDefaultGW: json['greDefaultGW']?.toString(),
      greStatus: json['greStatus']?.toString(),
      greSwitch: json['greSwitch'] == null ? null : _on(json['greSwitch']),
      greNatSwitch: json['greNatSwitch'] == null
          ? null
          : _on(json['greNatSwitch']),
      l2tpv3Switch: json['l2tpv3Switch'] == null
          ? null
          : _on(json['l2tpv3Switch']),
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
    if (workLevel != null) {
      result['workLevel'] = workLevel;
    }
    if (greDefaultGW != null) {
      result['greDefaultGW'] = greDefaultGW;
    }
    if (greStatus != null) {
      result['greStatus'] = greStatus;
    }
    if (greSwitch != null) {
      result['greSwitch'] = greSwitch == true ? '1' : '0';
    }
    if (greNatSwitch != null) {
      result['greNatSwitch'] = greNatSwitch == true ? '1' : '0';
    }
    if (l2tpv3Switch != null) {
      result['l2tpv3Switch'] = l2tpv3Switch == true ? '1' : '0';
    }
    return result;
  }

  Gre copyWith({
    String? greIpValue,
    String? peerIpValue,
    String? tunnel,
    String? url,
    String? workLevel,
    String? greDefaultGW,
    String? greStatus,
    bool? greSwitch,
    bool? greNatSwitch,
    bool? l2tpv3Switch,
  }) {
    return Gre(
      greIpValue: greIpValue ?? this.greIpValue,
      peerIpValue: peerIpValue ?? this.peerIpValue,
      tunnel: tunnel ?? this.tunnel,
      url: url ?? this.url,
      workLevel: workLevel ?? this.workLevel,
      greDefaultGW: greDefaultGW ?? this.greDefaultGW,
      greStatus: greStatus ?? this.greStatus,
      greSwitch: greSwitch ?? this.greSwitch,
      greNatSwitch: greNatSwitch ?? this.greNatSwitch,
      l2tpv3Switch: l2tpv3Switch ?? this.l2tpv3Switch,
    );
  }
}
