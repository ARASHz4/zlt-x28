class MultiDhcpEntry {
  const MultiDhcpEntry({
    this.lanIp,
    this.netMask,
    this.dhcpServer,
    this.mainDns,
    this.viceDns,
    this.ipBegin,
    this.ipEnd,
    this.expireTime,
    this.ipv6Mode,
    this.ipv6StartIp,
    this.ipv6EndIp,
    this.ipv6MainDns,
    this.ipv6ViceDns,
    this.bindPort,
  });

  final String? lanIp;
  final String? netMask;
  final bool? dhcpServer;
  final String? mainDns;
  final String? viceDns;
  final String? ipBegin;
  final String? ipEnd;
  final String? expireTime;
  final String? ipv6Mode;
  final String? ipv6StartIp;
  final String? ipv6EndIp;
  final String? ipv6MainDns;
  final String? ipv6ViceDns;
  final String? bindPort;

  MultiDhcpEntry copyWith({
    String? lanIp,
    String? netMask,
    bool? dhcpServer,
    String? mainDns,
    String? viceDns,
    String? ipBegin,
    String? ipEnd,
    String? expireTime,
    String? ipv6Mode,
    String? ipv6StartIp,
    String? ipv6EndIp,
    String? ipv6MainDns,
    String? ipv6ViceDns,
    String? bindPort,
  }) {
    return MultiDhcpEntry(
      lanIp: lanIp ?? this.lanIp,
      netMask: netMask ?? this.netMask,
      dhcpServer: dhcpServer ?? this.dhcpServer,
      mainDns: mainDns ?? this.mainDns,
      viceDns: viceDns ?? this.viceDns,
      ipBegin: ipBegin ?? this.ipBegin,
      ipEnd: ipEnd ?? this.ipEnd,
      expireTime: expireTime ?? this.expireTime,
      ipv6Mode: ipv6Mode ?? this.ipv6Mode,
      ipv6StartIp: ipv6StartIp ?? this.ipv6StartIp,
      ipv6EndIp: ipv6EndIp ?? this.ipv6EndIp,
      ipv6MainDns: ipv6MainDns ?? this.ipv6MainDns,
      ipv6ViceDns: ipv6ViceDns ?? this.ipv6ViceDns,
      bindPort: bindPort ?? this.bindPort,
    );
  }
}

class MultiDhcpConfig {
  const MultiDhcpConfig({
    this.lanMark,
    this.supprtList,
    this.entries = const <MultiDhcpEntry>[],
  });

  final String? lanMark;
  final String? supprtList;
  final List<MultiDhcpEntry> entries;

  factory MultiDhcpConfig.fromJson(Map<String, dynamic> json) {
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

    final entries = <MultiDhcpEntry>[];
    for (var t = 1; t <= 16; t++) {
      final lanIp = str('lanIp$t');
      if (lanIp.isEmpty) {
        continue;
      }
      entries.add(
        MultiDhcpEntry(
          lanIp: lanIp,
          netMask: str('netMask$t'),
          dhcpServer: on(json['dhcpServer$t']),
          mainDns: str('mainDns$t'),
          viceDns: str('viceDns$t'),
          ipBegin: str('ipBegin$t'),
          ipEnd: str('ipEnd$t'),
          expireTime: str('expireTime$t'),
          ipv6Mode: str('ipv6_mode$t'),
          ipv6StartIp: str('ipv6_startIp$t'),
          ipv6EndIp: str('ipv6_endIp$t'),
          ipv6MainDns: str('ipv6_main_dns$t'),
          ipv6ViceDns: str('ipv6_vice_dns$t'),
          bindPort: str('bindPort$t'),
        ),
      );
    }
    return MultiDhcpConfig(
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
      final t = i + 1;
      void put(String key, String? value) {
        if (value != null) {
          result['$key$t'] = value;
        }
      }

      put('lanIp', entry.lanIp);
      put('netMask', entry.netMask);
      if (entry.dhcpServer != null) {
        result['dhcpServer$t'] = entry.dhcpServer == true ? '1' : '0';
      }
      put('mainDns', entry.mainDns);
      put('viceDns', entry.viceDns);
      put('ipBegin', entry.ipBegin);
      put('ipEnd', entry.ipEnd);
      put('expireTime', entry.expireTime);
      put('ipv6_mode', entry.ipv6Mode);
      put('ipv6_startIp', entry.ipv6StartIp);
      put('ipv6_endIp', entry.ipv6EndIp);
      put('ipv6_main_dns', entry.ipv6MainDns);
      put('ipv6_vice_dns', entry.ipv6ViceDns);
      put('bindPort', entry.bindPort);
    }
    return result;
  }

  MultiDhcpConfig copyWith({
    String? lanMark,
    String? supprtList,
    List<MultiDhcpEntry>? entries,
  }) {
    return MultiDhcpConfig(
      lanMark: lanMark ?? this.lanMark,
      supprtList: supprtList ?? this.supprtList,
      entries: entries ?? this.entries,
    );
  }
}
