class MacFilterEntry {
  const MacFilterEntry({this.mac, this.remarks});

  final String? mac;
  final String? remarks;

  factory MacFilterEntry.fromJson(Map<String, dynamic> json) {
    return MacFilterEntry(
      mac: json['mac']?.toString(),
      remarks: json['remarks']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (mac != null) {
      result['mac'] = mac;
    }
    if (remarks != null) {
      result['remarks'] = remarks;
    }
    return result;
  }

  MacFilterEntry copyWith({String? mac, String? remarks}) {
    return MacFilterEntry(
      mac: mac ?? this.mac,
      remarks: remarks ?? this.remarks,
    );
  }
}

class MacFilterConfig {
  const MacFilterConfig({
    this.macfilter,
    this.maclist = const <MacFilterEntry>[],
  });

  final String? macfilter;
  final List<MacFilterEntry> maclist;

  factory MacFilterConfig.fromJson(Map<String, dynamic> json) {
    final datas = json['datas'];
    final source = datas is Map ? Map<String, dynamic>.from(datas) : json;
    final entries = <MacFilterEntry>[];
    final raw = source['maclist'];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(MacFilterEntry.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return MacFilterConfig(
      macfilter: source['macfilter']?.toString(),
      maclist: entries,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'macfilter': macfilter,
      'maclist': maclist.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  MacFilterConfig copyWith({String? macfilter, List<MacFilterEntry>? maclist}) {
    return MacFilterConfig(
      macfilter: macfilter ?? this.macfilter,
      maclist: maclist ?? this.maclist,
    );
  }
}
