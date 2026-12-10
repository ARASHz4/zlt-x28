class ModemLogSwitch {
  const ModemLogSwitch({this.outputMode, this.modemLogSwitch});

  final String? outputMode;
  final bool? modemLogSwitch;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory ModemLogSwitch.fromJson(Map<String, dynamic> json) {
    return ModemLogSwitch(
      outputMode: json['outputMode']?.toString(),
      modemLogSwitch: json['modemLogSwitch'] == null
          ? null
          : _on(json['modemLogSwitch']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (outputMode != null) {
      result['outputMode'] = outputMode;
    }
    if (modemLogSwitch != null) {
      result['modemLogSwitch'] = modemLogSwitch == true ? '1' : '0';
    }
    return result;
  }

  ModemLogSwitch copyWith({String? outputMode, bool? modemLogSwitch}) {
    return ModemLogSwitch(
      outputMode: outputMode ?? this.outputMode,
      modemLogSwitch: modemLogSwitch ?? this.modemLogSwitch,
    );
  }
}
