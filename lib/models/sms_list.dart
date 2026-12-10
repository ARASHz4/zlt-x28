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

  SmsEntry copyWith({
    String? index,
    String? flag,
    String? phoneNumber,
    String? date,
    String? time,
    String? text,
  }) {
    return SmsEntry(
      index: index ?? this.index,
      flag: flag ?? this.flag,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      date: date ?? this.date,
      time: time ?? this.time,
      text: text ?? this.text,
    );
  }
}

class SmsList {
  const SmsList({
    required this.entries,
    this.smsTotal = 0,
    this.receiveFull,
    this.sendFull,
  });

  final List<SmsEntry> entries;
  final int smsTotal;
  final String? receiveFull;
  final String? sendFull;

  factory SmsList.fromJson(
    Map<String, dynamic> json, {
    List<SmsEntry> entries = const <SmsEntry>[],
  }) {
    return SmsList(
      entries: entries,
      smsTotal: int.tryParse(json['sms_total']?.toString() ?? '') ?? 0,
      receiveFull: json['receive_full']?.toString(),
      sendFull: json['send_full']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{
      'sms_total': smsTotal.toString(),
      'sms_list': entries.map((entry) {
        return entry.toJson();
      }).toList(),
    };
    if (receiveFull != null) {
      result['receive_full'] = receiveFull;
    }
    if (sendFull != null) {
      result['send_full'] = sendFull;
    }
    return result;
  }

  SmsList copyWith({
    List<SmsEntry>? entries,
    int? smsTotal,
    String? receiveFull,
    String? sendFull,
  }) {
    return SmsList(
      entries: entries ?? this.entries,
      smsTotal: smsTotal ?? this.smsTotal,
      receiveFull: receiveFull ?? this.receiveFull,
      sendFull: sendFull ?? this.sendFull,
    );
  }
}
