class MultiWanEntry {
  const MultiWanEntry({
    this.name,
    this.ip,
    this.gateway,
    this.dns,
    this.status,
    this.apn,
  });

  final String? name;
  final String? ip;
  final String? gateway;
  final String? dns;
  final String? status;
  final String? apn;

  static String? _clean(dynamic value) {
    final text = value?.toString().trim() ?? '';
    if (text.isEmpty || text == 'NULL') {
      return null;
    }
    return text;
  }

  static String? _pick(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = _clean(json[key]);
      if (value != null) {
        return value;
      }
    }
    return null;
  }

  factory MultiWanEntry.fromJson(Map<String, dynamic> json) {
    return MultiWanEntry(
      name: _pick(json, <String>['name', 'wan_name', 'apn_name']),
      ip: _pick(json, <String>['ip', 'wan_ip']),
      gateway: _pick(json, <String>['gateway', 'wan_gateway']),
      dns: _pick(json, <String>['dns', 'dns1', 'wan_dns', 'wan_dns1']),
      status: _pick(json, <String>['status', 'netstatus', 'wan_status']),
      apn: _pick(json, <String>['apn', 'apn_name']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (name != null) {
      result['name'] = name;
    }
    if (ip != null) {
      result['ip'] = ip;
    }
    if (gateway != null) {
      result['gateway'] = gateway;
    }
    if (dns != null) {
      result['dns'] = dns;
    }
    if (status != null) {
      result['status'] = status;
    }
    if (apn != null) {
      result['apn'] = apn;
    }
    return result;
  }

  MultiWanEntry copyWith({
    String? name,
    String? ip,
    String? gateway,
    String? dns,
    String? status,
    String? apn,
  }) {
    return MultiWanEntry(
      name: name ?? this.name,
      ip: ip ?? this.ip,
      gateway: gateway ?? this.gateway,
      dns: dns ?? this.dns,
      status: status ?? this.status,
      apn: apn ?? this.apn,
    );
  }
}

class MultiWiredEntry {
  const MultiWiredEntry({
    this.name,
    this.ip,
    this.netmask,
    this.gateway,
    this.mac,
    this.dns1,
    this.dns2,
    this.status,
  });

  final String? name;
  final String? ip;
  final String? netmask;
  final String? gateway;
  final String? mac;
  final String? dns1;
  final String? dns2;
  final String? status;

  static String? _clean(dynamic value) {
    final text = value?.toString().trim() ?? '';
    if (text.isEmpty || text == 'NULL') {
      return null;
    }
    return text;
  }

  static String? _pick(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = _clean(json[key]);
      if (value != null) {
        return value;
      }
    }
    return null;
  }

  factory MultiWiredEntry.fromJson(Map<String, dynamic> json) {
    return MultiWiredEntry(
      name: _pick(json, <String>['name', 'wan_name']),
      ip: _pick(json, <String>['ip', 'wan_ip', 'wired_wan_ip']),
      netmask: _pick(json, <String>[
        'netmask',
        'wan_netmask',
        'wired_wan_netmask',
      ]),
      gateway: _pick(json, <String>[
        'gateway',
        'wan_gateway',
        'wired_wan_gateway',
      ]),
      mac: _pick(json, <String>['mac', 'wan_mac', 'wired_wan_mac']),
      dns1: _pick(json, <String>['dns1', 'dns', 'wired_wan_dns']),
      dns2: _pick(json, <String>['dns2', 'wired_wan_dns2']),
      status: _pick(json, <String>['status', 'netstatus', 'wan_status']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (name != null) {
      result['name'] = name;
    }
    if (ip != null) {
      result['ip'] = ip;
    }
    if (netmask != null) {
      result['netmask'] = netmask;
    }
    if (gateway != null) {
      result['gateway'] = gateway;
    }
    if (mac != null) {
      result['mac'] = mac;
    }
    if (dns1 != null) {
      result['dns1'] = dns1;
    }
    if (dns2 != null) {
      result['dns2'] = dns2;
    }
    if (status != null) {
      result['status'] = status;
    }
    return result;
  }

  MultiWiredEntry copyWith({
    String? name,
    String? ip,
    String? netmask,
    String? gateway,
    String? mac,
    String? dns1,
    String? dns2,
    String? status,
  }) {
    return MultiWiredEntry(
      name: name ?? this.name,
      ip: ip ?? this.ip,
      netmask: netmask ?? this.netmask,
      gateway: gateway ?? this.gateway,
      mac: mac ?? this.mac,
      dns1: dns1 ?? this.dns1,
      dns2: dns2 ?? this.dns2,
      status: status ?? this.status,
    );
  }
}

class MultiWanInfo {
  const MultiWanInfo({this.entries = const <MultiWanEntry>[]});

  final List<MultiWanEntry> entries;

  static List<MultiWanEntry> _parseList(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    for (final key in keys) {
      final raw = json[key];
      if (raw is List) {
        final entries = <MultiWanEntry>[];
        for (final item in raw) {
          if (item is Map) {
            entries.add(
              MultiWanEntry.fromJson(Map<String, dynamic>.from(item)),
            );
          }
        }
        return entries;
      }
    }
    return <MultiWanEntry>[];
  }

  factory MultiWanInfo.fromJson(Map<String, dynamic> json) {
    return MultiWanInfo(
      entries: _parseList(json, <String>[
        'multi_wan_info',
        'wan_info_list',
        'list',
        'info',
      ]),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'entries': entries.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  MultiWanInfo copyWith({List<MultiWanEntry>? entries}) {
    return MultiWanInfo(entries: entries ?? this.entries);
  }
}

class MultiWiredWanInfo {
  const MultiWiredWanInfo({this.entries = const <MultiWiredEntry>[]});

  final List<MultiWiredEntry> entries;

  static List<MultiWiredEntry> _parseList(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    for (final key in keys) {
      final raw = json[key];
      if (raw is List) {
        final entries = <MultiWiredEntry>[];
        for (final item in raw) {
          if (item is Map) {
            entries.add(
              MultiWiredEntry.fromJson(Map<String, dynamic>.from(item)),
            );
          }
        }
        return entries;
      }
    }
    return <MultiWiredEntry>[];
  }

  factory MultiWiredWanInfo.fromJson(Map<String, dynamic> json) {
    return MultiWiredWanInfo(
      entries: _parseList(json, <String>[
        'multi_wired_wan_info',
        'wired_wan_info_list',
        'list',
        'info',
      ]),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'entries': entries.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  MultiWiredWanInfo copyWith({List<MultiWiredEntry>? entries}) {
    return MultiWiredWanInfo(entries: entries ?? this.entries);
  }
}
