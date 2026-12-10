class UrlFilterEntry {
  const UrlFilterEntry({
    this.url,
    this.ippro,
    this.remark,
    this.enableRule,
    this.enableLink,
  });

  final String? url;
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

  factory UrlFilterEntry.fromJson(Map<String, dynamic> json) {
    return UrlFilterEntry(
      url: json['url']?.toString(),
      ippro: json['ippro']?.toString(),
      remark: json['remark']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
      enableLink: json['enableLink'] == null ? null : _on(json['enableLink']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (url != null) {
      result['url'] = url;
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

  UrlFilterEntry copyWith({
    String? url,
    String? ippro,
    String? remark,
    bool? enableRule,
    bool? enableLink,
  }) {
    return UrlFilterEntry(
      url: url ?? this.url,
      ippro: ippro ?? this.ippro,
      remark: remark ?? this.remark,
      enableRule: enableRule ?? this.enableRule,
      enableLink: enableLink ?? this.enableLink,
    );
  }
}

class UrlFilter {
  const UrlFilter({this.datas = const <UrlFilterEntry>[]});

  final List<UrlFilterEntry> datas;

  factory UrlFilter.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <UrlFilterEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(UrlFilterEntry.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return UrlFilter(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  UrlFilter copyWith({List<UrlFilterEntry>? datas}) {
    return UrlFilter(datas: datas ?? this.datas);
  }
}
