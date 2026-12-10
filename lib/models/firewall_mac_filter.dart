class FirewallMacFilterEntry {
  const FirewallMacFilterEntry({
    this.mac,
    this.ippro,
    this.remark,
    this.enableRule,
    this.enableLink,
  });

  final String? mac;
  final String? ippro;
  final String? remark;

  final bool? enableRule;
  final bool? enableLink;
  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory FirewallMacFilterEntry.fromJson(Map<String, dynamic> json) {
    return FirewallMacFilterEntry(
      mac: json['mac']?.toString(),
      ippro: json['ippro']?.toString(),
      remark: json['remark']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
      enableLink: json['enableLink'] == null ? null : _on(json['enableLink']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (mac != null) {
      result['mac'] = mac;
    }
    if (ippro != null) {
      result['ippro'] = ippro;
    }
    if (remark != null) {
      result['remark'] = remark;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    if (enableLink != null) {
      result['enableLink'] = enableLink;
    }
    return result;
  }

  FirewallMacFilterEntry copyWith({
    String? mac,
    String? ippro,
    String? remark,
    bool? enableRule,
    bool? enableLink,
  }) {
    return FirewallMacFilterEntry(
      mac: mac ?? this.mac,
      ippro: ippro ?? this.ippro,
      remark: remark ?? this.remark,
      enableRule: enableRule ?? this.enableRule,
      enableLink: enableLink ?? this.enableLink,
    );
  }
}

class FirewallMacFilter {
  const FirewallMacFilter({this.datas = const <FirewallMacFilterEntry>[]});

  final List<FirewallMacFilterEntry> datas;

  factory FirewallMacFilter.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <FirewallMacFilterEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            FirewallMacFilterEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return FirewallMacFilter(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  FirewallMacFilter copyWith({List<FirewallMacFilterEntry>? datas}) {
    return FirewallMacFilter(datas: datas ?? this.datas);
  }
}
