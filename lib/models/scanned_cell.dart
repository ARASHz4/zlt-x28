class ScannedCell {
  const ScannedCell({
    required this.pci,
    required this.rsrp,
    required this.earfcn,
    required this.cellId,
  });

  final String pci;
  final String rsrp;
  final String earfcn;
  final String cellId;
}
