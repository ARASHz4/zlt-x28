class DhcpClientEntry {
  const DhcpClientEntry({this.hostname, this.mac, this.ip});

  final String? hostname;
  final String? mac;
  final String? ip;

  factory DhcpClientEntry.fromJson(Map<String, dynamic> json) {
    return DhcpClientEntry(
      hostname: json['hostname']?.toString(),
      mac: json['mac']?.toString(),
      ip: json['ip']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (hostname != null) {
      result['hostname'] = hostname;
    }
    if (mac != null) {
      result['mac'] = mac;
    }
    if (ip != null) {
      result['ip'] = ip;
    }
    return result;
  }

  DhcpClientEntry copyWith({String? hostname, String? mac, String? ip}) {
    return DhcpClientEntry(
      hostname: hostname ?? this.hostname,
      mac: mac ?? this.mac,
      ip: ip ?? this.ip,
    );
  }
}

class DhcpClientList {
  const DhcpClientList({this.entries = const <DhcpClientEntry>[]});

  final List<DhcpClientEntry> entries;

  factory DhcpClientList.fromJson(Map<String, dynamic> json) {
    final raw = json['dhcp_list_info'];
    final entries = <DhcpClientEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            DhcpClientEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return DhcpClientList(entries: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'dhcp_list_info': entries.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  DhcpClientList copyWith({List<DhcpClientEntry>? entries}) {
    return DhcpClientList(entries: entries ?? this.entries);
  }
}
