class SmsSetting {
  const SmsSetting({
    this.smsSw,
    this.smscSw,
    this.redirectSw,
    this.dmCsca,
    this.maxSize,
    this.maxLen,
    this.redirectPhone,
  });

  final String? smsSw;
  final String? smscSw;
  final String? redirectSw;
  final String? dmCsca;
  final String? maxSize;
  final String? maxLen;
  final String? redirectPhone;

  factory SmsSetting.fromJson(Map<String, dynamic> json) {
    return SmsSetting(
      smsSw: json['smsSw']?.toString(),
      smscSw: json['smscSw']?.toString(),
      redirectSw: json['redirect_sw']?.toString(),
      dmCsca: json['dmCsca']?.toString(),
      maxSize: json['maxSize']?.toString(),
      maxLen: json['maxLen']?.toString(),
      redirectPhone: json['redirect_phone']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (smsSw != null) {
      result['smsSw'] = smsSw;
    }
    if (smscSw != null) {
      result['smscSw'] = smscSw;
    }
    if (redirectSw != null) {
      result['redirect_sw'] = redirectSw;
    }
    if (dmCsca != null) {
      result['dmCsca'] = dmCsca;
    }
    if (maxSize != null) {
      result['maxSize'] = maxSize;
    }
    if (maxLen != null) {
      result['maxLen'] = maxLen;
    }
    if (redirectPhone != null) {
      result['redirect_phone'] = redirectPhone;
    }
    return result;
  }

  SmsSetting copyWith({
    String? smsSw,
    String? smscSw,
    String? redirectSw,
    String? dmCsca,
    String? maxSize,
    String? maxLen,
    String? redirectPhone,
  }) {
    return SmsSetting(
      smsSw: smsSw ?? this.smsSw,
      smscSw: smscSw ?? this.smscSw,
      redirectSw: redirectSw ?? this.redirectSw,
      dmCsca: dmCsca ?? this.dmCsca,
      maxSize: maxSize ?? this.maxSize,
      maxLen: maxLen ?? this.maxLen,
      redirectPhone: redirectPhone ?? this.redirectPhone,
    );
  }
}
