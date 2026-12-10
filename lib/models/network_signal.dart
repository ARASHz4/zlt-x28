class NetworkSignal {
  const NetworkSignal({
    this.cqi,
    this.freq,
    this.pci,
    this.plmn,
    this.rsrp,
    this.rsrq,
    this.sinr,
    this.currentband,
    this.currentband5g,
    this.networkTypeStr,
  });

  final String? cqi;
  final String? freq;
  final String? pci;
  final String? plmn;
  final String? rsrp;
  final String? rsrq;
  final String? sinr;
  final String? currentband;
  final String? currentband5g;
  final String? networkTypeStr;

  factory NetworkSignal.fromJson(Map<String, dynamic> json) {
    return NetworkSignal(
      cqi: json['CQI']?.toString(),
      freq: json['FREQ']?.toString(),
      pci: json['PCI']?.toString(),
      plmn: json['PLMN']?.toString(),
      rsrp: json['RSRP']?.toString(),
      rsrq: json['RSRQ']?.toString(),
      sinr: json['SINR']?.toString(),
      currentband: json['currentband']?.toString(),
      currentband5g: json['currentband_5g']?.toString(),
      networkTypeStr: json['network_type_str']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (cqi != null) {
      result['CQI'] = cqi;
    }
    if (freq != null) {
      result['FREQ'] = freq;
    }
    if (pci != null) {
      result['PCI'] = pci;
    }
    if (plmn != null) {
      result['PLMN'] = plmn;
    }
    if (rsrp != null) {
      result['RSRP'] = rsrp;
    }
    if (rsrq != null) {
      result['RSRQ'] = rsrq;
    }
    if (sinr != null) {
      result['SINR'] = sinr;
    }
    if (currentband != null) {
      result['currentband'] = currentband;
    }
    if (currentband5g != null) {
      result['currentband_5g'] = currentband5g;
    }
    if (networkTypeStr != null) {
      result['network_type_str'] = networkTypeStr;
    }
    return result;
  }

  NetworkSignal copyWith({
    String? cqi,
    String? freq,
    String? pci,
    String? plmn,
    String? rsrp,
    String? rsrq,
    String? sinr,
    String? currentband,
    String? currentband5g,
    String? networkTypeStr,
  }) {
    return NetworkSignal(
      cqi: cqi ?? this.cqi,
      freq: freq ?? this.freq,
      pci: pci ?? this.pci,
      plmn: plmn ?? this.plmn,
      rsrp: rsrp ?? this.rsrp,
      rsrq: rsrq ?? this.rsrq,
      sinr: sinr ?? this.sinr,
      currentband: currentband ?? this.currentband,
      currentband5g: currentband5g ?? this.currentband5g,
      networkTypeStr: networkTypeStr ?? this.networkTypeStr,
    );
  }
}
