class MacDefaultFilterEntry {
  const MacDefaultFilterEntry({this.acceptAll});

  final bool? acceptAll;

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
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (acceptAll != null) {
      result['acceptAll'] = acceptAll;
    }
    return result;
  }

  MacDefaultFilterEntry copyWith({bool? acceptAll}) {
    return MacDefaultFilterEntry(acceptAll: acceptAll ?? this.acceptAll);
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
