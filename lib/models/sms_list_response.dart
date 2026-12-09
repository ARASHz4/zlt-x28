class SmsEntry {
  const SmsEntry({
    required this.index,
    required this.flag,
    required this.phoneNumber,
    required this.date,
    required this.time,
    required this.text,
  });

  final String index;
  final String flag;
  final String phoneNumber;
  final String date;
  final String time;
  final String text;

  bool get isUnread {
    return flag == '0';
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'index': index,
      'flag': flag,
      'phone_number': phoneNumber,
      'date': date,
      'time': time,
      'text': text,
    };
  }
}

class SmsListResponse {
  const SmsListResponse({
    required this.raw,
    required this.entries,
    this.success,
    this.cmd,
    this.message,
    this.smsTotal = 0,
    this.receiveFull,
    this.sendFull,
  });

  final Map<String, dynamic> raw;
  final List<SmsEntry> entries;
  final bool? success;
  final int? cmd;
  final String? message;
  final int smsTotal;
  final String? receiveFull;
  final String? sendFull;

  factory SmsListResponse.fromJson(
    Map<String, dynamic> json, {
    List<SmsEntry> entries = const <SmsEntry>[],
  }) {
    return SmsListResponse(
      raw: json,
      entries: entries,
      success: json['success'] is bool ? json['success'] as bool : null,
      cmd: json['cmd'] is int
          ? json['cmd'] as int
          : int.tryParse(json['cmd']?.toString() ?? ''),
      message: json['message']?.toString(),
      smsTotal: int.tryParse(json['sms_total']?.toString() ?? '') ?? 0,
      receiveFull: json['receive_full']?.toString(),
      sendFull: json['send_full']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return raw;
  }
}
