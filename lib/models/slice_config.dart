class SliceConfig {
  const SliceConfig({
    this.sliceSw,
    this.sliceDnn,
    this.sliceAppid,
    this.sliceFqdn,
    this.ip,
    this.port,
    this.proid,
  });

  final bool? sliceSw;
  final String? sliceDnn;
  final String? sliceAppid;
  final String? sliceFqdn;
  final String? ip;
  final String? port;
  final String? proid;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory SliceConfig.fromJson(Map<String, dynamic> json) {
    return SliceConfig(
      sliceSw: json['slice_sw'] == null ? null : _on(json['slice_sw']),
      sliceDnn: json['slice_dnn']?.toString(),
      sliceAppid: json['slice_appid']?.toString(),
      sliceFqdn: json['slice_fqdn']?.toString(),
      ip: json['ip']?.toString(),
      port: json['port']?.toString(),
      proid: json['proid']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (sliceSw != null) {
      result['slice_sw'] = sliceSw == true ? '1' : '0';
    }
    if (sliceDnn != null) {
      result['slice_dnn'] = sliceDnn;
    }
    if (sliceAppid != null) {
      result['slice_appid'] = sliceAppid;
    }
    if (sliceFqdn != null) {
      result['slice_fqdn'] = sliceFqdn;
    }
    if (ip != null) {
      result['ip'] = ip;
    }
    if (port != null) {
      result['port'] = port;
    }
    if (proid != null) {
      result['proid'] = proid;
    }
    return result;
  }

  SliceConfig copyWith({
    bool? sliceSw,
    String? sliceDnn,
    String? sliceAppid,
    String? sliceFqdn,
    String? ip,
    String? port,
    String? proid,
  }) {
    return SliceConfig(
      sliceSw: sliceSw ?? this.sliceSw,
      sliceDnn: sliceDnn ?? this.sliceDnn,
      sliceAppid: sliceAppid ?? this.sliceAppid,
      sliceFqdn: sliceFqdn ?? this.sliceFqdn,
      ip: ip ?? this.ip,
      port: port ?? this.port,
      proid: proid ?? this.proid,
    );
  }
}
