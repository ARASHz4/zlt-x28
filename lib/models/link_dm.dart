class LinkDm {
  const LinkDm({this.interval, this.dmp});

  final String? interval;
  final bool? dmp;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory LinkDm.fromJson(Map<String, dynamic> json) {
    return LinkDm(
      interval: json['interval']?.toString(),
      dmp: json['dmp'] == null ? null : _on(json['dmp']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (interval != null) {
      result['interval'] = interval;
    }
    if (dmp != null) {
      result['dmp'] = dmp == true ? '1' : '0';
    }
    return result;
  }

  LinkDm copyWith({String? interval, bool? dmp}) {
    return LinkDm(interval: interval ?? this.interval, dmp: dmp ?? this.dmp);
  }
}
