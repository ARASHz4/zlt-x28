class CommLogBackup {
  const CommLogBackup({this.backupTime, this.commLevel});

  final String? backupTime;
  final String? commLevel;

  factory CommLogBackup.fromJson(Map<String, dynamic> json) {
    return CommLogBackup(
      backupTime: json['backup_time']?.toString(),
      commLevel: json['comm_level']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (backupTime != null) {
      result['backup_time'] = backupTime;
    }
    if (commLevel != null) {
      result['comm_level'] = commLevel;
    }
    return result;
  }

  CommLogBackup copyWith({String? backupTime, String? commLevel}) {
    return CommLogBackup(
      backupTime: backupTime ?? this.backupTime,
      commLevel: commLevel ?? this.commLevel,
    );
  }
}
