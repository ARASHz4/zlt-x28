class MultiIpPassthroughEntry {
  const MultiIpPassthroughEntry({this.flag, this.mode, this.mac});

  final bool? flag;
  final String? mode;
  final String? mac;

  MultiIpPassthroughEntry copyWith({bool? flag, String? mode, String? mac}) {
    return MultiIpPassthroughEntry(
      flag: flag ?? this.flag,
      mode: mode ?? this.mode,
      mac: mac ?? this.mac,
    );
  }
}

class MultiIpPassthrough {
  const MultiIpPassthrough({
    this.multiPassNum,
    this.entries = const <MultiIpPassthroughEntry>[],
  });

  final String? multiPassNum;
  final List<MultiIpPassthroughEntry> entries;

  factory MultiIpPassthrough.fromJson(Map<String, dynamic> json) {
    bool on(dynamic value) {
      if (value == true || value == 1) {
        return true;
      }
      final text = value?.toString().trim().toLowerCase() ?? '';
      return text == '1' || text == 'true' || text == 'on' || text == 'yes';
    }

    final num = int.tryParse(json['multiPassNum']?.toString() ?? '') ?? 0;
    final entries = <MultiIpPassthroughEntry>[];
    for (var i = 1; i <= num; i++) {
      entries.add(
        MultiIpPassthroughEntry(
          flag: on(json['ipPassFlag$i']),
          mode: json['mode$i']?.toString() ?? '',
          mac: json['ipPassMac$i']?.toString() ?? '',
        ),
      );
    }
    return MultiIpPassthrough(
      multiPassNum: json['multiPassNum']?.toString(),
      entries: entries,
    );
  }
  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (multiPassNum != null) {
      result['multiPassNum'] = multiPassNum;
    }
    for (var i = 0; i < entries.length; i++) {
      final entry = entries[i];
      final t = i + 1;
      if (entry.flag != null) {
        result['ipPassFlag$t'] = entry.flag == true ? '1' : '0';
      }
      if (entry.mode != null) {
        result['mode$t'] = entry.mode;
      }
      if (entry.mac != null) {
        result['ipPassMac$t'] = entry.mac;
      }
    }
    return result;
  }

  MultiIpPassthrough copyWith({
    String? multiPassNum,
    List<MultiIpPassthroughEntry>? entries,
  }) {
    return MultiIpPassthrough(
      multiPassNum: multiPassNum ?? this.multiPassNum,
      entries: entries ?? this.entries,
    );
  }
}
