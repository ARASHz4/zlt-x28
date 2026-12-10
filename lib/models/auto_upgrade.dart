class AutoUpgrade {
  const AutoUpgrade({this.autoValue, this.tr069Enabld});

  final String? autoValue;
  final bool? tr069Enabld;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory AutoUpgrade.fromJson(Map<String, dynamic> json) {
    return AutoUpgrade(
      autoValue: json['autoValue']?.toString(),
      tr069Enabld: json['tr069Enabld'] == null
          ? null
          : _on(json['tr069Enabld']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (autoValue != null) {
      result['autoValue'] = autoValue;
    }
    if (tr069Enabld != null) {
      result['tr069Enabld'] = tr069Enabld == true ? '1' : '0';
    }
    return result;
  }

  AutoUpgrade copyWith({String? autoValue, bool? tr069Enabld}) {
    return AutoUpgrade(
      autoValue: autoValue ?? this.autoValue,
      tr069Enabld: tr069Enabld ?? this.tr069Enabld,
    );
  }
}
