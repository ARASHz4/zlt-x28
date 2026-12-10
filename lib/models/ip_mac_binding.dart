class IpMacBindingEntry {
  const IpMacBindingEntry({
    this.ip,
    this.mac,
    this.remark,
    this.enableRule,
    this.ippro,
    this.flag,
  });

  final String? ip;
  final String? mac;
  final String? remark;
  final bool? enableRule;
  final String? ippro;
  final String? flag;

  static String _str(dynamic value) {
    return value?.toString() ?? '';
  }

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory IpMacBindingEntry.fromJson(Map<String, dynamic> json) {
    return IpMacBindingEntry(
      ip: _str(json['ip']),
      mac: _str(json['mac']),
      remark: json['remark']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
      ippro: json['ippro']?.toString(),
      flag: json['flag']?.toString(),
    );
  }

  IpMacBindingEntry copyWith({
    String? ip,
    String? mac,
    String? remark,
    bool? enableRule,
    String? ippro,
    String? flag,
  }) {
    return IpMacBindingEntry(
      ip: ip ?? this.ip,
      mac: mac ?? this.mac,
      remark: remark ?? this.remark,
      enableRule: enableRule ?? this.enableRule,
      ippro: ippro ?? this.ippro,
      flag: flag ?? this.flag,
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ip != null) {
      result['ip'] = ip;
    }
    if (mac != null) {
      result['mac'] = mac;
    }
    if (remark != null) {
      result['remark'] = remark;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    if (ippro != null) {
      result['ippro'] = ippro;
    }
    if (flag != null) {
      result['flag'] = flag;
    }
    return result;
  }
}

class IpMacBinding {
  const IpMacBinding({this.datas = const <IpMacBindingEntry>[]});

  final List<IpMacBindingEntry> datas;

  factory IpMacBinding.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <IpMacBindingEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            IpMacBindingEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return IpMacBinding(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  IpMacBinding copyWith({List<IpMacBindingEntry>? datas}) {
    return IpMacBinding(datas: datas ?? this.datas);
  }
}
