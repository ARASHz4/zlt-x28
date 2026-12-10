class DefaultFilterEntry {
  const DefaultFilterEntry({this.acceptAll});

  final bool? acceptAll;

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
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (acceptAll != null) {
      result['acceptAll'] = acceptAll;
    }
    return result;
  }

  DefaultFilterEntry copyWith({bool? acceptAll}) {
    return DefaultFilterEntry(acceptAll: acceptAll ?? this.acceptAll);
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
