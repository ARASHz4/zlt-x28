class SelfCheckItem {
  const SelfCheckItem({required this.key, required this.value, this.abnormal});

  final String key;
  final String value;
  final bool? abnormal;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{key: value};
  }

  SelfCheckItem copyWith({String? key, String? value, bool? abnormal}) {
    return SelfCheckItem(
      key: key ?? this.key,
      value: value ?? this.value,
      abnormal: abnormal ?? this.abnormal,
    );
  }
}

class SelfCheck {
  const SelfCheck({this.items = const <SelfCheckItem>[]});

  final List<SelfCheckItem> items;

  bool get isEmpty {
    return items.isEmpty;
  }

  static bool? _abnormalFor(String key, String value) {
    final lower = key.toLowerCase();
    // Panel formatAtAssert: assert/AT flag '1' means abnormal.
    if (lower.contains('assert') || lower == 'modem_at') {
      return value.trim() == '1';
    }
    return null;
  }

  factory SelfCheck.fromJson(Map<String, dynamic> json) {
    final items = <SelfCheckItem>[];
    for (final entry in json.entries) {
      if (entry.key == 'success' ||
          entry.key == 'cmd' ||
          entry.key == 'message') {
        continue;
      }
      final value = entry.value?.toString().trim() ?? '';
      if (value.isEmpty || value == 'NULL') {
        continue;
      }
      items.add(
        SelfCheckItem(
          key: entry.key,
          value: value,
          abnormal: _abnormalFor(entry.key, value),
        ),
      );
    }
    return SelfCheck(items: items);
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    for (final item in items) {
      result[item.key] = item.value;
    }
    return result;
  }

  SelfCheck copyWith({List<SelfCheckItem>? items}) {
    return SelfCheck(items: items ?? this.items);
  }
}
