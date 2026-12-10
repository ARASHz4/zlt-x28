class TrafficLimit {
  const TrafficLimit({
    this.dlMonFlow,
    this.flowLimitUnit,
    this.flowNoticeNumber,
    this.flowNoticeText,
    this.flowSmsNoticeSw,
    this.internationFlowNoticeNumber,
    this.internationFlowNoticeText,
    this.internationLimitSize,
    this.internationWarnPercentage,
    this.internationalFlowSmsNoticeSw,
    this.limitSize,
    this.limitSwitch,
    this.monDownloadFlow,
    this.nationFlowNoticeNumber,
    this.nationFlowNoticeText,
    this.nationLimitSize,
    this.nationWarnPercentage,
    this.nationalFlowSmsNoticeSw,
    this.startDate,
    this.ulMonFlow,
    this.warnPercentage,
    this.usedFlow,
    this.statisticsReset,
  });

  final String? dlMonFlow;
  final String? flowLimitUnit;
  final String? flowNoticeNumber;
  final String? flowNoticeText;
  final String? flowSmsNoticeSw;
  final String? internationFlowNoticeNumber;
  final String? internationFlowNoticeText;
  final String? internationLimitSize;
  final String? internationWarnPercentage;
  final String? internationalFlowSmsNoticeSw;
  final String? limitSize;
  final String? limitSwitch;
  final String? monDownloadFlow;
  final String? nationFlowNoticeNumber;
  final String? nationFlowNoticeText;
  final String? nationLimitSize;
  final String? nationWarnPercentage;
  final String? nationalFlowSmsNoticeSw;
  final String? startDate;
  final String? ulMonFlow;
  final String? warnPercentage;
  final String? usedFlow;
  final String? statisticsReset;

  factory TrafficLimit.fromJson(Map<String, dynamic> json) {
    return TrafficLimit(
      dlMonFlow: json['dl_mon_flow']?.toString(),
      flowLimitUnit: json['flow_limit_unit']?.toString(),
      flowNoticeNumber: json['flow_notice_number']?.toString(),
      flowNoticeText: json['flow_notice_text']?.toString(),
      flowSmsNoticeSw: json['flow_sms_notice_sw']?.toString(),
      internationFlowNoticeNumber: json['internation_flow_notice_number']
          ?.toString(),
      internationFlowNoticeText: json['internation_flow_notice_text']
          ?.toString(),
      internationLimitSize: json['internation_limit_size']?.toString(),
      internationWarnPercentage: json['internation_warn_percentage']
          ?.toString(),
      internationalFlowSmsNoticeSw: json['international_flow_sms_notice_sw']
          ?.toString(),
      limitSize: json['limitSize']?.toString(),
      limitSwitch: json['limitSwitch']?.toString(),
      monDownloadFlow: json['mon_download_flow']?.toString(),
      nationFlowNoticeNumber: json['nation_flow_notice_number']?.toString(),
      nationFlowNoticeText: json['nation_flow_notice_text']?.toString(),
      nationLimitSize: json['nation_limit_size']?.toString(),
      nationWarnPercentage: json['nation_warn_percentage']?.toString(),
      nationalFlowSmsNoticeSw: json['national_flow_sms_notice_sw']?.toString(),
      startDate: json['startDate']?.toString(),
      ulMonFlow: json['ul_mon_flow']?.toString(),
      warnPercentage: json['warn_percentage']?.toString(),
      usedFlow: json['usedFlow']?.toString(),
      statisticsReset: json['statisticsReset']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (dlMonFlow != null) {
      result['dl_mon_flow'] = dlMonFlow;
    }
    if (flowLimitUnit != null) {
      result['flow_limit_unit'] = flowLimitUnit;
    }
    if (flowNoticeNumber != null) {
      result['flow_notice_number'] = flowNoticeNumber;
    }
    if (flowNoticeText != null) {
      result['flow_notice_text'] = flowNoticeText;
    }
    if (flowSmsNoticeSw != null) {
      result['flow_sms_notice_sw'] = flowSmsNoticeSw;
    }
    if (internationFlowNoticeNumber != null) {
      result['internation_flow_notice_number'] = internationFlowNoticeNumber;
    }
    if (internationFlowNoticeText != null) {
      result['internation_flow_notice_text'] = internationFlowNoticeText;
    }
    if (internationLimitSize != null) {
      result['internation_limit_size'] = internationLimitSize;
    }
    if (internationWarnPercentage != null) {
      result['internation_warn_percentage'] = internationWarnPercentage;
    }
    if (internationalFlowSmsNoticeSw != null) {
      result['international_flow_sms_notice_sw'] = internationalFlowSmsNoticeSw;
    }
    if (limitSize != null) {
      result['limitSize'] = limitSize;
    }
    if (limitSwitch != null) {
      result['limitSwitch'] = limitSwitch;
    }
    if (monDownloadFlow != null) {
      result['mon_download_flow'] = monDownloadFlow;
    }
    if (nationFlowNoticeNumber != null) {
      result['nation_flow_notice_number'] = nationFlowNoticeNumber;
    }
    if (nationFlowNoticeText != null) {
      result['nation_flow_notice_text'] = nationFlowNoticeText;
    }
    if (nationLimitSize != null) {
      result['nation_limit_size'] = nationLimitSize;
    }
    if (nationWarnPercentage != null) {
      result['nation_warn_percentage'] = nationWarnPercentage;
    }
    if (nationalFlowSmsNoticeSw != null) {
      result['national_flow_sms_notice_sw'] = nationalFlowSmsNoticeSw;
    }
    if (startDate != null) {
      result['startDate'] = startDate;
    }
    if (ulMonFlow != null) {
      result['ul_mon_flow'] = ulMonFlow;
    }
    if (warnPercentage != null) {
      result['warn_percentage'] = warnPercentage;
    }
    if (usedFlow != null) {
      result['usedFlow'] = usedFlow;
    }
    if (statisticsReset != null) {
      result['statisticsReset'] = statisticsReset;
    }
    return result;
  }

  TrafficLimit copyWith({
    String? dlMonFlow,
    String? flowLimitUnit,
    String? flowNoticeNumber,
    String? flowNoticeText,
    String? flowSmsNoticeSw,
    String? internationFlowNoticeNumber,
    String? internationFlowNoticeText,
    String? internationLimitSize,
    String? internationWarnPercentage,
    String? internationalFlowSmsNoticeSw,
    String? limitSize,
    String? limitSwitch,
    String? monDownloadFlow,
    String? nationFlowNoticeNumber,
    String? nationFlowNoticeText,
    String? nationLimitSize,
    String? nationWarnPercentage,
    String? nationalFlowSmsNoticeSw,
    String? startDate,
    String? ulMonFlow,
    String? warnPercentage,
    String? usedFlow,
    String? statisticsReset,
  }) {
    return TrafficLimit(
      dlMonFlow: dlMonFlow ?? this.dlMonFlow,
      flowLimitUnit: flowLimitUnit ?? this.flowLimitUnit,
      flowNoticeNumber: flowNoticeNumber ?? this.flowNoticeNumber,
      flowNoticeText: flowNoticeText ?? this.flowNoticeText,
      flowSmsNoticeSw: flowSmsNoticeSw ?? this.flowSmsNoticeSw,
      internationFlowNoticeNumber:
          internationFlowNoticeNumber ?? this.internationFlowNoticeNumber,
      internationFlowNoticeText:
          internationFlowNoticeText ?? this.internationFlowNoticeText,
      internationLimitSize: internationLimitSize ?? this.internationLimitSize,
      internationWarnPercentage:
          internationWarnPercentage ?? this.internationWarnPercentage,
      internationalFlowSmsNoticeSw:
          internationalFlowSmsNoticeSw ?? this.internationalFlowSmsNoticeSw,
      limitSize: limitSize ?? this.limitSize,
      limitSwitch: limitSwitch ?? this.limitSwitch,
      monDownloadFlow: monDownloadFlow ?? this.monDownloadFlow,
      nationFlowNoticeNumber:
          nationFlowNoticeNumber ?? this.nationFlowNoticeNumber,
      nationFlowNoticeText: nationFlowNoticeText ?? this.nationFlowNoticeText,
      nationLimitSize: nationLimitSize ?? this.nationLimitSize,
      nationWarnPercentage: nationWarnPercentage ?? this.nationWarnPercentage,
      nationalFlowSmsNoticeSw:
          nationalFlowSmsNoticeSw ?? this.nationalFlowSmsNoticeSw,
      startDate: startDate ?? this.startDate,
      ulMonFlow: ulMonFlow ?? this.ulMonFlow,
      warnPercentage: warnPercentage ?? this.warnPercentage,
      usedFlow: usedFlow ?? this.usedFlow,
      statisticsReset: statisticsReset ?? this.statisticsReset,
    );
  }
}
