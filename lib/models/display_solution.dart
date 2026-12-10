class DisplaySolution {
  const DisplaySolution({this.buffer});

  final String? buffer;

  factory DisplaySolution.fromJson(Map<String, dynamic> json) {
    return DisplaySolution(buffer: json['buffer']?.toString());
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (buffer != null) {
      result['buffer'] = buffer;
    }
    return result;
  }

  DisplaySolution copyWith({String? buffer}) {
    return DisplaySolution(buffer: buffer ?? this.buffer);
  }
}
