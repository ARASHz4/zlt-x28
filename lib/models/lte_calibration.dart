class LteCalibration {
  const LteCalibration({this.message});

  final String? message;

  factory LteCalibration.fromJson(Map<String, dynamic> json) {
    return LteCalibration(message: json['message']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (message != null) {
      result['message'] = message;
    }
    return result;
  }

  LteCalibration copyWith({String? message}) {
    return LteCalibration(message: message ?? this.message);
  }
}
