class NetworkSignal {
  const NetworkSignal({
    this.cqi,
    this.freq,
    this.pci,
    this.plmn,
    this.rsrp,
    this.rsrq,
    this.sinr,
    this.currentband,
    this.currentband5g,
    this.networkTypeStr,
    this.rsrp5g,
    this.rssi,
    this.rssi5g,
    this.rsrq5g,
    this.sinr5g,
    this.pci5g,
    this.freq5g,
    this.enodebid,
    this.enodebid5g,
    this.cellId,
    this.cellId5g,
    this.cqi5g,
    this.dlMcs,
    this.dlMcs5g,
    this.ulMcs,
    this.ulMcs5g,
    this.bandwidth,
    this.bandwidth5g,
    this.ecgi,
    this.ncgi,
    this.networkOperator,
    this.signalLvl,
    this.maxUlQam,
    this.maxDlQam,
    this.maxUlQam5g,
    this.maxDlQam5g,
    this.rank4g,
    this.rank5g,
    this.tac4g,
    this.tac5g,
    this.dialTime,
    this.flowDl,
    this.flowUl,
    this.monTotalFlow,
    this.rscp,
    this.rssi3g,
    this.ecio,
    this.cellId3g,
    this.uarfcn,
    this.psc,
    this.currentband3g,
    this.bandwidth3g,
  });

  final String? cqi;
  final String? freq;
  final String? pci;
  final String? plmn;
  final String? rsrp;
  final String? rsrq;
  final String? sinr;
  final String? currentband;
  final String? currentband5g;
  final String? networkTypeStr;
  final String? rsrp5g;
  final String? rssi;
  final String? rssi5g;
  final String? rsrq5g;
  final String? sinr5g;
  final String? pci5g;
  final String? freq5g;
  final String? enodebid;
  final String? enodebid5g;
  final String? cellId;
  final String? cellId5g;
  final String? cqi5g;
  final String? dlMcs;
  final String? dlMcs5g;
  final String? ulMcs;
  final String? ulMcs5g;
  final String? bandwidth;
  final String? bandwidth5g;
  final String? ecgi;
  final String? ncgi;
  final String? networkOperator;
  final String? signalLvl;
  final String? maxUlQam;
  final String? maxDlQam;
  final String? maxUlQam5g;
  final String? maxDlQam5g;
  final String? rank4g;
  final String? rank5g;
  final String? tac4g;
  final String? tac5g;
  final String? dialTime;
  final String? flowDl;
  final String? flowUl;
  final String? monTotalFlow;
  final String? rscp;
  final String? rssi3g;
  final String? ecio;
  final String? cellId3g;
  final String? uarfcn;
  final String? psc;
  final String? currentband3g;
  final String? bandwidth3g;

  factory NetworkSignal.fromJson(Map<String, dynamic> json) {
    return NetworkSignal(
      cqi: json['CQI']?.toString(),
      freq: json['FREQ']?.toString(),
      pci: json['PCI']?.toString(),
      plmn: json['PLMN']?.toString(),
      rsrp: json['RSRP']?.toString(),
      rsrq: json['RSRQ']?.toString(),
      sinr: json['SINR']?.toString(),
      currentband: json['currentband']?.toString(),
      currentband5g: json['currentband_5g']?.toString(),
      networkTypeStr: json['network_type_str']?.toString(),
      rsrp5g: json['RSRP_5G']?.toString(),
      rssi: json['RSSI']?.toString(),
      rssi5g: json['RSSI_5G']?.toString(),
      rsrq5g: json['RSRQ_5G']?.toString(),
      sinr5g: json['SINR_5G']?.toString(),
      pci5g: json['PCI_5G']?.toString(),
      freq5g: json['FREQ_5G']?.toString(),
      enodebid: json['ENODEBID']?.toString(),
      enodebid5g: json['ENODEBID_5G']?.toString(),
      cellId: json['CELL_ID']?.toString(),
      cellId5g: json['CELL_ID_5G']?.toString(),
      cqi5g: json['CQI_5G']?.toString(),
      dlMcs: json['dl_mcs']?.toString(),
      dlMcs5g: json['dl_mcs_5g']?.toString(),
      ulMcs: json['ul_mcs']?.toString(),
      ulMcs5g: json['ul_mcs_5g']?.toString(),
      bandwidth: json['bandwidth']?.toString(),
      bandwidth5g: json['bandwidth_5g']?.toString(),
      ecgi: json['ECGI']?.toString(),
      ncgi: json['NCGI']?.toString(),
      networkOperator: json['network_operator']?.toString(),
      signalLvl: json['signal_lvl']?.toString(),
      maxUlQam: json['max_ul_qam']?.toString(),
      maxDlQam: json['max_dl_qam']?.toString(),
      maxUlQam5g: json['max_ul_qam_5g']?.toString(),
      maxDlQam5g: json['max_dl_qam_5g']?.toString(),
      rank4g: json['rank_4g']?.toString(),
      rank5g: json['rank_5g']?.toString(),
      tac4g: json['tac_4g']?.toString(),
      tac5g: json['tac_5g']?.toString(),
      dialTime: json['dial_time']?.toString(),
      flowDl: json['flow_dl']?.toString(),
      flowUl: json['flow_ul']?.toString(),
      monTotalFlow: json['mon_total_flow']?.toString(),
      rscp: json['rscp']?.toString(),
      rssi3g: json['rssi3G']?.toString(),
      ecio: json['ecio']?.toString(),
      cellId3g: json['cellId3G']?.toString(),
      uarfcn: json['uarfcn']?.toString(),
      psc: json['psc']?.toString(),
      currentband3g: json['currentband3G']?.toString(),
      bandwidth3g: json['bandwidth3G']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (cqi != null) {
      result['CQI'] = cqi;
    }
    if (freq != null) {
      result['FREQ'] = freq;
    }
    if (pci != null) {
      result['PCI'] = pci;
    }
    if (plmn != null) {
      result['PLMN'] = plmn;
    }
    if (rsrp != null) {
      result['RSRP'] = rsrp;
    }
    if (rsrq != null) {
      result['RSRQ'] = rsrq;
    }
    if (sinr != null) {
      result['SINR'] = sinr;
    }
    if (currentband != null) {
      result['currentband'] = currentband;
    }
    if (currentband5g != null) {
      result['currentband_5g'] = currentband5g;
    }
    if (networkTypeStr != null) {
      result['network_type_str'] = networkTypeStr;
    }
    if (rsrp5g != null) {
      result['RSRP_5G'] = rsrp5g;
    }
    if (rssi != null) {
      result['RSSI'] = rssi;
    }
    if (rssi5g != null) {
      result['RSSI_5G'] = rssi5g;
    }
    if (rsrq5g != null) {
      result['RSRQ_5G'] = rsrq5g;
    }
    if (sinr5g != null) {
      result['SINR_5G'] = sinr5g;
    }
    if (pci5g != null) {
      result['PCI_5G'] = pci5g;
    }
    if (freq5g != null) {
      result['FREQ_5G'] = freq5g;
    }
    if (enodebid != null) {
      result['ENODEBID'] = enodebid;
    }
    if (enodebid5g != null) {
      result['ENODEBID_5G'] = enodebid5g;
    }
    if (cellId != null) {
      result['CELL_ID'] = cellId;
    }
    if (cellId5g != null) {
      result['CELL_ID_5G'] = cellId5g;
    }
    if (cqi5g != null) {
      result['CQI_5G'] = cqi5g;
    }
    if (dlMcs != null) {
      result['dl_mcs'] = dlMcs;
    }
    if (dlMcs5g != null) {
      result['dl_mcs_5g'] = dlMcs5g;
    }
    if (ulMcs != null) {
      result['ul_mcs'] = ulMcs;
    }
    if (ulMcs5g != null) {
      result['ul_mcs_5g'] = ulMcs5g;
    }
    if (bandwidth != null) {
      result['bandwidth'] = bandwidth;
    }
    if (bandwidth5g != null) {
      result['bandwidth_5g'] = bandwidth5g;
    }
    if (ecgi != null) {
      result['ECGI'] = ecgi;
    }
    if (ncgi != null) {
      result['NCGI'] = ncgi;
    }
    if (networkOperator != null) {
      result['network_operator'] = networkOperator;
    }
    if (signalLvl != null) {
      result['signal_lvl'] = signalLvl;
    }
    if (maxUlQam != null) {
      result['max_ul_qam'] = maxUlQam;
    }
    if (maxDlQam != null) {
      result['max_dl_qam'] = maxDlQam;
    }
    if (maxUlQam5g != null) {
      result['max_ul_qam_5g'] = maxUlQam5g;
    }
    if (maxDlQam5g != null) {
      result['max_dl_qam_5g'] = maxDlQam5g;
    }
    if (rank4g != null) {
      result['rank_4g'] = rank4g;
    }
    if (rank5g != null) {
      result['rank_5g'] = rank5g;
    }
    if (tac4g != null) {
      result['tac_4g'] = tac4g;
    }
    if (tac5g != null) {
      result['tac_5g'] = tac5g;
    }
    if (dialTime != null) {
      result['dial_time'] = dialTime;
    }
    if (flowDl != null) {
      result['flow_dl'] = flowDl;
    }
    if (flowUl != null) {
      result['flow_ul'] = flowUl;
    }
    if (monTotalFlow != null) {
      result['mon_total_flow'] = monTotalFlow;
    }
    if (rscp != null) {
      result['rscp'] = rscp;
    }
    if (rssi3g != null) {
      result['rssi3G'] = rssi3g;
    }
    if (ecio != null) {
      result['ecio'] = ecio;
    }
    if (cellId3g != null) {
      result['cellId3G'] = cellId3g;
    }
    if (uarfcn != null) {
      result['uarfcn'] = uarfcn;
    }
    if (psc != null) {
      result['psc'] = psc;
    }
    if (currentband3g != null) {
      result['currentband3G'] = currentband3g;
    }
    if (bandwidth3g != null) {
      result['bandwidth3G'] = bandwidth3g;
    }
    return result;
  }

  NetworkSignal copyWith({
    String? cqi,
    String? freq,
    String? pci,
    String? plmn,
    String? rsrp,
    String? rsrq,
    String? sinr,
    String? currentband,
    String? currentband5g,
    String? networkTypeStr,
    String? rsrp5g,
    String? rssi,
    String? rssi5g,
    String? rsrq5g,
    String? sinr5g,
    String? pci5g,
    String? freq5g,
    String? enodebid,
    String? enodebid5g,
    String? cellId,
    String? cellId5g,
    String? cqi5g,
    String? dlMcs,
    String? dlMcs5g,
    String? ulMcs,
    String? ulMcs5g,
    String? bandwidth,
    String? bandwidth5g,
    String? ecgi,
    String? ncgi,
    String? networkOperator,
    String? signalLvl,
    String? maxUlQam,
    String? maxDlQam,
    String? maxUlQam5g,
    String? maxDlQam5g,
    String? rank4g,
    String? rank5g,
    String? tac4g,
    String? tac5g,
    String? dialTime,
    String? flowDl,
    String? flowUl,
    String? monTotalFlow,
    String? rscp,
    String? rssi3g,
    String? ecio,
    String? cellId3g,
    String? uarfcn,
    String? psc,
    String? currentband3g,
    String? bandwidth3g,
  }) {
    return NetworkSignal(
      cqi: cqi ?? this.cqi,
      freq: freq ?? this.freq,
      pci: pci ?? this.pci,
      plmn: plmn ?? this.plmn,
      rsrp: rsrp ?? this.rsrp,
      rsrq: rsrq ?? this.rsrq,
      sinr: sinr ?? this.sinr,
      currentband: currentband ?? this.currentband,
      currentband5g: currentband5g ?? this.currentband5g,
      networkTypeStr: networkTypeStr ?? this.networkTypeStr,
      rsrp5g: rsrp5g ?? this.rsrp5g,
      rssi: rssi ?? this.rssi,
      rssi5g: rssi5g ?? this.rssi5g,
      rsrq5g: rsrq5g ?? this.rsrq5g,
      sinr5g: sinr5g ?? this.sinr5g,
      pci5g: pci5g ?? this.pci5g,
      freq5g: freq5g ?? this.freq5g,
      enodebid: enodebid ?? this.enodebid,
      enodebid5g: enodebid5g ?? this.enodebid5g,
      cellId: cellId ?? this.cellId,
      cellId5g: cellId5g ?? this.cellId5g,
      cqi5g: cqi5g ?? this.cqi5g,
      dlMcs: dlMcs ?? this.dlMcs,
      dlMcs5g: dlMcs5g ?? this.dlMcs5g,
      ulMcs: ulMcs ?? this.ulMcs,
      ulMcs5g: ulMcs5g ?? this.ulMcs5g,
      bandwidth: bandwidth ?? this.bandwidth,
      bandwidth5g: bandwidth5g ?? this.bandwidth5g,
      ecgi: ecgi ?? this.ecgi,
      ncgi: ncgi ?? this.ncgi,
      networkOperator: networkOperator ?? this.networkOperator,
      signalLvl: signalLvl ?? this.signalLvl,
      maxUlQam: maxUlQam ?? this.maxUlQam,
      maxDlQam: maxDlQam ?? this.maxDlQam,
      maxUlQam5g: maxUlQam5g ?? this.maxUlQam5g,
      maxDlQam5g: maxDlQam5g ?? this.maxDlQam5g,
      rank4g: rank4g ?? this.rank4g,
      rank5g: rank5g ?? this.rank5g,
      tac4g: tac4g ?? this.tac4g,
      tac5g: tac5g ?? this.tac5g,
      dialTime: dialTime ?? this.dialTime,
      flowDl: flowDl ?? this.flowDl,
      flowUl: flowUl ?? this.flowUl,
      monTotalFlow: monTotalFlow ?? this.monTotalFlow,
      rscp: rscp ?? this.rscp,
      rssi3g: rssi3g ?? this.rssi3g,
      ecio: ecio ?? this.ecio,
      cellId3g: cellId3g ?? this.cellId3g,
      uarfcn: uarfcn ?? this.uarfcn,
      psc: psc ?? this.psc,
      currentband3g: currentband3g ?? this.currentband3g,
      bandwidth3g: bandwidth3g ?? this.bandwidth3g,
    );
  }
}
