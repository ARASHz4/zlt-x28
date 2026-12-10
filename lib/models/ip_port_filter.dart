class IpPortFilterEntry {
  const IpPortFilterEntry({
    this.protocol,
    this.ippro,
    this.ipBegin,
    this.ipEnd,
    this.ipBegin2,
    this.ipEnd2,
    this.srcPort,
    this.destPort,
    this.remark,
    this.ip,
    this.destIp,
    this.enableRule,
    this.enableLink,
  });

  final String? protocol;
  final String? ippro;
  final String? ipBegin;
  final String? ipEnd;
  final String? ipBegin2;
  final String? ipEnd2;
  final String? srcPort;
  final String? destPort;
  final String? remark;
  final String? ip;
  final String? destIp;

  final bool? enableRule;
  final bool? enableLink;
  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory IpPortFilterEntry.fromJson(Map<String, dynamic> json) {
    return IpPortFilterEntry(
      protocol: json['protocol']?.toString(),
      ippro: json['ippro']?.toString(),
      ipBegin: json['ipBegin']?.toString(),
      ipEnd: json['ipEnd']?.toString(),
      ipBegin2: json['ipBegin2']?.toString(),
      ipEnd2: json['ipEnd2']?.toString(),
      srcPort: json['srcPort']?.toString(),
      destPort: json['destPort']?.toString(),
      remark: json['remark']?.toString(),
      ip: json['ip']?.toString(),
      destIp: json['destIp']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
      enableLink: json['enableLink'] == null ? null : _on(json['enableLink']),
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
    if (ipBegin != null) {
      result['ipBegin'] = ipBegin;
    }
    if (ipEnd != null) {
      result['ipEnd'] = ipEnd;
    }
    if (ipBegin2 != null) {
      result['ipBegin2'] = ipBegin2;
    }
    if (ipEnd2 != null) {
      result['ipEnd2'] = ipEnd2;
    }
    if (srcPort != null) {
      result['srcPort'] = srcPort;
    }
    if (destPort != null) {
      result['destPort'] = destPort;
    }
    if (remark != null) {
      result['remark'] = remark;
    }
    if (ip != null) {
      result['ip'] = ip;
    }
    if (destIp != null) {
      result['destIp'] = destIp;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    if (enableLink != null) {
      result['enableLink'] = enableLink;
    }
    return result;
  }

  IpPortFilterEntry copyWith({
    String? protocol,
    String? ippro,
    String? ipBegin,
    String? ipEnd,
    String? ipBegin2,
    String? ipEnd2,
    String? srcPort,
    String? destPort,
    String? remark,
    String? ip,
    String? destIp,
    bool? enableRule,
    bool? enableLink,
  }) {
    return IpPortFilterEntry(
      protocol: protocol ?? this.protocol,
      ippro: ippro ?? this.ippro,
      ipBegin: ipBegin ?? this.ipBegin,
      ipEnd: ipEnd ?? this.ipEnd,
      ipBegin2: ipBegin2 ?? this.ipBegin2,
      ipEnd2: ipEnd2 ?? this.ipEnd2,
      srcPort: srcPort ?? this.srcPort,
      destPort: destPort ?? this.destPort,
      remark: remark ?? this.remark,
      ip: ip ?? this.ip,
      destIp: destIp ?? this.destIp,
      enableRule: enableRule ?? this.enableRule,
      enableLink: enableLink ?? this.enableLink,
    );
  }
}

class IpPortFilter {
  const IpPortFilter({this.datas = const <IpPortFilterEntry>[]});

  final List<IpPortFilterEntry> datas;

  factory IpPortFilter.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <IpPortFilterEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            IpPortFilterEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return IpPortFilter(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  IpPortFilter copyWith({List<IpPortFilterEntry>? datas}) {
    return IpPortFilter(datas: datas ?? this.datas);
  }
}
