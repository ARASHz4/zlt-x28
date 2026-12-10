class AntennaStatus {
  const AntennaStatus({
    this.antennaStatus,
    this.manualStatus,
    this.antennaMode,
    this.antennaSw,
  });

  final String? antennaStatus;
  final String? manualStatus;
  final String? antennaMode;
  final String? antennaSw;

  factory AntennaStatus.fromJson(Map<String, dynamic> json) {
    return AntennaStatus(
      antennaStatus: json['antenna_status']?.toString(),
      manualStatus: json['manual_status']?.toString(),
      antennaMode: json['antennaMode']?.toString(),
      antennaSw: json['antennaSw']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (antennaStatus != null) {
      result['antenna_status'] = antennaStatus;
    }
    if (manualStatus != null) {
      result['manual_status'] = manualStatus;
    }
    if (antennaMode != null) {
      result['antennaMode'] = antennaMode;
    }
    if (antennaSw != null) {
      result['antennaSw'] = antennaSw;
    }
    return result;
  }

  AntennaStatus copyWith({
    String? antennaStatus,
    String? manualStatus,
    String? antennaMode,
    String? antennaSw,
  }) {
    return AntennaStatus(
      antennaStatus: antennaStatus ?? this.antennaStatus,
      manualStatus: manualStatus ?? this.manualStatus,
      antennaMode: antennaMode ?? this.antennaMode,
      antennaSw: antennaSw ?? this.antennaSw,
    );
  }
}
