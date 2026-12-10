class VoiceBasic {
  const VoiceBasic({
    this.voiceType,
    this.ims,
    this.pdpType,
    this.phoneName,
    this.regAccount,
    this.regPassword,
    this.regAddress,
    this.regDomain,
    this.regPort,
    this.authName,
    this.proxyAddress,
    this.proxyPort,
    this.domainPort,
    this.altRegAddress,
    this.altRegDomain,
    this.altRegPort,
    this.altProxyAddress,
    this.altProxyPort,
    this.altDomainPort,
    this.voipVersion,
    this.voipRegStatus,
    this.volteRegStatus,
    this.voipAuthStatus,
    this.volteSw,
    this.voipSw,
    this.proxySw,
    this.altServerSw,
    this.callWaitSw,
    this.voiceAutoSw,
  });

  final String? voiceType;
  final String? ims;
  final String? pdpType;
  final String? phoneName;
  final String? regAccount;
  final String? regPassword;
  final String? regAddress;
  final String? regDomain;
  final String? regPort;
  final String? authName;
  final String? proxyAddress;
  final String? proxyPort;
  final String? domainPort;
  final String? altRegAddress;
  final String? altRegDomain;
  final String? altRegPort;
  final String? altProxyAddress;
  final String? altProxyPort;
  final String? altDomainPort;
  final String? voipVersion;
  final String? voipRegStatus;
  final String? volteRegStatus;
  final String? voipAuthStatus;
  final bool? volteSw;
  final bool? voipSw;
  final bool? proxySw;
  final bool? altServerSw;
  final bool? callWaitSw;
  final bool? voiceAutoSw;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory VoiceBasic.fromJson(Map<String, dynamic> json) {
    return VoiceBasic(
      voiceType: json['voiceType']?.toString(),
      ims: json['ims']?.toString(),
      pdpType: json['pdpType']?.toString(),
      phoneName: json['phoneName']?.toString(),
      regAccount: json['regAccount']?.toString(),
      regPassword: json['regPassword']?.toString(),
      regAddress: json['regAddress']?.toString(),
      regDomain: json['regDomain']?.toString(),
      regPort: json['regPort']?.toString(),
      authName: json['authName']?.toString(),
      proxyAddress: json['proxyAddress']?.toString(),
      proxyPort: json['proxyPort']?.toString(),
      domainPort: json['domainPort']?.toString(),
      altRegAddress: json['altRegAddress']?.toString(),
      altRegDomain: json['altRegDomain']?.toString(),
      altRegPort: json['altRegPort']?.toString(),
      altProxyAddress: json['altProxyAddress']?.toString(),
      altProxyPort: json['altProxyPort']?.toString(),
      altDomainPort: json['altDomainPort']?.toString(),
      voipVersion: json['voipVersion']?.toString(),
      voipRegStatus: json['voipRegStatus']?.toString(),
      volteRegStatus: json['volteRegStatus']?.toString(),
      voipAuthStatus: json['voipAuthStatus']?.toString(),
      volteSw: json['volteSw'] == null ? null : _on(json['volteSw']),
      voipSw: json['voipSw'] == null ? null : _on(json['voipSw']),
      proxySw: json['proxySw'] == null ? null : _on(json['proxySw']),
      altServerSw: json['altServerSw'] == null
          ? null
          : _on(json['altServerSw']),
      callWaitSw: json['callWaitSw'] == null ? null : _on(json['callWaitSw']),
      voiceAutoSw: json['voiceAutoSw'] == null
          ? null
          : _on(json['voiceAutoSw']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (voiceType != null) {
      result['voiceType'] = voiceType;
    }
    if (ims != null) {
      result['ims'] = ims;
    }
    if (pdpType != null) {
      result['pdpType'] = pdpType;
    }
    if (phoneName != null) {
      result['phoneName'] = phoneName;
    }
    if (regAccount != null) {
      result['regAccount'] = regAccount;
    }
    if (regPassword != null) {
      result['regPassword'] = regPassword;
    }
    if (regAddress != null) {
      result['regAddress'] = regAddress;
    }
    if (regDomain != null) {
      result['regDomain'] = regDomain;
    }
    if (regPort != null) {
      result['regPort'] = regPort;
    }
    if (authName != null) {
      result['authName'] = authName;
    }
    if (proxyAddress != null) {
      result['proxyAddress'] = proxyAddress;
    }
    if (proxyPort != null) {
      result['proxyPort'] = proxyPort;
    }
    if (domainPort != null) {
      result['domainPort'] = domainPort;
    }
    if (altRegAddress != null) {
      result['altRegAddress'] = altRegAddress;
    }
    if (altRegDomain != null) {
      result['altRegDomain'] = altRegDomain;
    }
    if (altRegPort != null) {
      result['altRegPort'] = altRegPort;
    }
    if (altProxyAddress != null) {
      result['altProxyAddress'] = altProxyAddress;
    }
    if (altProxyPort != null) {
      result['altProxyPort'] = altProxyPort;
    }
    if (altDomainPort != null) {
      result['altDomainPort'] = altDomainPort;
    }
    if (voipVersion != null) {
      result['voipVersion'] = voipVersion;
    }
    if (voipRegStatus != null) {
      result['voipRegStatus'] = voipRegStatus;
    }
    if (volteRegStatus != null) {
      result['volteRegStatus'] = volteRegStatus;
    }
    if (voipAuthStatus != null) {
      result['voipAuthStatus'] = voipAuthStatus;
    }
    if (volteSw != null) {
      result['volteSw'] = volteSw == true ? '1' : '0';
    }
    if (voipSw != null) {
      result['voipSw'] = voipSw == true ? '1' : '0';
    }
    if (proxySw != null) {
      result['proxySw'] = proxySw == true ? '1' : '0';
    }
    if (altServerSw != null) {
      result['altServerSw'] = altServerSw == true ? '1' : '0';
    }
    if (callWaitSw != null) {
      result['callWaitSw'] = callWaitSw == true ? '1' : '0';
    }
    if (voiceAutoSw != null) {
      result['voiceAutoSw'] = voiceAutoSw == true ? '1' : '0';
    }
    return result;
  }

  VoiceBasic copyWith({
    String? voiceType,
    String? ims,
    String? pdpType,
    String? phoneName,
    String? regAccount,
    String? regPassword,
    String? regAddress,
    String? regDomain,
    String? regPort,
    String? authName,
    String? proxyAddress,
    String? proxyPort,
    String? domainPort,
    String? altRegAddress,
    String? altRegDomain,
    String? altRegPort,
    String? altProxyAddress,
    String? altProxyPort,
    String? altDomainPort,
    String? voipVersion,
    String? voipRegStatus,
    String? volteRegStatus,
    String? voipAuthStatus,
    bool? volteSw,
    bool? voipSw,
    bool? proxySw,
    bool? altServerSw,
    bool? callWaitSw,
    bool? voiceAutoSw,
  }) {
    return VoiceBasic(
      voiceType: voiceType ?? this.voiceType,
      ims: ims ?? this.ims,
      pdpType: pdpType ?? this.pdpType,
      phoneName: phoneName ?? this.phoneName,
      regAccount: regAccount ?? this.regAccount,
      regPassword: regPassword ?? this.regPassword,
      regAddress: regAddress ?? this.regAddress,
      regDomain: regDomain ?? this.regDomain,
      regPort: regPort ?? this.regPort,
      authName: authName ?? this.authName,
      proxyAddress: proxyAddress ?? this.proxyAddress,
      proxyPort: proxyPort ?? this.proxyPort,
      domainPort: domainPort ?? this.domainPort,
      altRegAddress: altRegAddress ?? this.altRegAddress,
      altRegDomain: altRegDomain ?? this.altRegDomain,
      altRegPort: altRegPort ?? this.altRegPort,
      altProxyAddress: altProxyAddress ?? this.altProxyAddress,
      altProxyPort: altProxyPort ?? this.altProxyPort,
      altDomainPort: altDomainPort ?? this.altDomainPort,
      voipVersion: voipVersion ?? this.voipVersion,
      voipRegStatus: voipRegStatus ?? this.voipRegStatus,
      volteRegStatus: volteRegStatus ?? this.volteRegStatus,
      voipAuthStatus: voipAuthStatus ?? this.voipAuthStatus,
      volteSw: volteSw ?? this.volteSw,
      voipSw: voipSw ?? this.voipSw,
      proxySw: proxySw ?? this.proxySw,
      altServerSw: altServerSw ?? this.altServerSw,
      callWaitSw: callWaitSw ?? this.callWaitSw,
      voiceAutoSw: voiceAutoSw ?? this.voiceAutoSw,
    );
  }
}
