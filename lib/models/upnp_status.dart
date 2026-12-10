class UpnpStatus {
  const UpnpStatus({this.upnpSwitch});

  final String? upnpSwitch;

  factory UpnpStatus.fromJson(Map<String, dynamic> json) {
    return UpnpStatus(upnpSwitch: json['upnpSwitch']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (upnpSwitch != null) {
      result['upnpSwitch'] = upnpSwitch;
    }
    return result;
  }

  UpnpStatus copyWith({String? upnpSwitch}) {
    return UpnpStatus(upnpSwitch: upnpSwitch ?? this.upnpSwitch);
  }
}
