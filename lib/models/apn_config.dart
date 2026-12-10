class ApnConfig {
  const ApnConfig({
    this.apnProfileName,
    this.apnName,
    this.apnMTU,
    this.apnNatName,
    this.apnNat,
    this.selectType,
    this.authType,
    this.pppType,
    this.pppUsername,
    this.pppPasswd,
  });

  final String? apnProfileName;
  final String? apnName;
  final String? apnMTU;
  final String? apnNatName;
  final bool? apnNat;
  final String? selectType;
  final String? authType;
  final String? pppType;
  final String? pppUsername;
  final String? pppPasswd;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  static String? _pick(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key]?.toString().trim() ?? '';
      if (value.isNotEmpty && value != 'NULL') {
        return value;
      }
    }
    return null;
  }

  factory ApnConfig.fromJson(Map<String, dynamic> json) {
    return ApnConfig(
      apnProfileName: _pick(json, <String>[
        'apnProfileName',
        'profileName',
        'name',
      ]),
      apnName: _pick(json, <String>['apnName', 'apn']),
      apnMTU: _pick(json, <String>['apnMTU', 'mtu', 'MTU']),
      apnNatName: _pick(json, <String>['apnNatName', 'natName']),
      apnNat: json['apnNat'] == null && json['nat'] == null
          ? null
          : _on(json['apnNat'] ?? json['nat']),
      selectType: _pick(json, <String>['selectType']),
      authType: _pick(json, <String>['authType']),
      pppType: _pick(json, <String>['pppType']),
      pppUsername: _pick(json, <String>['pppUsername', 'userName', 'username']),
      pppPasswd: _pick(json, <String>['pppPasswd', 'password', 'passWd']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    void put(String key, String? value) {
      if (value != null) {
        result[key] = value;
      }
    }

    put('apnProfileName', apnProfileName);
    put('apnName', apnName);
    put('apnMTU', apnMTU);
    put('apnNatName', apnNatName);
    if (apnNat != null) {
      result['apnNat'] = apnNat == true ? '1' : '0';
    }
    put('selectType', selectType);
    put('authType', authType);
    put('pppType', pppType);
    put('pppUsername', pppUsername);
    put('pppPasswd', pppPasswd);
    return result;
  }

  ApnConfig copyWith({
    String? apnProfileName,
    String? apnName,
    String? apnMTU,
    String? apnNatName,
    bool? apnNat,
    String? selectType,
    String? authType,
    String? pppType,
    String? pppUsername,
    String? pppPasswd,
  }) {
    return ApnConfig(
      apnProfileName: apnProfileName ?? this.apnProfileName,
      apnName: apnName ?? this.apnName,
      apnMTU: apnMTU ?? this.apnMTU,
      apnNatName: apnNatName ?? this.apnNatName,
      apnNat: apnNat ?? this.apnNat,
      selectType: selectType ?? this.selectType,
      authType: authType ?? this.authType,
      pppType: pppType ?? this.pppType,
      pppUsername: pppUsername ?? this.pppUsername,
      pppPasswd: pppPasswd ?? this.pppPasswd,
    );
  }
}
