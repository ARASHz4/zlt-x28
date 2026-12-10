import 'package:zlt_x28/models/neighbor_info_cell.dart';
import 'package:zlt_x28/models/wcdma_info_cell.dart';

class NeighborCell {
  const NeighborCell({
    this.pcid4g,
    this.earfcn4g,
    this.rsrp4g,
    this.eci,
    this.lteInfo,
    this.nrInfo,
    this.wcdmaInfo,
    this.networkTypeStr,
  });

  final String? pcid4g;
  final String? earfcn4g;
  final String? rsrp4g;
  final String? eci;
  final String? lteInfo;
  final String? nrInfo;
  final String? wcdmaInfo;
  final String? networkTypeStr;

  List<NeighborInfoCell> get lteCells {
    return _parseInfo(lteInfo);
  }

  List<NeighborInfoCell> get nrCells {
    return _parseInfo(nrInfo);
  }

  List<WcdmaInfoCell> get wcdmaCells {
    final text = (wcdmaInfo ?? '').trim();
    if (text.isEmpty) {
      return const <WcdmaInfoCell>[];
    }
    final result = <WcdmaInfoCell>[];
    for (final row in text.split(';')) {
      final trimmed = row.trim();
      if (trimmed.isEmpty) {
        continue;
      }
      final parts = trimmed.split(',').map((part) {
        return part.trim();
      }).toList();
      String at(int index) {
        return index < parts.length && parts[index].isNotEmpty
            ? parts[index]
            : '-';
      }

      result.add(
        WcdmaInfoCell(uarfcn: at(0), psc: at(1), rscp: at(2), ecio: at(3)),
      );
    }
    return result;
  }

  static List<NeighborInfoCell> _parseInfo(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      return const <NeighborInfoCell>[];
    }
    final result = <NeighborInfoCell>[];
    for (final row in text.split(';')) {
      final trimmed = row.trim();
      if (trimmed.isEmpty) {
        continue;
      }
      final parts = trimmed.split(',').map((part) {
        return part.trim();
      }).toList();
      String at(int index) {
        return index < parts.length && parts[index].isNotEmpty
            ? parts[index]
            : '-';
      }

      result.add(
        NeighborInfoCell(
          arfcn: at(0),
          pci: at(1),
          rsrp: at(2),
          rsrq: at(3),
          sinr: at(4),
        ),
      );
    }
    return result;
  }

  factory NeighborCell.fromJson(Map<String, dynamic> json) {
    return NeighborCell(
      pcid4g: json['pcid_4g']?.toString(),
      earfcn4g: json['earfcn_4g']?.toString(),
      rsrp4g: json['rsrp_4g']?.toString(),
      eci: json['eci']?.toString(),
      lteInfo: json['lte_info']?.toString(),
      nrInfo: json['nr_info']?.toString(),
      wcdmaInfo: json['wcdmaInfo']?.toString(),
      networkTypeStr: json['network_type_str']?.toString(),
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
    if (wcdmaInfo != null) {
      result['wcdmaInfo'] = wcdmaInfo;
    }
    if (networkTypeStr != null) {
      result['network_type_str'] = networkTypeStr;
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
    String? wcdmaInfo,
    String? networkTypeStr,
  }) {
    return NeighborCell(
      pcid4g: pcid4g ?? this.pcid4g,
      earfcn4g: earfcn4g ?? this.earfcn4g,
      rsrp4g: rsrp4g ?? this.rsrp4g,
      eci: eci ?? this.eci,
      lteInfo: lteInfo ?? this.lteInfo,
      nrInfo: nrInfo ?? this.nrInfo,
      wcdmaInfo: wcdmaInfo ?? this.wcdmaInfo,
      networkTypeStr: networkTypeStr ?? this.networkTypeStr,
    );
  }
}
