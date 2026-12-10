class PciScan {
  const PciScan({this.pcid4g, this.pcid5g});

  final String? pcid4g;
  final String? pcid5g;

  bool get isNotEmpty {
    return (pcid4g?.isNotEmpty ?? false) || (pcid5g?.isNotEmpty ?? false);
  }

  factory PciScan.fromJson(Map<String, dynamic> json) {
    return PciScan(
      pcid4g: json['pcid_4g']?.toString(),
      pcid5g: json['pcid_5g']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (pcid4g != null) {
      result['pcid_4g'] = pcid4g;
    }
    if (pcid5g != null) {
      result['pcid_5g'] = pcid5g;
    }
    return result;
  }

  PciScan copyWith({String? pcid4g, String? pcid5g}) {
    return PciScan(
      pcid4g: pcid4g ?? this.pcid4g,
      pcid5g: pcid5g ?? this.pcid5g,
    );
  }
}
