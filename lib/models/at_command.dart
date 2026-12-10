class AtCommand {
  const AtCommand({this.flag});

  final String? flag;

  factory AtCommand.fromJson(Map<String, dynamic> json) {
    return AtCommand(flag: json['flag']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (flag != null) {
      result['flag'] = flag;
    }
    return result;
  }

  AtCommand copyWith({String? flag}) {
    return AtCommand(flag: flag ?? this.flag);
  }
}
