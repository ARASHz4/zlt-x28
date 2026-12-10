class BandLock {
  const BandLock({
    this.band4gSwitch,
    this.band5gSwitch,
    this.allBand4g,
    this.allBand5g,
    this.band4gMask,
    this.band5gMask,
    this.lockBand4g,
    this.lockBand5g,
  });

  final String? band4gSwitch;
  final String? band5gSwitch;
  final String? allBand4g;
  final String? allBand5g;
  final String? band4gMask;
  final String? band5gMask;
  final String? lockBand4g;
  final String? lockBand5g;

  factory BandLock.fromJson(Map<String, dynamic> json) {
    return BandLock(
      band4gSwitch: json['band_4g_switch']?.toString(),
      band5gSwitch: json['band_5g_switch']?.toString(),
      allBand4g: json['all_band_4g']?.toString(),
      allBand5g: json['all_band_5g']?.toString(),
      band4gMask: json['band_4g_mask']?.toString(),
      band5gMask: json['band_5g_mask']?.toString(),
      lockBand4g: json['lock_band_4g']?.toString(),
      lockBand5g: json['lock_band_5g']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (band4gSwitch != null) {
      result['band_4g_switch'] = band4gSwitch;
    }
    if (band5gSwitch != null) {
      result['band_5g_switch'] = band5gSwitch;
    }
    if (allBand4g != null) {
      result['all_band_4g'] = allBand4g;
    }
    if (allBand5g != null) {
      result['all_band_5g'] = allBand5g;
    }
    if (band4gMask != null) {
      result['band_4g_mask'] = band4gMask;
    }
    if (band5gMask != null) {
      result['band_5g_mask'] = band5gMask;
    }
    if (lockBand4g != null) {
      result['lock_band_4g'] = lockBand4g;
    }
    if (lockBand5g != null) {
      result['lock_band_5g'] = lockBand5g;
    }
    return result;
  }
}
