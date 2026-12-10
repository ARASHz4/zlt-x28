class PhyCellLock {
  const PhyCellLock({
    this.lteLockSw,
    this.lteLockFreq,
    this.lteLockPci,
    this.nrLockSw,
    this.nrLockFreq,
    this.nrLockPci,
    this.nrLockCellBand,
    this.lock4gFlag,
    this.lock5gFlag,
    this.freq,
    this.pci,
    this.freq5g,
    this.pci5g,
    this.currentBand5g,
  });

  final String? lteLockSw;
  final String? lteLockFreq;
  final String? lteLockPci;
  final String? nrLockSw;
  final String? nrLockFreq;
  final String? nrLockPci;
  final String? nrLockCellBand;
  final String? lock4gFlag;
  final String? lock5gFlag;
  final String? freq;
  final String? pci;
  final String? freq5g;
  final String? pci5g;
  final String? currentBand5g;

  factory PhyCellLock.fromJson(Map<String, dynamic> json) {
    return PhyCellLock(
      lteLockSw: json['lte_lock_sw']?.toString(),
      lteLockFreq: json['lte_lock_freq']?.toString(),
      lteLockPci: json['lte_lock_pci']?.toString(),
      nrLockSw: json['nr_lock_sw']?.toString(),
      nrLockFreq: json['nr_lock_freq']?.toString(),
      nrLockPci: json['nr_lock_pci']?.toString(),
      nrLockCellBand: json['nr_lock_cell_band']?.toString(),
      lock4gFlag: json['lock_4g_flag']?.toString(),
      lock5gFlag: json['lock_5g_flag']?.toString(),
      freq: json['FREQ']?.toString(),
      pci: json['PCI']?.toString(),
      freq5g: json['FREQ_5G']?.toString(),
      pci5g: json['PCI_5G']?.toString(),
      currentBand5g: json['current_band_5g']?.toString(),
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
    if (lock4gFlag != null) {
      result['lock_4g_flag'] = lock4gFlag;
    }
    if (lock5gFlag != null) {
      result['lock_5g_flag'] = lock5gFlag;
    }
    if (freq != null) {
      result['FREQ'] = freq;
    }
    if (pci != null) {
      result['PCI'] = pci;
    }
    if (freq5g != null) {
      result['FREQ_5G'] = freq5g;
    }
    if (pci5g != null) {
      result['PCI_5G'] = pci5g;
    }
    if (currentBand5g != null) {
      result['current_band_5g'] = currentBand5g;
    }
    return result;
  }

  PhyCellLock copyWith({
    String? lteLockSw,
    String? lteLockFreq,
    String? lteLockPci,
    String? nrLockSw,
    String? nrLockFreq,
    String? nrLockPci,
    String? nrLockCellBand,
    String? lock4gFlag,
    String? lock5gFlag,
    String? freq,
    String? pci,
    String? freq5g,
    String? pci5g,
    String? currentBand5g,
  }) {
    return PhyCellLock(
      lteLockSw: lteLockSw ?? this.lteLockSw,
      lteLockFreq: lteLockFreq ?? this.lteLockFreq,
      lteLockPci: lteLockPci ?? this.lteLockPci,
      nrLockSw: nrLockSw ?? this.nrLockSw,
      nrLockFreq: nrLockFreq ?? this.nrLockFreq,
      nrLockPci: nrLockPci ?? this.nrLockPci,
      nrLockCellBand: nrLockCellBand ?? this.nrLockCellBand,
      lock4gFlag: lock4gFlag ?? this.lock4gFlag,
      lock5gFlag: lock5gFlag ?? this.lock5gFlag,
      freq: freq ?? this.freq,
      pci: pci ?? this.pci,
      freq5g: freq5g ?? this.freq5g,
      pci5g: pci5g ?? this.pci5g,
      currentBand5g: currentBand5g ?? this.currentBand5g,
    );
  }
}
