class SimpleAccess {
  const SimpleAccess({
    this.enableIcmpFromLanSw,
    this.enableIcmpFromWanSw,
    this.enableWebLoginFromLanSw,
    this.enableWebLoginFromWanSw,
    this.lanIpForIcmp = const <String>[],
    this.wanIpForIcmp = const <String>[],
    this.lanIpForWebLogin = const <String>[],
    this.wanIpForWebLogin = const <String>[],
  });

  final String? enableIcmpFromLanSw;
  final String? enableIcmpFromWanSw;
  final String? enableWebLoginFromLanSw;
  final String? enableWebLoginFromWanSw;
  final List<String> lanIpForIcmp;
  final List<String> wanIpForIcmp;
  final List<String> lanIpForWebLogin;
  final List<String> wanIpForWebLogin;

  factory SimpleAccess.fromJson(Map<String, dynamic> json) {
    List<String> ips(String prefix) {
      final result = <String>[];
      for (var i = 0; i < 5; i++) {
        result.add(json['${prefix}_$i']?.toString() ?? '');
      }
      return result;
    }

    return SimpleAccess(
      enableIcmpFromLanSw: json['enable_icmp_from_lan_sw']?.toString(),
      enableIcmpFromWanSw: json['enable_icmp_from_wan_sw']?.toString(),
      enableWebLoginFromLanSw: json['enable_web_login_from_lan_sw']?.toString(),
      enableWebLoginFromWanSw: json['enable_web_login_from_wan_sw']?.toString(),
      lanIpForIcmp: ips('lan_ip_for_icmp'),
      wanIpForIcmp: ips('wan_ip_for_icmp'),
      lanIpForWebLogin: ips('lan_ip_for_web_login'),
      wanIpForWebLogin: ips('wan_ip_for_web_login'),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{
      'enable_icmp_from_lan_sw': enableIcmpFromLanSw,
      'enable_icmp_from_wan_sw': enableIcmpFromWanSw,
      'enable_web_login_from_lan_sw': enableWebLoginFromLanSw,
      'enable_web_login_from_wan_sw': enableWebLoginFromWanSw,
    };
    void putAll(String prefix, List<String> values) {
      for (var i = 0; i < values.length; i++) {
        result['${prefix}_$i'] = values[i];
      }
    }

    putAll('lan_ip_for_icmp', lanIpForIcmp);
    putAll('wan_ip_for_icmp', wanIpForIcmp);
    putAll('lan_ip_for_web_login', lanIpForWebLogin);
    putAll('wan_ip_for_web_login', wanIpForWebLogin);
    return result;
  }

  SimpleAccess copyWith({
    String? enableIcmpFromLanSw,
    String? enableIcmpFromWanSw,
    String? enableWebLoginFromLanSw,
    String? enableWebLoginFromWanSw,
    List<String>? lanIpForIcmp,
    List<String>? wanIpForIcmp,
    List<String>? lanIpForWebLogin,
    List<String>? wanIpForWebLogin,
  }) {
    return SimpleAccess(
      enableIcmpFromLanSw: enableIcmpFromLanSw ?? this.enableIcmpFromLanSw,
      enableIcmpFromWanSw: enableIcmpFromWanSw ?? this.enableIcmpFromWanSw,
      enableWebLoginFromLanSw:
          enableWebLoginFromLanSw ?? this.enableWebLoginFromLanSw,
      enableWebLoginFromWanSw:
          enableWebLoginFromWanSw ?? this.enableWebLoginFromWanSw,
      lanIpForIcmp: lanIpForIcmp ?? this.lanIpForIcmp,
      wanIpForIcmp: wanIpForIcmp ?? this.wanIpForIcmp,
      lanIpForWebLogin: lanIpForWebLogin ?? this.lanIpForWebLogin,
      wanIpForWebLogin: wanIpForWebLogin ?? this.wanIpForWebLogin,
    );
  }
}
