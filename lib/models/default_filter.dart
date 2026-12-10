class DefaultFilterEntry {
  const DefaultFilterEntry({this.acceptAll, this.enableRule, this.ippro});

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

  factory DefaultFilterEntry.fromJson(Map<String, dynamic> json) {
    return DefaultFilterEntry(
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

  DefaultFilterEntry copyWith({
    bool? acceptAll,
    bool? enableRule,
    String? ippro,
  }) {
    return DefaultFilterEntry(
      acceptAll: acceptAll ?? this.acceptAll,
      enableRule: enableRule ?? this.enableRule,
      ippro: ippro ?? this.ippro,
    );
  }
}

class DefaultFilter {
  const DefaultFilter({this.datas = const <DefaultFilterEntry>[]});

  final List<DefaultFilterEntry> datas;

  factory DefaultFilter.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <DefaultFilterEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            DefaultFilterEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return DefaultFilter(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  DefaultFilter copyWith({List<DefaultFilterEntry>? datas}) {
    return DefaultFilter(datas: datas ?? this.datas);
  }
}
