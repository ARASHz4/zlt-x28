class EndcInfo {
  const EndcInfo({this.message});

  final String? message;

  factory EndcInfo.fromJson(Map<String, dynamic> json) {
    return EndcInfo(message: json['message']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (message != null) {
      result['message'] = message;
    }
    return result;
  }

  EndcInfo copyWith({String? message}) {
    return EndcInfo(message: message ?? this.message);
  }
}
