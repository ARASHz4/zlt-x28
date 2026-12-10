class SysService {
  const SysService({this.telnetOrca});

  final String? telnetOrca;

  factory SysService.fromJson(Map<String, dynamic> json) {
    return SysService(telnetOrca: json['telnet_orca']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (telnetOrca != null) {
      result['telnet_orca'] = telnetOrca;
    }
    return result;
  }

  SysService copyWith({String? telnetOrca}) {
    return SysService(telnetOrca: telnetOrca ?? this.telnetOrca);
  }
}
