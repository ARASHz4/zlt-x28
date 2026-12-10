class LogInfo {
  const LogInfo({this.logGrade, this.logSize});

  final String? logGrade;
  final String? logSize;

  factory LogInfo.fromJson(Map<String, dynamic> json) {
    return LogInfo(
      logGrade: json['logGrade']?.toString(),
      logSize: json['logSize']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (logGrade != null) {
      result['logGrade'] = logGrade;
    }
    if (logSize != null) {
      result['logSize'] = logSize;
    }
    return result;
  }

  LogInfo copyWith({String? logGrade, String? logSize}) {
    return LogInfo(
      logGrade: logGrade ?? this.logGrade,
      logSize: logSize ?? this.logSize,
    );
  }
}
