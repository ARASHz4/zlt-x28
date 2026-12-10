class WarmControl {
  const WarmControl({this.fanSpeedStatus, this.warmSwitch, this.windSpeed});

  final String? fanSpeedStatus;
  final String? warmSwitch;
  final String? windSpeed;

  factory WarmControl.fromJson(Map<String, dynamic> json) {
    return WarmControl(
      fanSpeedStatus: json['fanSpeedStatus']?.toString(),
      warmSwitch: json['warmSwitch']?.toString(),
      windSpeed: json['windSpeed']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (fanSpeedStatus != null) {
      result['fanSpeedStatus'] = fanSpeedStatus;
    }
    if (warmSwitch != null) {
      result['warmSwitch'] = warmSwitch;
    }
    if (windSpeed != null) {
      result['windSpeed'] = windSpeed;
    }
    return result;
  }
}
