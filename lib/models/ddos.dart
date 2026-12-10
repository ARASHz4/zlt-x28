class Ddos {
  const Ddos({this.ddosSwich});

  final String? ddosSwich;

  factory Ddos.fromJson(Map<String, dynamic> json) {
    return Ddos(ddosSwich: json['ddosSwich']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ddosSwich != null) {
      result['ddosSwich'] = ddosSwich;
    }
    return result;
  }

  Ddos copyWith({String? ddosSwich}) {
    return Ddos(ddosSwich: ddosSwich ?? this.ddosSwich);
  }
}
