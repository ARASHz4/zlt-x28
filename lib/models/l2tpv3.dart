class L2tpEntry {
  const L2tpEntry({
    this.name,
    this.localIP,
    this.peerIP,
    this.number,
    this.tunnelID,
    this.peertunnelID,
    this.sessionID,
    this.peersessionID,
    this.state,
  });

  final String? name;
  final String? localIP;
  final String? peerIP;
  final String? number;
  final String? tunnelID;
  final String? peertunnelID;
  final String? sessionID;
  final String? peersessionID;
  final String? state;

  factory L2tpEntry.fromJson(Map<String, dynamic> json) {
    return L2tpEntry(
      name: json['name']?.toString(),
      localIP: json['localIP']?.toString(),
      peerIP: json['peerIP']?.toString(),
      number: json['number']?.toString(),
      tunnelID: json['tunnelID']?.toString(),
      peertunnelID: json['peertunnelID']?.toString(),
      sessionID: json['sessionID']?.toString(),
      peersessionID: json['peersessionID']?.toString(),
      state: json['state']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (name != null) {
      result['name'] = name;
    }
    if (localIP != null) {
      result['localIP'] = localIP;
    }
    if (peerIP != null) {
      result['peerIP'] = peerIP;
    }
    if (number != null) {
      result['number'] = number;
    }
    if (tunnelID != null) {
      result['tunnelID'] = tunnelID;
    }
    if (peertunnelID != null) {
      result['peertunnelID'] = peertunnelID;
    }
    if (sessionID != null) {
      result['sessionID'] = sessionID;
    }
    if (peersessionID != null) {
      result['peersessionID'] = peersessionID;
    }
    if (state != null) {
      result['state'] = state;
    }
    return result;
  }

  L2tpEntry copyWith({
    String? name,
    String? localIP,
    String? peerIP,
    String? number,
    String? tunnelID,
    String? peertunnelID,
    String? sessionID,
    String? peersessionID,
    String? state,
  }) {
    return L2tpEntry(
      name: name ?? this.name,
      localIP: localIP ?? this.localIP,
      peerIP: peerIP ?? this.peerIP,
      number: number ?? this.number,
      tunnelID: tunnelID ?? this.tunnelID,
      peertunnelID: peertunnelID ?? this.peertunnelID,
      sessionID: sessionID ?? this.sessionID,
      peersessionID: peersessionID ?? this.peersessionID,
      state: state ?? this.state,
    );
  }
}

class L2tpv3 {
  const L2tpv3({this.l2tpv3Switch, this.datas = const <L2tpEntry>[]});

  final String? l2tpv3Switch;
  final List<L2tpEntry> datas;

  factory L2tpv3.fromJson(Map<String, dynamic> json) {
    final entries = <L2tpEntry>[];
    final raw = json['datas'];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(L2tpEntry.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return L2tpv3(
      l2tpv3Switch: json['l2tpv3Switch']?.toString(),
      datas: entries,
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (l2tpv3Switch != null) {
      result['l2tpv3Switch'] = l2tpv3Switch;
    }
    result['datas'] = datas.map((entry) {
      return entry.toJson();
    }).toList();
    return result;
  }

  L2tpv3 copyWith({String? l2tpv3Switch, List<L2tpEntry>? datas}) {
    return L2tpv3(
      l2tpv3Switch: l2tpv3Switch ?? this.l2tpv3Switch,
      datas: datas ?? this.datas,
    );
  }
}
