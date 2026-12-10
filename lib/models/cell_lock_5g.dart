class CellLock5g {
  const CellLock5g({
    this.nrLockSw,
    this.nrLockFreq,
    this.nrLockPci,
    this.nrLockCellBand,
  });

  final String? nrLockSw;
  final String? nrLockFreq;
  final String? nrLockPci;
  final String? nrLockCellBand;

  factory CellLock5g.fromJson(Map<String, dynamic> json) {
    return CellLock5g(
      nrLockSw: json['nr_lock_sw']?.toString(),
      nrLockFreq: json['nr_lock_freq']?.toString(),
      nrLockPci: json['nr_lock_pci']?.toString(),
      nrLockCellBand: json['nr_lock_cell_band']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (nrLockSw != null) {
      result['nr_lock_sw'] = nrLockSw;
    }
    if (nrLockFreq != null) {
      result['nr_lock_freq'] = nrLockFreq;
    }
    if (nrLockPci != null) {
      result['nr_lock_pci'] = nrLockPci;
    }
    if (nrLockCellBand != null) {
      result['nr_lock_cell_band'] = nrLockCellBand;
    }
    return result;
  }

  CellLock5g copyWith({
    String? nrLockSw,
    String? nrLockFreq,
    String? nrLockPci,
    String? nrLockCellBand,
  }) {
    return CellLock5g(
      nrLockSw: nrLockSw ?? this.nrLockSw,
      nrLockFreq: nrLockFreq ?? this.nrLockFreq,
      nrLockPci: nrLockPci ?? this.nrLockPci,
      nrLockCellBand: nrLockCellBand ?? this.nrLockCellBand,
    );
  }
}
