class DmPlatform {
  const DmPlatform({this.dm});

  final String? dm;

  factory DmPlatform.fromJson(Map<String, dynamic> json) {
    return DmPlatform(dm: json['dm']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (dm != null) {
      result['dm'] = dm;
    }
    return result;
  }

  DmPlatform copyWith({String? dm}) {
    return DmPlatform(dm: dm ?? this.dm);
  }
}
