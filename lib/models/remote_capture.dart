class RemoteCapture {
  const RemoteCapture({this.rpcapdEnable, this.rpcapdPort});

  final String? rpcapdEnable;
  final String? rpcapdPort;

  factory RemoteCapture.fromJson(Map<String, dynamic> json) {
    return RemoteCapture(
      rpcapdEnable: json['rpcapd_enable']?.toString(),
      rpcapdPort: json['rpcapd_port']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (rpcapdEnable != null) {
      result['rpcapd_enable'] = rpcapdEnable;
    }
    if (rpcapdPort != null) {
      result['rpcapd_port'] = rpcapdPort;
    }
    return result;
  }

  RemoteCapture copyWith({String? rpcapdEnable, String? rpcapdPort}) {
    return RemoteCapture(
      rpcapdEnable: rpcapdEnable ?? this.rpcapdEnable,
      rpcapdPort: rpcapdPort ?? this.rpcapdPort,
    );
  }
}
