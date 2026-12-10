class PciLock {
  const PciLock({
    this.pciSwitch,
    this.lockMode,
    this.pci4gList,
    this.pci5gList,
  });

  final String? pciSwitch;
  final String? lockMode;
  final String? pci4gList;
  final String? pci5gList;

  factory PciLock.fromJson(Map<String, dynamic> json) {
    return PciLock(
      pciSwitch: json['pciSwitch']?.toString(),
      lockMode: json['lockMode']?.toString(),
      pci4gList: json['pci4gList']?.toString(),
      pci5gList: json['pci5gList']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (pciSwitch != null) {
      result['pciSwitch'] = pciSwitch;
    }
    if (lockMode != null) {
      result['lockMode'] = lockMode;
    }
    if (pci4gList != null) {
      result['pci4gList'] = pci4gList;
    }
    if (pci5gList != null) {
      result['pci5gList'] = pci5gList;
    }
    return result;
  }

  PciLock copyWith({
    String? pciSwitch,
    String? lockMode,
    String? pci4gList,
    String? pci5gList,
  }) {
    return PciLock(
      pciSwitch: pciSwitch ?? this.pciSwitch,
      lockMode: lockMode ?? this.lockMode,
      pci4gList: pci4gList ?? this.pci4gList,
      pci5gList: pci5gList ?? this.pci5gList,
    );
  }
}
