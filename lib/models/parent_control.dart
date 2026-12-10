class ParentControl {
  const ParentControl({this.enable});

  final String? enable;

  factory ParentControl.fromJson(Map<String, dynamic> json) {
    return ParentControl(enable: json['enable']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (enable != null) {
      result['enable'] = enable;
    }
    return result;
  }

  ParentControl copyWith({String? enable}) {
    return ParentControl(enable: enable ?? this.enable);
  }
}
