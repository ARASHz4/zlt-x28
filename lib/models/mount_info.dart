class MountInfo {
  const MountInfo({this.mountInfo});

  final String? mountInfo;

  factory MountInfo.fromJson(Map<String, dynamic> json) {
    return MountInfo(mountInfo: json['mount_info']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (mountInfo != null) {
      result['mount_info'] = mountInfo;
    }
    return result;
  }

  MountInfo copyWith({String? mountInfo}) {
    return MountInfo(mountInfo: mountInfo ?? this.mountInfo);
  }
}
