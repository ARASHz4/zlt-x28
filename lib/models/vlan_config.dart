class VlanEntry {
  const VlanEntry({
    this.vlanId,
    this.vlanIp,
    this.vlanNetMask,
    this.vlanDhcpServer,
    this.vlanMainDns,
    this.vlanViceDns,
    this.vlanIpBegin,
    this.vlanIpEnd,
    this.vlanExpireTime,
    this.ipv6Mode,
    this.ipv6StartIp,
    this.ipv6EndIp,
    this.ipv6MainDns,
    this.ipv6ViceDns,
    this.vlanbindPort,
  });

  final String? vlanId;
  final String? vlanIp;
  final String? vlanNetMask;
  final bool? vlanDhcpServer;
  final String? vlanMainDns;
  final String? vlanViceDns;
  final String? vlanIpBegin;
  final String? vlanIpEnd;
  final String? vlanExpireTime;
  final String? ipv6Mode;
  final String? ipv6StartIp;
  final String? ipv6EndIp;
  final String? ipv6MainDns;
  final String? ipv6ViceDns;
  final String? vlanbindPort;

  VlanEntry copyWith({
    String? vlanId,
    String? vlanIp,
    String? vlanNetMask,
    bool? vlanDhcpServer,
    String? vlanMainDns,
    String? vlanViceDns,
    String? vlanIpBegin,
    String? vlanIpEnd,
    String? vlanExpireTime,
    String? ipv6Mode,
    String? ipv6StartIp,
    String? ipv6EndIp,
    String? ipv6MainDns,
    String? ipv6ViceDns,
    String? vlanbindPort,
  }) {
    return VlanEntry(
      vlanId: vlanId ?? this.vlanId,
      vlanIp: vlanIp ?? this.vlanIp,
      vlanNetMask: vlanNetMask ?? this.vlanNetMask,
      vlanDhcpServer: vlanDhcpServer ?? this.vlanDhcpServer,
      vlanMainDns: vlanMainDns ?? this.vlanMainDns,
      vlanViceDns: vlanViceDns ?? this.vlanViceDns,
      vlanIpBegin: vlanIpBegin ?? this.vlanIpBegin,
      vlanIpEnd: vlanIpEnd ?? this.vlanIpEnd,
      vlanExpireTime: vlanExpireTime ?? this.vlanExpireTime,
      ipv6Mode: ipv6Mode ?? this.ipv6Mode,
      ipv6StartIp: ipv6StartIp ?? this.ipv6StartIp,
      ipv6EndIp: ipv6EndIp ?? this.ipv6EndIp,
      ipv6MainDns: ipv6MainDns ?? this.ipv6MainDns,
      ipv6ViceDns: ipv6ViceDns ?? this.ipv6ViceDns,
      vlanbindPort: vlanbindPort ?? this.vlanbindPort,
    );
  }
}

class VlanConfig {
  const VlanConfig({
    this.lanMark,
    this.supprtList,
    this.entries = const <VlanEntry>[],
  });

  final String? lanMark;
  final String? supprtList;
  final List<VlanEntry> entries;

  factory VlanConfig.fromJson(Map<String, dynamic> json) {
    String str(String key) {
      return json[key]?.toString() ?? '';
    }

    bool on(dynamic value) {
      if (value == true || value == 1) {
        return true;
      }
      final text = value?.toString().trim().toLowerCase() ?? '';
      return text == '1' || text == 'true' || text == 'on' || text == 'yes';
    }

    final entries = <VlanEntry>[];
    for (var i = 0; i < 16; i++) {
      final vlanId = str('vlanId$i');
      if (vlanId.isEmpty) {
        continue;
      }
      entries.add(
        VlanEntry(
          vlanId: vlanId,
          vlanIp: str('vlanIp$i'),
          vlanNetMask: str('vlanNetMask$i'),
          vlanDhcpServer: on(json['vlanDhcpServer$i']),
          vlanMainDns: str('vlanMainDns$i'),
          vlanViceDns: str('vlanViceDns$i'),
          vlanIpBegin: str('vlanIpBegin$i'),
          vlanIpEnd: str('vlanIpEnd$i'),
          vlanExpireTime: str('vlanExpireTime$i'),
          ipv6Mode: str('ipv6_mode$i'),
          ipv6StartIp: str('ipv6_startIp$i'),
          ipv6EndIp: str('ipv6_endIp$i'),
          ipv6MainDns: str('ipv6_main_dns$i'),
          ipv6ViceDns: str('ipv6_vice_dns$i'),
          vlanbindPort: str('vlanbindPort$i'),
        ),
      );
    }
    return VlanConfig(
      lanMark: json['lanMark']?.toString(),
      supprtList: json['supprtList']?.toString(),
      entries: entries,
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (lanMark != null) {
      result['lanMark'] = lanMark;
    }
    if (supprtList != null) {
      result['supprtList'] = supprtList;
    }
    for (var i = 0; i < entries.length; i++) {
      final entry = entries[i];
      void put(String key, String? value) {
        if (value != null) {
          result['$key$i'] = value;
        }
      }

      put('vlanId', entry.vlanId);
      put('vlanIp', entry.vlanIp);
      put('vlanNetMask', entry.vlanNetMask);
      if (entry.vlanDhcpServer != null) {
        result['vlanDhcpServer$i'] = entry.vlanDhcpServer == true ? '1' : '0';
      }
      put('vlanMainDns', entry.vlanMainDns);
      put('vlanViceDns', entry.vlanViceDns);
      put('vlanIpBegin', entry.vlanIpBegin);
      put('vlanIpEnd', entry.vlanIpEnd);
      put('vlanExpireTime', entry.vlanExpireTime);
      put('ipv6_mode', entry.ipv6Mode);
      put('ipv6_startIp', entry.ipv6StartIp);
      put('ipv6_endIp', entry.ipv6EndIp);
      put('ipv6_main_dns', entry.ipv6MainDns);
      put('ipv6_vice_dns', entry.ipv6ViceDns);
      put('vlanbindPort', entry.vlanbindPort);
    }
    return result;
  }

  VlanConfig copyWith({
    String? lanMark,
    String? supprtList,
    List<VlanEntry>? entries,
  }) {
    return VlanConfig(
      lanMark: lanMark ?? this.lanMark,
      supprtList: supprtList ?? this.supprtList,
      entries: entries ?? this.entries,
    );
  }
}
