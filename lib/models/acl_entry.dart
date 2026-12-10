class AclEntry {
  const AclEntry({
    this.protocol,
    this.ippro,
    this.srcIp,
    this.destIp,
    this.remark,
    this.enableLink,
    this.enableRule,
  });

  final String? protocol;
  final String? ippro;
  final String? srcIp;
  final String? destIp;
  final String? remark;
  final bool? enableLink;
  final bool? enableRule;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory AclEntry.fromJson(Map<String, dynamic> json) {
    return AclEntry(
      protocol: json['protocol']?.toString(),
      ippro: json['ippro']?.toString(),
      srcIp: json['srcIp']?.toString(),
      destIp: json['destIp']?.toString(),
      remark: json['remark']?.toString(),
      enableLink: json['enableLink'] == null ? null : _on(json['enableLink']),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (protocol != null) {
      result['protocol'] = protocol;
    }
    if (ippro != null) {
      result['ippro'] = ippro;
    }
    if (srcIp != null) {
      result['srcIp'] = srcIp;
    }
    if (destIp != null) {
      result['destIp'] = destIp;
    }
    if (remark != null) {
      result['remark'] = remark;
    }
    if (enableLink != null) {
      result['enableLink'] = enableLink;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    return result;
  }

  AclEntry copyWith({
    String? protocol,
    String? ippro,
    String? srcIp,
    String? destIp,
    String? remark,
    bool? enableLink,
    bool? enableRule,
  }) {
    return AclEntry(
      protocol: protocol ?? this.protocol,
      ippro: ippro ?? this.ippro,
      srcIp: srcIp ?? this.srcIp,
      destIp: destIp ?? this.destIp,
      remark: remark ?? this.remark,
      enableLink: enableLink ?? this.enableLink,
      enableRule: enableRule ?? this.enableRule,
    );
  }
}

class AclFilter {
  const AclFilter({this.datas = const <AclEntry>[]});

  final List<AclEntry> datas;

  factory AclFilter.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <AclEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(AclEntry.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return AclFilter(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  AclFilter copyWith({List<AclEntry>? datas}) {
    return AclFilter(datas: datas ?? this.datas);
  }
}
