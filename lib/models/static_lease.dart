class StaticLeaseEntry {
  const StaticLeaseEntry({this.ip, this.mac});

  final String? ip;
  final String? mac;

  static String _str(dynamic value) {
    return value?.toString() ?? '';
  }

  factory StaticLeaseEntry.fromJson(Map<String, dynamic> json) {
    return StaticLeaseEntry(ip: _str(json['ip']), mac: _str(json['mac']));
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ip != null) {
      result['ip'] = ip;
    }
    if (mac != null) {
      result['mac'] = mac;
    }
    return result;
  }

  StaticLeaseEntry copyWith({String? ip, String? mac}) {
    return StaticLeaseEntry(ip: ip ?? this.ip, mac: mac ?? this.mac);
  }
}

class StaticLease {
  const StaticLease({this.datas = const <StaticLeaseEntry>[]});

  final List<StaticLeaseEntry> datas;

  factory StaticLease.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <StaticLeaseEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            StaticLeaseEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return StaticLease(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  StaticLease copyWith({List<StaticLeaseEntry>? datas}) {
    return StaticLease(datas: datas ?? this.datas);
  }
}
