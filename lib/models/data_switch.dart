class DataSwitch {
  const DataSwitch({this.dataSwitch});

  final String? dataSwitch;

  factory DataSwitch.fromJson(Map<String, dynamic> json) {
    return DataSwitch(dataSwitch: json['data_switch']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (dataSwitch != null) {
      result['data_switch'] = dataSwitch;
    }
    return result;
  }

  DataSwitch copyWith({String? dataSwitch}) {
    return DataSwitch(dataSwitch: dataSwitch ?? this.dataSwitch);
  }
}
