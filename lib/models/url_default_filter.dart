class UrlDefaultFilterEntry {
  const UrlDefaultFilterEntry({this.acceptAll});

  final bool? acceptAll;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory UrlDefaultFilterEntry.fromJson(Map<String, dynamic> json) {
    return UrlDefaultFilterEntry(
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

  UrlDefaultFilterEntry copyWith({bool? acceptAll}) {
    return UrlDefaultFilterEntry(acceptAll: acceptAll ?? this.acceptAll);
  }
}

class UrlDefaultFilter {
  const UrlDefaultFilter({this.datas = const <UrlDefaultFilterEntry>[]});

  final List<UrlDefaultFilterEntry> datas;

  factory UrlDefaultFilter.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <UrlDefaultFilterEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            UrlDefaultFilterEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return UrlDefaultFilter(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  UrlDefaultFilter copyWith({List<UrlDefaultFilterEntry>? datas}) {
    return UrlDefaultFilter(datas: datas ?? this.datas);
  }
}
