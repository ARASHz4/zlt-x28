class PlmnEntry {
  const PlmnEntry({
    required this.status,
    required this.name,
    required this.field2,
    required this.plmn,
    required this.act,
  });

  final String status;
  final String name;
  final String field2;
  final String plmn;
  final String act;

  String get ratLabel {
    final value = int.tryParse(act) ?? 0;
    if (value < 4) {
      return '3G';
    }
    if (value < 10) {
      return '4G';
    }
    return '5G';
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      'name': name,
      'field2': field2,
      'plmn': plmn,
      'act': act,
    };
  }

  PlmnEntry copyWith({
    String? status,
    String? name,
    String? field2,
    String? plmn,
    String? act,
  }) {
    return PlmnEntry(
      status: status ?? this.status,
      name: name ?? this.name,
      field2: field2 ?? this.field2,
      plmn: plmn ?? this.plmn,
      act: act ?? this.act,
    );
  }
}

class PlmnScan {
  const PlmnScan({required this.entries});

  final List<PlmnEntry> entries;

  factory PlmnScan.fromJson(
    Map<String, dynamic> json, {
    List<PlmnEntry> entries = const <PlmnEntry>[],
  }) {
    return PlmnScan(entries: entries);
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'sccan_plmn_list': entries
          .map((entry) {
            return [
              entry.status,
              entry.name,
              entry.field2,
              entry.plmn,
              entry.act,
            ].join(',');
          })
          .join('|'),
    };
  }

  PlmnScan copyWith({List<PlmnEntry>? entries}) {
    return PlmnScan(entries: entries ?? this.entries);
  }
}
