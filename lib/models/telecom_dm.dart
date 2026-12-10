class TelecomDm {
  const TelecomDm({this.receiveAdd, this.simCenterAdd});

  final String? receiveAdd;
  final String? simCenterAdd;

  factory TelecomDm.fromJson(Map<String, dynamic> json) {
    return TelecomDm(
      receiveAdd: json['receiveAdd']?.toString(),
      simCenterAdd: json['simCenterAdd']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (receiveAdd != null) {
      result['receiveAdd'] = receiveAdd;
    }
    if (simCenterAdd != null) {
      result['simCenterAdd'] = simCenterAdd;
    }
    return result;
  }

  TelecomDm copyWith({String? receiveAdd, String? simCenterAdd}) {
    return TelecomDm(
      receiveAdd: receiveAdd ?? this.receiveAdd,
      simCenterAdd: simCenterAdd ?? this.simCenterAdd,
    );
  }
}
