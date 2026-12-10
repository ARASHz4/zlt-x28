class CellLock {
  const CellLock({this.lteLockSw, this.lteLockFreq, this.lteLockPci});

  final String? lteLockSw;
  final String? lteLockFreq;
  final String? lteLockPci;

  factory CellLock.fromJson(Map<String, dynamic> json) {
    return CellLock(
      lteLockSw: json['lte_lock_sw']?.toString(),
      lteLockFreq: json['lte_lock_freq']?.toString(),
      lteLockPci: json['lte_lock_pci']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (lteLockSw != null) {
      result['lte_lock_sw'] = lteLockSw;
    }
    if (lteLockFreq != null) {
      result['lte_lock_freq'] = lteLockFreq;
    }
    if (lteLockPci != null) {
      result['lte_lock_pci'] = lteLockPci;
    }
    return result;
  }
}
