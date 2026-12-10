class PhyCellEntry {
  const PhyCellEntry({required this.freq, required this.pci, this.band = ''});

  final String freq;
  final String pci;
  final String band;

  PhyCellEntry copyWith({String? freq, String? pci, String? band}) {
    return PhyCellEntry(
      freq: freq ?? this.freq,
      pci: pci ?? this.pci,
      band: band ?? this.band,
    );
  }
}
