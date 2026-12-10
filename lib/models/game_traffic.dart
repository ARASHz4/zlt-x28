class GameTrafficEntry {
  const GameTrafficEntry({
    this.destIp,
    this.ippro,
    this.remark,
    this.enableRule,
  });

  final String? destIp;
  final String? ippro;
  final String? remark;

  final bool? enableRule;
  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory GameTrafficEntry.fromJson(Map<String, dynamic> json) {
    return GameTrafficEntry(
      destIp: json['destIp']?.toString(),
      ippro: json['ippro']?.toString(),
      remark: json['remark']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (destIp != null) {
      result['destIp'] = destIp;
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
    return result;
  }

  GameTrafficEntry copyWith({
    String? destIp,
    String? ippro,
    String? remark,
    bool? enableRule,
  }) {
    return GameTrafficEntry(
      destIp: destIp ?? this.destIp,
      ippro: ippro ?? this.ippro,
      remark: remark ?? this.remark,
      enableRule: enableRule ?? this.enableRule,
    );
  }
}

class GameTraffic {
  const GameTraffic({this.datas = const <GameTrafficEntry>[]});

  final List<GameTrafficEntry> datas;

  factory GameTraffic.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <GameTrafficEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            GameTrafficEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return GameTraffic(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  GameTraffic copyWith({List<GameTrafficEntry>? datas}) {
    return GameTraffic(datas: datas ?? this.datas);
  }
}
