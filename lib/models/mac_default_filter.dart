class MacDefaultFilterEntry {
  const MacDefaultFilterEntry({this.acceptAll, this.enableRule, this.ippro});

  final bool? acceptAll;
  final bool? enableRule;
  final String? ippro;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory MacDefaultFilterEntry.fromJson(Map<String, dynamic> json) {
    return MacDefaultFilterEntry(
      acceptAll: json['acceptAll'] == null ? null : _on(json['acceptAll']),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
      ippro: json['ippro']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (acceptAll != null) {
      result['acceptAll'] = acceptAll;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    if (ippro != null) {
      result['ippro'] = ippro;
    }
    return result;
  }

  MacDefaultFilterEntry copyWith({
    bool? acceptAll,
    bool? enableRule,
    String? ippro,
  }) {
    return MacDefaultFilterEntry(
      acceptAll: acceptAll ?? this.acceptAll,
      enableRule: enableRule ?? this.enableRule,
      ippro: ippro ?? this.ippro,
    );
  }
}

class MacDefaultFilter {
  const MacDefaultFilter({this.datas = const <MacDefaultFilterEntry>[]});

  final List<MacDefaultFilterEntry> datas;

  factory MacDefaultFilter.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <MacDefaultFilterEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            MacDefaultFilterEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return MacDefaultFilter(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  MacDefaultFilter copyWith({List<MacDefaultFilterEntry>? datas}) {
    return MacDefaultFilter(datas: datas ?? this.datas);
  }
}
