class ParentTimeEntry {
  const ParentTimeEntry({
    this.mac,
    this.startTime,
    this.endTime,
    this.scheduleDays,
    this.enableRule,
  });

  final String? mac;
  final String? startTime;
  final String? endTime;
  final String? scheduleDays;
  final bool? enableRule;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory ParentTimeEntry.fromJson(Map<String, dynamic> json) {
    return ParentTimeEntry(
      mac: json['mac']?.toString(),
      startTime: json['startTime']?.toString(),
      endTime: json['endTime']?.toString(),
      scheduleDays: json['scheduleDays']?.toString(),
      enableRule: json['enableRule'] == null ? null : _on(json['enableRule']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (mac != null) {
      result['mac'] = mac;
    }
    if (startTime != null) {
      result['startTime'] = startTime;
    }
    if (endTime != null) {
      result['endTime'] = endTime;
    }
    if (scheduleDays != null) {
      result['scheduleDays'] = scheduleDays;
    }
    if (enableRule != null) {
      result['enableRule'] = enableRule;
    }
    return result;
  }

  ParentTimeEntry copyWith({
    String? mac,
    String? startTime,
    String? endTime,
    String? scheduleDays,
    bool? enableRule,
  }) {
    return ParentTimeEntry(
      mac: mac ?? this.mac,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      scheduleDays: scheduleDays ?? this.scheduleDays,
      enableRule: enableRule ?? this.enableRule,
    );
  }
}

class ParentalTime {
  const ParentalTime({this.datas = const <ParentTimeEntry>[]});

  final List<ParentTimeEntry> datas;

  factory ParentalTime.fromJson(Map<String, dynamic> json) {
    final raw = json['datas'];
    final entries = <ParentTimeEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(
            ParentTimeEntry.fromJson(Map<String, dynamic>.from(item)),
          );
        }
      }
    }
    return ParentalTime(datas: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'datas': datas.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  ParentalTime copyWith({List<ParentTimeEntry>? datas}) {
    return ParentalTime(datas: datas ?? this.datas);
  }
}
