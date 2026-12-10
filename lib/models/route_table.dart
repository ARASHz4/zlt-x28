class RouteEntry {
  const RouteEntry({
    this.ip,
    this.netmask,
    this.gateway,
    this.ifName,
    this.valid,
  });

  final String? ip;
  final String? netmask;
  final String? gateway;
  final String? ifName;
  final bool? valid;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  static String _str(dynamic value) {
    return value?.toString() ?? '';
  }

  factory RouteEntry.fromJson(Map<String, dynamic> json) {
    return RouteEntry(
      ip: _str(json['ip']),
      netmask: _str(json['netmask']),
      gateway: _str(json['gateway']),
      ifName: _str(json['ifName']),
      valid: json['valid'] == null ? null : _on(json['valid']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ip != null) {
      result['ip'] = ip;
    }
    if (netmask != null) {
      result['netmask'] = netmask;
    }
    if (gateway != null) {
      result['gateway'] = gateway;
    }
    if (ifName != null) {
      result['ifName'] = ifName;
    }
    if (valid != null) {
      result['valid'] = valid == true ? '1' : '0';
    }
    return result;
  }

  RouteEntry copyWith({
    String? ip,
    String? netmask,
    String? gateway,
    String? ifName,
    bool? valid,
  }) {
    return RouteEntry(
      ip: ip ?? this.ip,
      netmask: netmask ?? this.netmask,
      gateway: gateway ?? this.gateway,
      ifName: ifName ?? this.ifName,
      valid: valid ?? this.valid,
    );
  }
}

class RouteTable {
  const RouteTable({this.datas = const <RouteEntry>[]});

  final List<RouteEntry> datas;

  factory RouteTable.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <RouteEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(RouteEntry.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return RouteTable(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  RouteTable copyWith({List<RouteEntry>? datas}) {
    return RouteTable(datas: datas ?? this.datas);
  }
}
