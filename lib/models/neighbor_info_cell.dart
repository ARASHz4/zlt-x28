class NeighborInfoCell {
  const NeighborInfoCell({
    required this.arfcn,
    required this.pci,
    required this.rsrp,
    required this.rsrq,
    required this.sinr,
  });

  final String arfcn;
  final String pci;
  final String rsrp;
  final String rsrq;
  final String sinr;
}
