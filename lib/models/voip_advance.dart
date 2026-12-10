class VoipAdvance {
  const VoipAdvance({
    this.rtpPortStart,
    this.rtpPortEnd,
    this.altRtpPortStart,
    this.altRtpPortEnd,
    this.dtmfMode,
    this.expireDuration,
    this.sessionDuration,
    this.minSe,
    this.sipTos,
    this.rtpTos,
    this.firstCompression,
    this.secondCompression,
    this.thridCompression,
    this.parckLabel,
    this.rtpSw,
    this.sessionTimerSw,
    this.srvSw,
    this.hashSw,
    this.authHeaderSw,
    this.routeInfoSw,
    this.removeHeaderSw,
    this.cancellationSw,
    this.noReinviteSw,
    this.sdpSw,
    this.vadSw,
    this.udpInfoSw,
  });

  final String? rtpPortStart;
  final String? rtpPortEnd;
  final String? altRtpPortStart;
  final String? altRtpPortEnd;
  final String? dtmfMode;
  final String? expireDuration;
  final String? sessionDuration;
  final String? minSe;
  final String? sipTos;
  final String? rtpTos;
  final String? firstCompression;
  final String? secondCompression;
  final String? thridCompression;
  final String? parckLabel;
  final bool? rtpSw;
  final bool? sessionTimerSw;
  final bool? srvSw;
  final bool? hashSw;
  final bool? authHeaderSw;
  final bool? routeInfoSw;
  final bool? removeHeaderSw;
  final bool? cancellationSw;
  final bool? noReinviteSw;
  final bool? sdpSw;
  final bool? vadSw;
  final bool? udpInfoSw;

  static bool _on(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = value?.toString().trim().toLowerCase() ?? '';
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  factory VoipAdvance.fromJson(Map<String, dynamic> json) {
    return VoipAdvance(
      rtpPortStart: json['rtpPortStart']?.toString(),
      rtpPortEnd: json['rtpPortEnd']?.toString(),
      altRtpPortStart: json['altRtpPortStart']?.toString(),
      altRtpPortEnd: json['altRtpPortEnd']?.toString(),
      dtmfMode: json['dtmfMode']?.toString(),
      expireDuration: json['expireDuration']?.toString(),
      sessionDuration: json['sessionDuration']?.toString(),
      minSe: json['minSe']?.toString(),
      sipTos: json['sipTos']?.toString(),
      rtpTos: json['rtpTos']?.toString(),
      firstCompression: json['firstCompression']?.toString(),
      secondCompression: json['secondCompression']?.toString(),
      thridCompression: json['thridCompression']?.toString(),
      parckLabel: json['parckLabel']?.toString(),
      rtpSw: json['rtpSw'] == null ? null : _on(json['rtpSw']),
      sessionTimerSw: json['sessionTimerSw'] == null
          ? null
          : _on(json['sessionTimerSw']),
      srvSw: json['srvSw'] == null ? null : _on(json['srvSw']),
      hashSw: json['hashSw'] == null ? null : _on(json['hashSw']),
      authHeaderSw: json['authHeaderSw'] == null
          ? null
          : _on(json['authHeaderSw']),
      routeInfoSw: json['routeInfoSw'] == null
          ? null
          : _on(json['routeInfoSw']),
      removeHeaderSw: json['removeHeaderSw'] == null
          ? null
          : _on(json['removeHeaderSw']),
      cancellationSw: json['cancellationSw'] == null
          ? null
          : _on(json['cancellationSw']),
      noReinviteSw: json['noReinviteSw'] == null
          ? null
          : _on(json['noReinviteSw']),
      sdpSw: json['sdpSw'] == null ? null : _on(json['sdpSw']),
      vadSw: json['vadSw'] == null ? null : _on(json['vadSw']),
      udpInfoSw: json['udpInfoSw'] == null ? null : _on(json['udpInfoSw']),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (rtpPortStart != null) {
      result['rtpPortStart'] = rtpPortStart;
    }
    if (rtpPortEnd != null) {
      result['rtpPortEnd'] = rtpPortEnd;
    }
    if (altRtpPortStart != null) {
      result['altRtpPortStart'] = altRtpPortStart;
    }
    if (altRtpPortEnd != null) {
      result['altRtpPortEnd'] = altRtpPortEnd;
    }
    if (dtmfMode != null) {
      result['dtmfMode'] = dtmfMode;
    }
    if (expireDuration != null) {
      result['expireDuration'] = expireDuration;
    }
    if (sessionDuration != null) {
      result['sessionDuration'] = sessionDuration;
    }
    if (minSe != null) {
      result['minSe'] = minSe;
    }
    if (sipTos != null) {
      result['sipTos'] = sipTos;
    }
    if (rtpTos != null) {
      result['rtpTos'] = rtpTos;
    }
    if (firstCompression != null) {
      result['firstCompression'] = firstCompression;
    }
    if (secondCompression != null) {
      result['secondCompression'] = secondCompression;
    }
    if (thridCompression != null) {
      result['thridCompression'] = thridCompression;
    }
    if (parckLabel != null) {
      result['parckLabel'] = parckLabel;
    }
    if (rtpSw != null) {
      result['rtpSw'] = rtpSw == true ? '1' : '0';
    }
    if (sessionTimerSw != null) {
      result['sessionTimerSw'] = sessionTimerSw == true ? '1' : '0';
    }
    if (srvSw != null) {
      result['srvSw'] = srvSw == true ? '1' : '0';
    }
    if (hashSw != null) {
      result['hashSw'] = hashSw == true ? '1' : '0';
    }
    if (authHeaderSw != null) {
      result['authHeaderSw'] = authHeaderSw == true ? '1' : '0';
    }
    if (routeInfoSw != null) {
      result['routeInfoSw'] = routeInfoSw == true ? '1' : '0';
    }
    if (removeHeaderSw != null) {
      result['removeHeaderSw'] = removeHeaderSw == true ? '1' : '0';
    }
    if (cancellationSw != null) {
      result['cancellationSw'] = cancellationSw == true ? '1' : '0';
    }
    if (noReinviteSw != null) {
      result['noReinviteSw'] = noReinviteSw == true ? '1' : '0';
    }
    if (sdpSw != null) {
      result['sdpSw'] = sdpSw == true ? '1' : '0';
    }
    if (vadSw != null) {
      result['vadSw'] = vadSw == true ? '1' : '0';
    }
    if (udpInfoSw != null) {
      result['udpInfoSw'] = udpInfoSw == true ? '1' : '0';
    }
    return result;
  }

  VoipAdvance copyWith({
    String? rtpPortStart,
    String? rtpPortEnd,
    String? altRtpPortStart,
    String? altRtpPortEnd,
    String? dtmfMode,
    String? expireDuration,
    String? sessionDuration,
    String? minSe,
    String? sipTos,
    String? rtpTos,
    String? firstCompression,
    String? secondCompression,
    String? thridCompression,
    String? parckLabel,
    bool? rtpSw,
    bool? sessionTimerSw,
    bool? srvSw,
    bool? hashSw,
    bool? authHeaderSw,
    bool? routeInfoSw,
    bool? removeHeaderSw,
    bool? cancellationSw,
    bool? noReinviteSw,
    bool? sdpSw,
    bool? vadSw,
    bool? udpInfoSw,
  }) {
    return VoipAdvance(
      rtpPortStart: rtpPortStart ?? this.rtpPortStart,
      rtpPortEnd: rtpPortEnd ?? this.rtpPortEnd,
      altRtpPortStart: altRtpPortStart ?? this.altRtpPortStart,
      altRtpPortEnd: altRtpPortEnd ?? this.altRtpPortEnd,
      dtmfMode: dtmfMode ?? this.dtmfMode,
      expireDuration: expireDuration ?? this.expireDuration,
      sessionDuration: sessionDuration ?? this.sessionDuration,
      minSe: minSe ?? this.minSe,
      sipTos: sipTos ?? this.sipTos,
      rtpTos: rtpTos ?? this.rtpTos,
      firstCompression: firstCompression ?? this.firstCompression,
      secondCompression: secondCompression ?? this.secondCompression,
      thridCompression: thridCompression ?? this.thridCompression,
      parckLabel: parckLabel ?? this.parckLabel,
      rtpSw: rtpSw ?? this.rtpSw,
      sessionTimerSw: sessionTimerSw ?? this.sessionTimerSw,
      srvSw: srvSw ?? this.srvSw,
      hashSw: hashSw ?? this.hashSw,
      authHeaderSw: authHeaderSw ?? this.authHeaderSw,
      routeInfoSw: routeInfoSw ?? this.routeInfoSw,
      removeHeaderSw: removeHeaderSw ?? this.removeHeaderSw,
      cancellationSw: cancellationSw ?? this.cancellationSw,
      noReinviteSw: noReinviteSw ?? this.noReinviteSw,
      sdpSw: sdpSw ?? this.sdpSw,
      vadSw: vadSw ?? this.vadSw,
      udpInfoSw: udpInfoSw ?? this.udpInfoSw,
    );
  }
}
