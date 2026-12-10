class SipAlg {
  const SipAlg({
    this.sipPort,
    this.sipStartPort,
    this.sipEndPort,
    this.sipSwich,
    this.sipRedirectSwitch,
  });

  final String? sipPort;
  final String? sipStartPort;
  final String? sipEndPort;
  final bool? sipSwich;
  final bool? sipRedirectSwitch;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory SipAlg.fromJson(Map<String, dynamic> json) {
    return SipAlg(
      sipPort: json['sipPort']?.toString(),
      sipStartPort: json['sipStartPort']?.toString(),
      sipEndPort: json['sipEndPort']?.toString(),
      sipSwich: json['sipSwich'] == null ? null : _on(json['sipSwich']),
      sipRedirectSwitch: json['sipRedirectSwitch'] == null
          ? null
          : _on(json['sipRedirectSwitch']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (sipPort != null) {
      result['sipPort'] = sipPort;
    }
    if (sipStartPort != null) {
      result['sipStartPort'] = sipStartPort;
    }
    if (sipEndPort != null) {
      result['sipEndPort'] = sipEndPort;
    }
    if (sipSwich != null) {
      result['sipSwich'] = sipSwich == true ? '1' : '0';
    }
    if (sipRedirectSwitch != null) {
      result['sipRedirectSwitch'] = sipRedirectSwitch == true ? '1' : '0';
    }
    return result;
  }

  SipAlg copyWith({
    String? sipPort,
    String? sipStartPort,
    String? sipEndPort,
    bool? sipSwich,
    bool? sipRedirectSwitch,
  }) {
    return SipAlg(
      sipPort: sipPort ?? this.sipPort,
      sipStartPort: sipStartPort ?? this.sipStartPort,
      sipEndPort: sipEndPort ?? this.sipEndPort,
      sipSwich: sipSwich ?? this.sipSwich,
      sipRedirectSwitch: sipRedirectSwitch ?? this.sipRedirectSwitch,
    );
  }
}
