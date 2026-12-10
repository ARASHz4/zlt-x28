class RouteEntry {
  const RouteEntry({
    this.ip,
    this.netmask,
    this.gateway,
    this.ifName,
    this.valid,
    this.netmaskBits,
  });

  final String? ip;
  final String? netmask;
  final String? gateway;
  final String? ifName;
  final bool? valid;
  final String? netmaskBits;

  static String? computeNetmaskBits(String? mask) {
    final text = (mask ?? '').trim();
    if (text.isEmpty) {
      return null;
    }
    final parts = text.split('.');
    if (parts.length != 4) {
      return null;
    }
    var bits = 0;
    var seenZero = false;
    for (final part in parts) {
      final octet = int.tryParse(part.trim());
      if (octet == null || octet < 0 || octet > 255) {
        return null;
      }
      for (var bit = 7; bit >= 0; bit--) {
        final on = ((octet >> bit) & 1) == 1;
        if (on) {
          if (seenZero) {
            return null;
          }
          bits++;
        } else {
          seenZero = true;
        }
      }
    }
    return bits.toString();
  }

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
      netmaskBits: json['netmaskBits']?.toString(),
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
      result['valid'] = valid;
    }
    final bits = netmaskBits ?? computeNetmaskBits(netmask);
    if (bits != null) {
      result['netmaskBits'] = bits;
    }
    return result;
  }

  RouteEntry copyWith({
    String? ip,
    String? netmask,
    String? gateway,
    String? ifName,
    bool? valid,
    String? netmaskBits,
  }) {
    return RouteEntry(
      ip: ip ?? this.ip,
      netmask: netmask ?? this.netmask,
      gateway: gateway ?? this.gateway,
      ifName: ifName ?? this.ifName,
      valid: valid ?? this.valid,
      netmaskBits: netmaskBits ?? this.netmaskBits,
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
