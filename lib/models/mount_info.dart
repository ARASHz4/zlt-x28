class MountEntry {
  const MountEntry({this.source, this.target, this.fstype, this.options});

  final String? source;
  final String? target;
  final String? fstype;
  final String? options;

  static String? _clean(dynamic value) {
    final text = value?.toString().trim() ?? '';
    if (text.isEmpty || text == 'NULL') {
      return null;
    }
    return text;
  }

  static String? _pick(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = _clean(json[key]);
      if (value != null) {
        return value;
      }
    }
    return null;
  }

  factory MountEntry.fromJson(Map<String, dynamic> json) {
    return MountEntry(
      source: _pick(json, <String>['source', 'device', 'filesystem', 'fs']),
      target: _pick(json, <String>['target', 'mountpoint', 'mount_point']),
      fstype: _pick(json, <String>['fstype', 'type', 'fs_type']),
      options: _clean(json['options']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    void put(String key, String? value) {
      if (value != null) {
        result[key] = value;
      }
    }

    put('source', source);
    put('target', target);
    put('fstype', fstype);
    put('options', options);
    return result;
  }

  MountEntry copyWith({
    String? source,
    String? target,
    String? fstype,
    String? options,
  }) {
    return MountEntry(
      source: source ?? this.source,
      target: target ?? this.target,
      fstype: fstype ?? this.fstype,
      options: options ?? this.options,
    );
  }
}

class MountInfo {
  const MountInfo({this.entries = const <MountEntry>[]});

  final List<MountEntry> entries;

  static MountEntry _parseLine(String line) {
    final match = RegExp(r'^(\S+)\s+on\s+(\S+)\s+type\s+(\S+)(?:\s+\((.*)\))?')
        .firstMatch(line.trim());
    if (match == null) {
      return MountEntry(source: line.trim());
    }
    return MountEntry(
      source: match.group(1),
      target: match.group(2),
      fstype: match.group(3),
      options: match.group(4),
    );
  }

  factory MountInfo.fromJson(Map<String, dynamic> json) {
    final raw = json['mount_info'];
    final entries = <MountEntry>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          entries.add(MountEntry.fromJson(Map<String, dynamic>.from(item)));
        } else if (item != null) {
          entries.add(_parseLine(item.toString()));
        }
      }
    } else if (raw is String) {
      final text = raw.trim();
      if (text.isNotEmpty) {
        for (final line in text.split('\n')) {
          if (line.trim().isNotEmpty) {
            entries.add(_parseLine(line));
          }
        }
      }
    }
    return MountInfo(entries: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'mount_info': entries.map((entry) {
        return entry.toJson();
      }).toList(),
    };
  }

  MountInfo copyWith({List<MountEntry>? entries}) {
    return MountInfo(entries: entries ?? this.entries);
  }
}
