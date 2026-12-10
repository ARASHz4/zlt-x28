class DetectionVersion {
  const DetectionVersion({
    this.getVersion,
    this.ver,
    this.realver,
    this.url,
    this.autoGrade,
  });

  final String? getVersion;
  final String? ver;
  final String? realver;
  final String? url;
  final String? autoGrade;

  factory DetectionVersion.fromJson(Map<String, dynamic> json) {
    return DetectionVersion(
      getVersion: json['get_version']?.toString(),
      ver: json['ver']?.toString(),
      realver: json['realver']?.toString(),
      url: json['url']?.toString(),
      autoGrade: json['auto_grade']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (getVersion != null) {
      result['get_version'] = getVersion;
    }
    if (ver != null) {
      result['ver'] = ver;
    }
    if (realver != null) {
      result['realver'] = realver;
    }
    if (url != null) {
      result['url'] = url;
    }
    if (autoGrade != null) {
      result['auto_grade'] = autoGrade;
    }
    return result;
  }

  DetectionVersion copyWith({
    String? getVersion,
    String? ver,
    String? realver,
    String? url,
    String? autoGrade,
  }) {
    return DetectionVersion(
      getVersion: getVersion ?? this.getVersion,
      ver: ver ?? this.ver,
      realver: realver ?? this.realver,
      url: url ?? this.url,
      autoGrade: autoGrade ?? this.autoGrade,
    );
  }
}
