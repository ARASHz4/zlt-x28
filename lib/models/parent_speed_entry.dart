class ParentSpeedEntry {
  const ParentSpeedEntry({this.ip, this.maxSpeed, this.ippro, this.enableRule});

  final String? ip;
  final String? maxSpeed;
  final String? ippro;
  final bool? enableRule;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory ParentSpeedEntry.fromJson(Map<String, dynamic> json) {
    return ParentSpeedEntry(
      ip: json['ip']?.toString(),
      maxSpeed: json['maxSpeed']?.toString(),
      ippro: json['ippro']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ip != null) {
      result['ip'] = ip;
    }
    if (maxSpeed != null) {
      result['maxSpeed'] = maxSpeed;
    }
    if (ippro != null) {
      result['ippro'] = ippro;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    return result;
  }

  ParentSpeedEntry copyWith({
    String? ip,
    String? maxSpeed,
    String? ippro,
    bool? enableRule,
  }) {
    return ParentSpeedEntry(
      ip: ip ?? this.ip,
      maxSpeed: maxSpeed ?? this.maxSpeed,
      ippro: ippro ?? this.ippro,
      enableRule: enableRule ?? this.enableRule,
    );
  }
}

class ParentalSpeed {
  const ParentalSpeed({this.datas = const <ParentSpeedEntry>[]});

  final List<ParentSpeedEntry> datas;

  factory ParentalSpeed.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <ParentSpeedEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            ParentSpeedEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return ParentalSpeed(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  ParentalSpeed copyWith({List<ParentSpeedEntry>? datas}) {
    return ParentalSpeed(datas: datas ?? this.datas);
  }
}
