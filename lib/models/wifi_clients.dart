class ConnectedClient {
  const ConnectedClient({
    this.user,
    this.mac,
    this.ip,
    this.ssid,
    this.rssi,
    this.txrate,
    this.rxrate,
  });

  final String? user;
  final String? mac;
  final String? ip;
  final String? ssid;
  final String? rssi;
  final String? txrate;
  final String? rxrate;

  factory ConnectedClient.fromJson(Map<String, dynamic> json) {
    return ConnectedClient(
      user: json['user']?.toString(),
      mac: json['mac']?.toString(),
      ip: json['ip']?.toString(),
      ssid: json['ssid']?.toString(),
      rssi: json['rssi']?.toString(),
      txrate: json['txrate']?.toString(),
      rxrate: json['rxrate']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (user != null) {
      result['user'] = user;
    }
    if (mac != null) {
      result['mac'] = mac;
    }
    if (ip != null) {
      result['ip'] = ip;
    }
    if (ssid != null) {
      result['ssid'] = ssid;
    }
    if (rssi != null) {
      result['rssi'] = rssi;
    }
    if (txrate != null) {
      result['txrate'] = txrate;
    }
    if (rxrate != null) {
      result['rxrate'] = rxrate;
    }
    return result;
  }

  ConnectedClient copyWith({
    String? user,
    String? mac,
    String? ip,
    String? ssid,
    String? rssi,
    String? txrate,
    String? rxrate,
  }) {
    return ConnectedClient(
      user: user ?? this.user,
      mac: mac ?? this.mac,
      ip: ip ?? this.ip,
      ssid: ssid ?? this.ssid,
      rssi: rssi ?? this.rssi,
      txrate: txrate ?? this.txrate,
      rxrate: rxrate ?? this.rxrate,
    );
  }
}

class WifiClientList {
  const WifiClientList({this.entries = const <ConnectedClient>[]});

  final List<ConnectedClient> entries;

  factory WifiClientList.fromJson(Map<String, dynamic> json, String key) {
    final raw = json[key];
    final entries = <ConnectedClient>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            ConnectedClient.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return WifiClientList(entries: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'entries': entries.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  WifiClientList copyWith({List<ConnectedClient>? entries}) {
    return WifiClientList(entries: entries ?? this.entries);
  }
}
