class SmsInfo {
  const SmsInfo({
    this.localUnread,
    this.smsUnreadNums,
    this.smsDevUnreadNum,
    this.smsDevOutboxNum,
    this.smsDevDraftsNum,
  });

  final String? localUnread;
  final String? smsUnreadNums;
  final String? smsDevUnreadNum;
  final String? smsDevOutboxNum;
  final String? smsDevDraftsNum;

  factory SmsInfo.fromJson(Map<String, dynamic> json) {
    return SmsInfo(
      localUnread: json['local_unread']?.toString(),
      smsUnreadNums: json['sms_unread_nums']?.toString(),
      smsDevUnreadNum: json['sms_dev_unread_num']?.toString(),
      smsDevOutboxNum: json['sms_dev_outbox_num']?.toString(),
      smsDevDraftsNum: json['sms_dev_drafts_num']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (localUnread != null) {
      result['local_unread'] = localUnread;
    }
    if (smsUnreadNums != null) {
      result['sms_unread_nums'] = smsUnreadNums;
    }
    if (smsDevUnreadNum != null) {
      result['sms_dev_unread_num'] = smsDevUnreadNum;
    }
    if (smsDevOutboxNum != null) {
      result['sms_dev_outbox_num'] = smsDevOutboxNum;
    }
    if (smsDevDraftsNum != null) {
      result['sms_dev_drafts_num'] = smsDevDraftsNum;
    }
    return result;
  }

  SmsInfo copyWith({
    String? localUnread,
    String? smsUnreadNums,
    String? smsDevUnreadNum,
    String? smsDevOutboxNum,
    String? smsDevDraftsNum,
  }) {
    return SmsInfo(
      localUnread: localUnread ?? this.localUnread,
      smsUnreadNums: smsUnreadNums ?? this.smsUnreadNums,
      smsDevUnreadNum: smsDevUnreadNum ?? this.smsDevUnreadNum,
      smsDevOutboxNum: smsDevOutboxNum ?? this.smsDevOutboxNum,
      smsDevDraftsNum: smsDevDraftsNum ?? this.smsDevDraftsNum,
    );
  }
}
