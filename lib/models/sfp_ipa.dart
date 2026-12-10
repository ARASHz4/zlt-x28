class SfpIpa {
  const SfpIpa({this.sfpIpaSwitch});

  final String? sfpIpaSwitch;

  factory SfpIpa.fromJson(Map<String, dynamic> json) {
    return SfpIpa(sfpIpaSwitch: json['sfpIpaSwitch']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (sfpIpaSwitch != null) {
      result['sfpIpaSwitch'] = sfpIpaSwitch;
    }
    return result;
  }

  SfpIpa copyWith({String? sfpIpaSwitch}) {
    return SfpIpa(sfpIpaSwitch: sfpIpaSwitch ?? this.sfpIpaSwitch);
  }
}
