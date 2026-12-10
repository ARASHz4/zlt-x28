class ApnInfoProcessEntry {
  const ApnInfoProcessEntry({this.apnProfileName, this.apnName, this.apnNo});

  final String? apnProfileName;
  final String? apnName;
  final String? apnNo;

  factory ApnInfoProcessEntry.fromJson(Map<String, dynamic> json) {
    return ApnInfoProcessEntry(
      apnProfileName: json['apnProfileName']?.toString(),
      apnName: json['apnName']?.toString(),
      apnNo: json['apnNo']?.toString(),
    );
  }

  ApnInfoProcessEntry copyWith({
    String? apnProfileName,
    String? apnName,
    String? apnNo,
  }) {
    return ApnInfoProcessEntry(
      apnProfileName: apnProfileName ?? this.apnProfileName,
      apnName: apnName ?? this.apnName,
      apnNo: apnNo ?? this.apnNo,
    );
  }
}

class ApnInfoProcess {
  const ApnInfoProcess({this.apnList = const <ApnInfoProcessEntry>[]});

  final List<ApnInfoProcessEntry> apnList;

  factory ApnInfoProcess.fromJson(Map<String, dynamic> json) {
    final entries = <ApnInfoProcessEntry>[];
    final raw = json['apn_list'];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            ApnInfoProcessEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return ApnInfoProcess(apnList: entries);
  }

  ApnInfoProcess copyWith({List<ApnInfoProcessEntry>? apnList}) {
    return ApnInfoProcess(apnList: apnList ?? this.apnList);
  }
}
