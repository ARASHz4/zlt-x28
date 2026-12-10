class ParentUrlEntry {
  const ParentUrlEntry({
    this.mac,
    this.url,
    this.enableRule,
    this.enableLink,
    this.ippro,
  });

  final String? mac;
  final String? url;
  final bool? enableRule;
  final bool? enableLink;
  final String? ippro;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory ParentUrlEntry.fromJson(Map<String, dynamic> json) {
    return ParentUrlEntry(
      mac: json['mac']?.toString(),
      url: json['url']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
      enableLink: json['enableLink'] == null ? null : _on(json['enableLink']),
      ippro: json['ippro']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (mac != null) {
      result['mac'] = mac;
    }
    if (url != null) {
      result['url'] = url;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    if (enableLink != null) {
      result['enableLink'] = enableLink;
    }
    if (ippro != null) {
      result['ippro'] = ippro;
    }
    return result;
  }

  ParentUrlEntry copyWith({
    String? mac,
    String? url,
    bool? enableRule,
    bool? enableLink,
    String? ippro,
  }) {
    return ParentUrlEntry(
      mac: mac ?? this.mac,
      url: url ?? this.url,
      enableRule: enableRule ?? this.enableRule,
      enableLink: enableLink ?? this.enableLink,
      ippro: ippro ?? this.ippro,
    );
  }
}

class ParentalUrl {
  const ParentalUrl({this.datas = const <ParentUrlEntry>[]});

  final List<ParentUrlEntry> datas;

  factory ParentalUrl.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <ParentUrlEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(ParentUrlEntry.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return ParentalUrl(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  ParentalUrl copyWith({List<ParentUrlEntry>? datas}) {
    return ParentalUrl(datas: datas ?? this.datas);
  }
}
