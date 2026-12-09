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
}

class PlmnScanResponse {
  const PlmnScanResponse({
    required this.raw,
    required this.entries,
    this.success,
    this.cmd,
    this.message,
  });

  final Map<String, dynamic> raw;
  final List<PlmnEntry> entries;
  final bool? success;
  final int? cmd;
  final String? message;

  factory PlmnScanResponse.fromJson(
    Map<String, dynamic> json, {
    List<PlmnEntry> entries = const <PlmnEntry>[],
  }) {
    return PlmnScanResponse(
      raw: json,
      entries: entries,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      message: json['message']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
