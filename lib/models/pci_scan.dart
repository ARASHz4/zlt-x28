import 'package:zlt_x28/models/scanned_cell.dart';

class PciScan {
  const PciScan({
    this.pcid4g,
    this.rsrp4g,
    this.earfcn4g,
    this.eci,
    this.pcid5g,
    this.rsrp5g,
    this.earfcn5g,
    this.nci,
  });

  final String? pcid4g;
  final String? rsrp4g;
  final String? earfcn4g;
  final String? eci;
  final String? pcid5g;
  final String? rsrp5g;
  final String? earfcn5g;
  final String? nci;

  bool get isNotEmpty {
    return (pcid4g?.isNotEmpty ?? false) || (pcid5g?.isNotEmpty ?? false);
  }

  List<ScannedCell> get cells4g {
    return _cells(pcid4g, rsrp4g, earfcn4g, eci);
  }

  List<ScannedCell> get cells5g {
    return _cells(pcid5g, rsrp5g, earfcn5g, nci);
  }

  static List<ScannedCell> _cells(
    String? pci,
    String? rsrp,
    String? earfcn,
    String? cellId,
  ) {
    final pciParts = _split(pci);
    if (pciParts.isEmpty) {
      return const <ScannedCell>[];
    }
    final rsrpParts = _split(rsrp);
    final earfcnParts = _split(earfcn);
    final cellIdParts = _split(cellId);
    final result = <ScannedCell>[];
    for (var i = 0; i < pciParts.length; i++) {
      result.add(
        ScannedCell(
          pci: pciParts[i],
          rsrp: i < rsrpParts.length ? rsrpParts[i] : '-',
          earfcn: i < earfcnParts.length ? earfcnParts[i] : '-',
          cellId: i < cellIdParts.length ? cellIdParts[i] : '-',
        ),
      );
    }
    return result;
  }

  static List<String> _split(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      return const <String>[];
    }
    return text.split(',').map((part) {
      return part.trim();
    }).toList();
  }

  factory PciScan.fromJson(Map<String, dynamic> json) {
    return PciScan(
      pcid4g: json['pcid_4g']?.toString(),
      rsrp4g: json['rsrp_4g']?.toString(),
      earfcn4g: json['earfcn_4g']?.toString(),
      eci: json['eci']?.toString(),
      pcid5g: json['pcid_5g']?.toString(),
      rsrp5g: json['rsrp_5g']?.toString(),
      earfcn5g: json['earfcn_5g']?.toString(),
      nci: json['nci']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (pcid4g != null) {
      result['pcid_4g'] = pcid4g;
    }
    if (rsrp4g != null) {
      result['rsrp_4g'] = rsrp4g;
    }
    if (earfcn4g != null) {
      result['earfcn_4g'] = earfcn4g;
    }
    if (eci != null) {
      result['eci'] = eci;
    }
    if (pcid5g != null) {
      result['pcid_5g'] = pcid5g;
    }
    if (rsrp5g != null) {
      result['rsrp_5g'] = rsrp5g;
    }
    if (earfcn5g != null) {
      result['earfcn_5g'] = earfcn5g;
    }
    if (nci != null) {
      result['nci'] = nci;
    }
    return result;
  }

  PciScan copyWith({
    String? pcid4g,
    String? rsrp4g,
    String? earfcn4g,
    String? eci,
    String? pcid5g,
    String? rsrp5g,
    String? earfcn5g,
    String? nci,
  }) {
    return PciScan(
      pcid4g: pcid4g ?? this.pcid4g,
      rsrp4g: rsrp4g ?? this.rsrp4g,
      earfcn4g: earfcn4g ?? this.earfcn4g,
      eci: eci ?? this.eci,
      pcid5g: pcid5g ?? this.pcid5g,
      rsrp5g: rsrp5g ?? this.rsrp5g,
      earfcn5g: earfcn5g ?? this.earfcn5g,
      nci: nci ?? this.nci,
    );
  }
}
