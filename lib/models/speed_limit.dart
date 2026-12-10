class SpeedLimitEntry {
  const SpeedLimitEntry({
    this.ip,
    this.maxSpeed,
    this.ippro,
    this.remark,
    this.destIp,
    this.enableRule,
  });

  final String? ip;
  final String? maxSpeed;
  final String? ippro;
  final String? remark;
  final String? destIp;

  final bool? enableRule;
  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory SpeedLimitEntry.fromJson(Map<String, dynamic> json) {
    return SpeedLimitEntry(
      ip: json['ip']?.toString(),
      maxSpeed: json['maxSpeed']?.toString(),
      ippro: json['ippro']?.toString(),
      remark: json['remark']?.toString(),
      destIp: json['destIp']?.toString(),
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
    if (remark != null) {
      result['remark'] = remark;
    }
    if (destIp != null) {
      result['destIp'] = destIp;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    return result;
  }

  SpeedLimitEntry copyWith({
    String? ip,
    String? maxSpeed,
    String? ippro,
    String? remark,
    String? destIp,
    bool? enableRule,
  }) {
    return SpeedLimitEntry(
      ip: ip ?? this.ip,
      maxSpeed: maxSpeed ?? this.maxSpeed,
      ippro: ippro ?? this.ippro,
      remark: remark ?? this.remark,
      destIp: destIp ?? this.destIp,
      enableRule: enableRule ?? this.enableRule,
    );
  }
}

class SpeedLimit {
  const SpeedLimit({this.datas = const <SpeedLimitEntry>[]});

  final List<SpeedLimitEntry> datas;

  factory SpeedLimit.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <SpeedLimitEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            SpeedLimitEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return SpeedLimit(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  SpeedLimit copyWith({List<SpeedLimitEntry>? datas}) {
    return SpeedLimit(datas: datas ?? this.datas);
  }
}
