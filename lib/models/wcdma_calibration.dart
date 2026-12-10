class WcdmaCalibration {
  const WcdmaCalibration({this.message});

  final String? message;

  factory WcdmaCalibration.fromJson(Map<String, dynamic> json) {
    return WcdmaCalibration(message: json['message']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (message != null) {
      result['message'] = message;
    }
    return result;
  }

  WcdmaCalibration copyWith({String? message}) {
    return WcdmaCalibration(message: message ?? this.message);
  }
}
