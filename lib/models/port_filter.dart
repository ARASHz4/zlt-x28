class PortFilterEntry {
  const PortFilterEntry({
    this.port,
    this.protocol,
    this.ippro,
    this.remark,
    this.enableRule,
    this.enableLink,
  });

  final String? port;
  final String? protocol;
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

  factory PortFilterEntry.fromJson(Map<String, dynamic> json) {
    return PortFilterEntry(
      port: json['port']?.toString(),
      protocol: json['protocol']?.toString(),
      ippro: json['ippro']?.toString(),
      remark: json['remark']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
      enableLink: json['enableLink'] == null ? null : _on(json['enableLink']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (port != null) {
      result['port'] = port;
    }
    if (protocol != null) {
      result['protocol'] = protocol;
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

  PortFilterEntry copyWith({
    String? port,
    String? protocol,
    String? ippro,
    String? remark,
    bool? enableRule,
    bool? enableLink,
  }) {
    return PortFilterEntry(
      port: port ?? this.port,
      protocol: protocol ?? this.protocol,
      ippro: ippro ?? this.ippro,
      remark: remark ?? this.remark,
      enableRule: enableRule ?? this.enableRule,
      enableLink: enableLink ?? this.enableLink,
    );
  }
}

class PortFilter {
  const PortFilter({this.datas = const <PortFilterEntry>[]});

  final List<PortFilterEntry> datas;

  factory PortFilter.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <PortFilterEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            PortFilterEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return PortFilter(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  PortFilter copyWith({List<PortFilterEntry>? datas}) {
    return PortFilter(datas: datas ?? this.datas);
  }
}
