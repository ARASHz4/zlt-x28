class DetectionVersion {
  const DetectionVersion({this.getVersion});

  final String? getVersion;

  factory DetectionVersion.fromJson(Map<String, dynamic> json) {
    return DetectionVersion(getVersion: json['get_version']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (getVersion != null) {
      result['get_version'] = getVersion;
    }
    return result;
  }

  DetectionVersion copyWith({String? getVersion}) {
    return DetectionVersion(getVersion: getVersion ?? this.getVersion);
  }
}
