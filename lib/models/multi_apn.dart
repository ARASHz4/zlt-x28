class MultiApnEntry {
  const MultiApnEntry({
    this.apnSwitch,
    this.apnProfileName,
    this.apnNat,
    this.apnName,
    this.apnMTU,
    this.pppType,
    this.authType,
    this.pppUsername,
    this.pppPasswd,
  });

  final bool? apnSwitch;
  final String? apnProfileName;
  final bool? apnNat;
  final String? apnName;
  final String? apnMTU;
  final String? pppType;
  final String? authType;
  final String? pppUsername;
  final String? pppPasswd;

  MultiApnEntry copyWith({
    bool? apnSwitch,
    String? apnProfileName,
    bool? apnNat,
    String? apnName,
    String? apnMTU,
    String? pppType,
    String? authType,
    String? pppUsername,
    String? pppPasswd,
  }) {
    return MultiApnEntry(
      apnSwitch: apnSwitch ?? this.apnSwitch,
      apnProfileName: apnProfileName ?? this.apnProfileName,
      apnNat: apnNat ?? this.apnNat,
      apnName: apnName ?? this.apnName,
      apnMTU: apnMTU ?? this.apnMTU,
      pppType: pppType ?? this.pppType,
      authType: authType ?? this.authType,
      pppUsername: pppUsername ?? this.pppUsername,
      pppPasswd: pppPasswd ?? this.pppPasswd,
    );
  }
}

class MultiApn {
  const MultiApn({this.multiApnNum, this.entries = const <MultiApnEntry>[]});

  final String? multiApnNum;
  final List<MultiApnEntry> entries;

  factory MultiApn.fromJson(Map<String, dynamic> json) {
    bool on(dynamic value) {
      if (value == true || value == 1) {
        return true;
      }
      final text = value?.toString().trim().toLowerCase() ?? '';
      return text == '1' || text == 'true' || text == 'on' || text == 'yes';
    }

    String str(String key) {
      return json[key]?.toString() ?? '';
    }

    final num = int.tryParse(json['multiApnNum']?.toString() ?? '') ?? 0;
    final entries = <MultiApnEntry>[];
    for (var i = 1; i <= num; i++) {
      entries.add(
        MultiApnEntry(
          apnSwitch: on(json['apnSwitch$i']),
          apnProfileName: str('apnProfileName$i'),
          apnNat: on(json['apnNat$i']),
          apnName: str('apnName$i'),
          apnMTU: str('apnMTU$i'),
          pppType: str('pppType$i'),
          authType: str('authType$i'),
          pppUsername: str('pppUsername$i'),
          pppPasswd: str('pppPasswd$i'),
        ),
      );
    }
    return MultiApn(
      multiApnNum: json['multiApnNum']?.toString(),
      entries: entries,
    );
  }
  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (multiApnNum != null) {
      result['multiApnNum'] = multiApnNum;
    }
    for (var i = 0; i < entries.length; i++) {
      final entry = entries[i];
      final t = i + 1;
      void put(String key, String? value) {
        if (value != null) {
          result['$key$t'] = value;
        }
      }

      if (entry.apnSwitch != null) {
        result['apnSwitch$t'] = entry.apnSwitch == true ? '1' : '0';
      }
      put('apnProfileName', entry.apnProfileName);
      if (entry.apnNat != null) {
        result['apnNat$t'] = entry.apnNat == true ? '1' : '0';
      }
      put('apnName', entry.apnName);
      put('apnMTU', entry.apnMTU);
      put('pppType', entry.pppType);
      put('authType', entry.authType);
      put('pppUsername', entry.pppUsername);
      put('pppPasswd', entry.pppPasswd);
    }
    return result;
  }

  MultiApn copyWith({String? multiApnNum, List<MultiApnEntry>? entries}) {
    return MultiApn(
      multiApnNum: multiApnNum ?? this.multiApnNum,
      entries: entries ?? this.entries,
    );
  }
}
