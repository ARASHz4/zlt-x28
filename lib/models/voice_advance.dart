class VoiceAdvance {
  const VoiceAdvance({
    this.dialDelay,
    this.hotLine,
    this.slicTxGain,
    this.slicRxGain,
    this.digtiSw,
    this.polaritySw,
    this.digitRules,
  });

  final String? dialDelay;
  final String? hotLine;
  final String? slicTxGain;
  final String? slicRxGain;
  final bool? digtiSw;
  final bool? polaritySw;
  final String? digitRules;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory VoiceAdvance.fromJson(Map<String, dynamic> json) {
    return VoiceAdvance(
      dialDelay: json['dialDelay']?.toString(),
      hotLine: json['hotLine']?.toString(),
      slicTxGain: json['slicTxGain']?.toString(),
      slicRxGain: json['slicRxGain']?.toString(),
      digtiSw: json['digtiSw'] == null ? null : _on(json['digtiSw']),
      polaritySw: json['polaritySw'] == null ? null : _on(json['polaritySw']),
      digitRules: json['digitRules']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (dialDelay != null) {
      result['dialDelay'] = dialDelay;
    }
    if (hotLine != null) {
      result['hotLine'] = hotLine;
    }
    if (slicTxGain != null) {
      result['slicTxGain'] = slicTxGain;
    }
    if (slicRxGain != null) {
      result['slicRxGain'] = slicRxGain;
    }
    if (digtiSw != null) {
      result['digtiSw'] = digtiSw == true ? '1' : '0';
    }
    if (polaritySw != null) {
      result['polaritySw'] = polaritySw == true ? '1' : '0';
    }
    if (digitRules != null) {
      result['digitRules'] = digitRules;
    }
    return result;
  }

  VoiceAdvance copyWith({
    String? dialDelay,
    String? hotLine,
    String? slicTxGain,
    String? slicRxGain,
    bool? digtiSw,
    bool? polaritySw,
    String? digitRules,
  }) {
    return VoiceAdvance(
      dialDelay: dialDelay ?? this.dialDelay,
      hotLine: hotLine ?? this.hotLine,
      slicTxGain: slicTxGain ?? this.slicTxGain,
      slicRxGain: slicRxGain ?? this.slicRxGain,
      digtiSw: digtiSw ?? this.digtiSw,
      polaritySw: polaritySw ?? this.polaritySw,
      digitRules: digitRules ?? this.digitRules,
    );
  }
}
