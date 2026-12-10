class PortForwardEntry {
  const PortForwardEntry({
    this.port,
    this.protocol,
    this.mappingIp,
    this.mappingPort,
    this.mappingIpPort,
    this.ifName,
    this.remark,
    this.enableRule,
  });

  final String? port;
  final String? protocol;
  final String? mappingIp;
  final String? mappingPort;
  final String? mappingIpPort;
  final String? ifName;
  final String? remark;

  final bool? enableRule;
  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory PortForwardEntry.fromJson(Map<String, dynamic> json) {
    return PortForwardEntry(
      port: json['port']?.toString(),
      protocol: json['protocol']?.toString(),
      mappingIp: json['mappingIp']?.toString(),
      mappingPort: json['mappingPort']?.toString(),
      mappingIpPort: json['mappingIpPort']?.toString(),
      ifName: json['ifName']?.toString(),
      remark: json['remark']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (port != null) {
      result['port'] = port;
    }
    if (protocol != null) {
      result['protocol'] = protocol;
    }
    if (mappingIp != null) {
      result['mappingIp'] = mappingIp;
    }
    if (mappingPort != null) {
      result['mappingPort'] = mappingPort;
    }
    if (mappingIpPort != null) {
      result['mappingIpPort'] = mappingIpPort;
    }
    if (ifName != null) {
      result['ifName'] = ifName;
    }
    if (remark != null) {
      result['remark'] = remark;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    return result;
  }
}

class PortForward {
  const PortForward({this.datas = const <PortForwardEntry>[]});

  final List<PortForwardEntry> datas;

  factory PortForward.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <PortForwardEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            PortForwardEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return PortForward(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }
}
