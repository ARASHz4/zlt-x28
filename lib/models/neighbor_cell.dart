class NeighborCell {
  const NeighborCell({
    this.pcid4g,
    this.earfcn4g,
    this.rsrp4g,
    this.eci,
    this.lteInfo,
    this.nrInfo,
  });

  final String? pcid4g;
  final String? earfcn4g;
  final String? rsrp4g;
  final String? eci;
  final String? lteInfo;
  final String? nrInfo;

  factory NeighborCell.fromJson(Map<String, dynamic> json) {
    return NeighborCell(
      pcid4g: json['pcid_4g']?.toString(),
      earfcn4g: json['earfcn_4g']?.toString(),
      rsrp4g: json['rsrp_4g']?.toString(),
      eci: json['eci']?.toString(),
      lteInfo: json['lte_info']?.toString(),
      nrInfo: json['nr_info']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (pcid4g != null) {
      result['pcid_4g'] = pcid4g;
    }
    if (earfcn4g != null) {
      result['earfcn_4g'] = earfcn4g;
    }
    if (rsrp4g != null) {
      result['rsrp_4g'] = rsrp4g;
    }
    if (eci != null) {
      result['eci'] = eci;
    }
    if (lteInfo != null) {
      result['lte_info'] = lteInfo;
    }
    if (nrInfo != null) {
      result['nr_info'] = nrInfo;
    }
    return result;
  }

  NeighborCell copyWith({
    String? pcid4g,
    String? earfcn4g,
    String? rsrp4g,
    String? eci,
    String? lteInfo,
    String? nrInfo,
  }) {
    return NeighborCell(
      pcid4g: pcid4g ?? this.pcid4g,
      earfcn4g: earfcn4g ?? this.earfcn4g,
      rsrp4g: rsrp4g ?? this.rsrp4g,
      eci: eci ?? this.eci,
      lteInfo: lteInfo ?? this.lteInfo,
      nrInfo: nrInfo ?? this.nrInfo,
    );
  }
}
