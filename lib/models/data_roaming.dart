class DataRoaming {
  const DataRoaming({this.roamingEnable});

  final String? roamingEnable;

  factory DataRoaming.fromJson(Map<String, dynamic> json) {
    return DataRoaming(roamingEnable: json['roamingEnable']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (roamingEnable != null) {
      result['roamingEnable'] = roamingEnable;
    }
    return result;
  }

  DataRoaming copyWith({String? roamingEnable}) {
    return DataRoaming(roamingEnable: roamingEnable ?? this.roamingEnable);
  }
}
