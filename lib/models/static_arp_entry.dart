class StaticArpEntry {
  const StaticArpEntry({
    this.ip,
    this.remark,
    this.mac,
    this.ippro,
    this.enableRule,
  });

  final String? ip;
  final String? remark;
  final String? mac;
  final String? ippro;
  final bool? enableRule;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory StaticArpEntry.fromJson(Map<String, dynamic> json) {
    return StaticArpEntry(
      ip: json['ip']?.toString(),
      remark: json['remark']?.toString(),
      mac: json['mac']?.toString(),
      ippro: json['ippro']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ip != null) {
      result['ip'] = ip;
    }
    if (remark != null) {
      result['remark'] = remark;
    }
    if (mac != null) {
      result['mac'] = mac;
    }
    if (ippro != null) {
      result['ippro'] = ippro;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    return result;
  }

  StaticArpEntry copyWith({
    String? ip,
    String? remark,
    String? mac,
    String? ippro,
    bool? enableRule,
  }) {
    return StaticArpEntry(
      ip: ip ?? this.ip,
      remark: remark ?? this.remark,
      mac: mac ?? this.mac,
      ippro: ippro ?? this.ippro,
      enableRule: enableRule ?? this.enableRule,
    );
  }
}

class StaticArpBinding {
  const StaticArpBinding({this.datas = const <StaticArpEntry>[]});

  final List<StaticArpEntry> datas;

  factory StaticArpBinding.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <StaticArpEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(StaticArpEntry.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return StaticArpBinding(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  StaticArpBinding copyWith({List<StaticArpEntry>? datas}) {
    return StaticArpBinding(datas: datas ?? this.datas);
  }
}
