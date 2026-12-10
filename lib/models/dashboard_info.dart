class DashboardInfo {
  const DashboardInfo({
    this.sentData,
    this.receiveData,
    this.sentSpeed,
    this.receiveSpeed,
    this.connections,
    this.rsrp,
  });

  final String? sentData;
  final String? receiveData;
  final String? sentSpeed;
  final String? receiveSpeed;
  final String? connections;
  final String? rsrp;

  static String? _pick(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key]?.toString().trim();
      if (value != null && value.isNotEmpty && value != 'NULL') {
        return value;
      }
    }
    return null;
  }

  factory DashboardInfo.fromJson(Map<String, dynamic> json) {
    return DashboardInfo(
      sentData: _pick(json, <String>[
        'sent_data',
        'send_data',
        'sent_traffic',
        'send_traffic',
        'total_sent',
        'total_send',
        'tx_bytes',
        'send_bytes',
        'upload_total',
      ]),
      receiveData: _pick(json, <String>[
        'receive_data',
        'received_data',
        'receive_traffic',
        'received_traffic',
        'total_received',
        'total_receive',
        'rx_bytes',
        'receive_bytes',
        'download_total',
      ]),
      sentSpeed: _pick(json, <String>[
        'sent_speed',
        'send_speed',
        'upload_speed',
        'up_speed',
        'tx_speed',
      ]),
      receiveSpeed: _pick(json, <String>[
        'receive_speed',
        'download_speed',
        'down_speed',
        'rx_speed',
      ]),
      connections: _pick(json, <String>[
        'connections',
        'connection_count',
        'connect_num',
        'connected_users',
        'online_users',
        'user_count',
      ]),
      rsrp: _pick(json, <String>['rsrp', 'RSRP']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (sentData != null) {
      result['sent_data'] = sentData;
    }
    if (receiveData != null) {
      result['receive_data'] = receiveData;
    }
    if (sentSpeed != null) {
      result['sent_speed'] = sentSpeed;
    }
    if (receiveSpeed != null) {
      result['receive_speed'] = receiveSpeed;
    }
    if (connections != null) {
      result['connections'] = connections;
    }
    if (rsrp != null) {
      result['rsrp'] = rsrp;
    }
    return result;
  }

  DashboardInfo copyWith({
    String? sentData,
    String? receiveData,
    String? sentSpeed,
    String? receiveSpeed,
    String? connections,
    String? rsrp,
  }) {
    return DashboardInfo(
      sentData: sentData ?? this.sentData,
      receiveData: receiveData ?? this.receiveData,
      sentSpeed: sentSpeed ?? this.sentSpeed,
      receiveSpeed: receiveSpeed ?? this.receiveSpeed,
      connections: connections ?? this.connections,
      rsrp: rsrp ?? this.rsrp,
    );
  }
}
