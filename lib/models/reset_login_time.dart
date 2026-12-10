class ResetLoginTime {
  const ResetLoginTime({this.token});

  final String? token;

  factory ResetLoginTime.fromJson(Map<String, dynamic> json) {
    return ResetLoginTime(token: json['token']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (token != null) {
      result['token'] = token;
    }
    return result;
  }

  ResetLoginTime copyWith({String? token}) {
    return ResetLoginTime(token: token ?? this.token);
  }
}
