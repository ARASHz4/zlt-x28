class ArpAging {
  const ArpAging({this.arpTime});

  final String? arpTime;

  static String? _pick(Map<String, dynamic> json) {
    const keys = <String>['arpTime', 'arp_time', 'arpAging', 'aging', 'value'];
    for (final key in keys) {
      final text = json[key]?.toString().trim() ?? '';
      if (text.isNotEmpty && text != 'NULL') {
        return text;
      }
    }
    return null;
  }

  factory ArpAging.fromJson(Map<String, dynamic> json) {
    return ArpAging(arpTime: _pick(json));
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (arpTime != null) {
      result['arpTime'] = arpTime;
    }
    return result;
  }

  ArpAging copyWith({String? arpTime}) {
    return ArpAging(arpTime: arpTime ?? this.arpTime);
  }
}
