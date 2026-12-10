class NrCalibration {
  const NrCalibration({this.message});

  final String? message;

  factory NrCalibration.fromJson(Map<String, dynamic> json) {
    return NrCalibration(message: json['message']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (message != null) {
      result['message'] = message;
    }
    return result;
  }

  NrCalibration copyWith({String? message}) {
    return NrCalibration(message: message ?? this.message);
  }
}
