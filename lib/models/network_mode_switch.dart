class NetworkModeSwitch {
  const NetworkModeSwitch({
    this.apnNum,
    this.apnRouter0,
    this.apnRouter1,
    this.apnRouter2,
    this.apnRouter3,
    this.ipPassSwitch,
    this.lanMark,
    this.networkMode,
    this.priorityStrategy,
    this.wanLinkDetectSwitch,
    this.wanNum,
    this.wanRouter,
    this.wanRouter1,
    this.wanRouter2,
    this.wanRouter3,
    this.wifi2Router,
    this.wifi5Router,
    this.wifiMode2,
    this.wifiMode5,
  });

  final String? apnNum;
  final String? apnRouter0;
  final String? apnRouter1;
  final String? apnRouter2;
  final String? apnRouter3;
  final String? ipPassSwitch;
  final String? lanMark;
  final String? networkMode;
  final String? priorityStrategy;
  final String? wanLinkDetectSwitch;
  final String? wanNum;
  final String? wanRouter;
  final String? wanRouter1;
  final String? wanRouter2;
  final String? wanRouter3;
  final String? wifi2Router;
  final String? wifi5Router;
  final String? wifiMode2;
  final String? wifiMode5;

  factory NetworkModeSwitch.fromJson(Map<String, dynamic> json) {
    return NetworkModeSwitch(
      apnNum: json['apnNum']?.toString(),
      apnRouter0: json['apnRouter0']?.toString(),
      apnRouter1: json['apnRouter1']?.toString(),
      apnRouter2: json['apnRouter2']?.toString(),
      apnRouter3: json['apnRouter3']?.toString(),
      ipPassSwitch: json['ipPassSwitch']?.toString(),
      lanMark: json['lanMark']?.toString(),
      networkMode: json['networkMode']?.toString(),
      priorityStrategy: json['priorityStrategy']?.toString(),
      wanLinkDetectSwitch: json['wanLinkDetectSwitch']?.toString(),
      wanNum: json['wanNum']?.toString(),
      wanRouter: json['wanRouter']?.toString(),
      wanRouter1: json['wanRouter1']?.toString(),
      wanRouter2: json['wanRouter2']?.toString(),
      wanRouter3: json['wanRouter3']?.toString(),
      wifi2Router: json['wifi2Router']?.toString(),
      wifi5Router: json['wifi5Router']?.toString(),
      wifiMode2: json['wifiMode2']?.toString(),
      wifiMode5: json['wifiMode5']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (apnNum != null) {
      result['apnNum'] = apnNum;
    }
    if (apnRouter0 != null) {
      result['apnRouter0'] = apnRouter0;
    }
    if (apnRouter1 != null) {
      result['apnRouter1'] = apnRouter1;
    }
    if (apnRouter2 != null) {
      result['apnRouter2'] = apnRouter2;
    }
    if (apnRouter3 != null) {
      result['apnRouter3'] = apnRouter3;
    }
    if (ipPassSwitch != null) {
      result['ipPassSwitch'] = ipPassSwitch;
    }
    if (lanMark != null) {
      result['lanMark'] = lanMark;
    }
    if (networkMode != null) {
      result['networkMode'] = networkMode;
    }
    if (priorityStrategy != null) {
      result['priorityStrategy'] = priorityStrategy;
    }
    if (wanLinkDetectSwitch != null) {
      result['wanLinkDetectSwitch'] = wanLinkDetectSwitch;
    }
    if (wanNum != null) {
      result['wanNum'] = wanNum;
    }
    if (wanRouter != null) {
      result['wanRouter'] = wanRouter;
    }
    if (wanRouter1 != null) {
      result['wanRouter1'] = wanRouter1;
    }
    if (wanRouter2 != null) {
      result['wanRouter2'] = wanRouter2;
    }
    if (wanRouter3 != null) {
      result['wanRouter3'] = wanRouter3;
    }
    if (wifi2Router != null) {
      result['wifi2Router'] = wifi2Router;
    }
    if (wifi5Router != null) {
      result['wifi5Router'] = wifi5Router;
    }
    if (wifiMode2 != null) {
      result['wifiMode2'] = wifiMode2;
    }
    if (wifiMode5 != null) {
      result['wifiMode5'] = wifiMode5;
    }
    return result;
  }

  NetworkModeSwitch copyWith({
    String? apnNum,
    String? apnRouter0,
    String? apnRouter1,
    String? apnRouter2,
    String? apnRouter3,
    String? ipPassSwitch,
    String? lanMark,
    String? networkMode,
    String? priorityStrategy,
    String? wanLinkDetectSwitch,
    String? wanNum,
    String? wanRouter,
    String? wanRouter1,
    String? wanRouter2,
    String? wanRouter3,
    String? wifi2Router,
    String? wifi5Router,
    String? wifiMode2,
    String? wifiMode5,
  }) {
    return NetworkModeSwitch(
      apnNum: apnNum ?? this.apnNum,
      apnRouter0: apnRouter0 ?? this.apnRouter0,
      apnRouter1: apnRouter1 ?? this.apnRouter1,
      apnRouter2: apnRouter2 ?? this.apnRouter2,
      apnRouter3: apnRouter3 ?? this.apnRouter3,
      ipPassSwitch: ipPassSwitch ?? this.ipPassSwitch,
      lanMark: lanMark ?? this.lanMark,
      networkMode: networkMode ?? this.networkMode,
      priorityStrategy: priorityStrategy ?? this.priorityStrategy,
      wanLinkDetectSwitch: wanLinkDetectSwitch ?? this.wanLinkDetectSwitch,
      wanNum: wanNum ?? this.wanNum,
      wanRouter: wanRouter ?? this.wanRouter,
      wanRouter1: wanRouter1 ?? this.wanRouter1,
      wanRouter2: wanRouter2 ?? this.wanRouter2,
      wanRouter3: wanRouter3 ?? this.wanRouter3,
      wifi2Router: wifi2Router ?? this.wifi2Router,
      wifi5Router: wifi5Router ?? this.wifi5Router,
      wifiMode2: wifiMode2 ?? this.wifiMode2,
      wifiMode5: wifiMode5 ?? this.wifiMode5,
    );
  }
}
