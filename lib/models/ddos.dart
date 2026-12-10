class Ddos {
  const Ddos({this.ddosSwich, this.ackFloodSwich});

  final String? ddosSwich;
  final String? ackFloodSwich;

  factory Ddos.fromJson(Map<String, dynamic> json) {
    return Ddos(
      ddosSwich: json['ddosSwich']?.toString(),
      ackFloodSwich: json['ackFloodSwich']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ddosSwich != null) {
      result['ddosSwich'] = ddosSwich;
    }
    if (ackFloodSwich != null) {
      result['ackFloodSwich'] = ackFloodSwich;
    }
    return result;
  }

  Ddos copyWith({String? ddosSwich, String? ackFloodSwich}) {
    return Ddos(
      ddosSwich: ddosSwich ?? this.ddosSwich,
      ackFloodSwich: ackFloodSwich ?? this.ackFloodSwich,
    );
  }
}
