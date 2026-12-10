class EsimInfo {
  const EsimInfo({
    this.vendor,
    this.esimSdkVersion,
    this.e,
    this.ioti,
    this.iccid,
    this.imei,
    this.m,
    this.d,
    this.esimStatus,
  });

  final String? vendor;
  final String? esimSdkVersion;
  final String? e;
  final String? ioti;
  final String? iccid;
  final String? imei;
  final String? m;
  final String? d;
  final String? esimStatus;

  factory EsimInfo.fromJson(Map<String, dynamic> json) {
    return EsimInfo(
      vendor: json['vendor']?.toString(),
      esimSdkVersion: json['esim_sdk_version']?.toString(),
      e: json['e']?.toString(),
      ioti: json['ioti']?.toString(),
      iccid: json['iccid']?.toString(),
      imei: json['imei']?.toString(),
      m: json['m']?.toString(),
      d: json['d']?.toString(),
      esimStatus: json['esim_status']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (vendor != null) {
      result['vendor'] = vendor;
    }
    if (esimSdkVersion != null) {
      result['esim_sdk_version'] = esimSdkVersion;
    }
    if (e != null) {
      result['e'] = e;
    }
    if (ioti != null) {
      result['ioti'] = ioti;
    }
    if (iccid != null) {
      result['iccid'] = iccid;
    }
    if (imei != null) {
      result['imei'] = imei;
    }
    if (m != null) {
      result['m'] = m;
    }
    if (d != null) {
      result['d'] = d;
    }
    if (esimStatus != null) {
      result['esim_status'] = esimStatus;
    }
    return result;
  }

  EsimInfo copyWith({
    String? vendor,
    String? esimSdkVersion,
    String? e,
    String? ioti,
    String? iccid,
    String? imei,
    String? m,
    String? d,
    String? esimStatus,
  }) {
    return EsimInfo(
      vendor: vendor ?? this.vendor,
      esimSdkVersion: esimSdkVersion ?? this.esimSdkVersion,
      e: e ?? this.e,
      ioti: ioti ?? this.ioti,
      iccid: iccid ?? this.iccid,
      imei: imei ?? this.imei,
      m: m ?? this.m,
      d: d ?? this.d,
      esimStatus: esimStatus ?? this.esimStatus,
    );
  }
}

class EsimUrlSetting {
  const EsimUrlSetting({this.esimUrl});

  final String? esimUrl;

  factory EsimUrlSetting.fromJson(Map<String, dynamic> json) {
    return EsimUrlSetting(esimUrl: json['esimUrl']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (esimUrl != null) {
      result['esimUrl'] = esimUrl;
    }
    return result;
  }

  EsimUrlSetting copyWith({String? esimUrl}) {
    return EsimUrlSetting(esimUrl: esimUrl ?? this.esimUrl);
  }
}
