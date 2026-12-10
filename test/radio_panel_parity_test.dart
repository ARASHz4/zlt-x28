import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/card_type.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/network_signal.dart';

void main() {
  test('NetworkSignal parses the full cmd 205 payload', () {
    final signal = NetworkSignal.fromJson(<String, dynamic>{
      'RSRP': '-74',
      'RSRP_5G': '-100',
      'RSSI': '-63',
      'PCI_5G': '500',
      'FREQ_5G': '630000',
      'ENODEBID': '702217',
      'CELL_ID': 'AB70916',
      'dl_mcs': '2',
      'ul_mcs_5g': '20',
      'bandwidth': '20+20+20',
      'ECGI': '43211AB70916',
      'network_operator': 'Sample Op',
      'signal_lvl': '5',
      'max_ul_qam': '64QAM',
      'rank_4g': '2',
      'tac_4g': '7BE0',
      'dial_time': '5135',
      'flow_dl': '926.86',
      'mon_total_flow': '18200.90',
      'currentband_5g': '78',
      'rscp': '-80',
      'uarfcn': '10700',
    });
    expect(signal.rsrp, '-74');
    expect(signal.rsrp5g, '-100');
    expect(signal.rssi, '-63');
    expect(signal.pci5g, '500');
    expect(signal.enodebid, '702217');
    expect(signal.cellId, 'AB70916');
    expect(signal.dlMcs, '2');
    expect(signal.ulMcs5g, '20');
    expect(signal.bandwidth, '20+20+20');
    expect(signal.ecgi, '43211AB70916');
    expect(signal.signalLvl, '5');
    expect(signal.maxUlQam, '64QAM');
    expect(signal.rank4g, '2');
    expect(signal.tac4g, '7BE0');
    expect(signal.dialTime, '5135');
    expect(signal.flowDl, '926.86');
    expect(signal.monTotalFlow, '18200.90');
    expect(signal.currentband5g, '78');
    expect(signal.rscp, '-80');
    expect(signal.uarfcn, '10700');
    expect(signal.toJson()['RSRP_5G'], '-100');
    expect(signal.toJson()['signal_lvl'], '5');
  });

  test('NetworkMode parses display_mode support mask', () {
    final mode = NetworkMode.fromJson(<String, dynamic>{
      'networkMode': '6',
      'display_mode': '7E',
    });
    expect(mode.networkMode, '6');
    expect(mode.displayMode, '7E');
    expect(mode.toJson()['display_mode'], '7E');
  });

  test('NeighborCell parses WCDMA rows and network type', () {
    final cells = NeighborCell.fromJson(<String, dynamic>{
      'lte_info': '1500,10,-90,-10,5',
      'nr_info': '',
      'wcdmaInfo': '10700,120,-80,-8;10800,121,-85,-9',
      'network_type_str': '3G',
    });
    expect(cells.networkTypeStr, '3G');
    expect(cells.wcdmaCells.length, 2);
    expect(cells.wcdmaCells[0].uarfcn, '10700');
    expect(cells.wcdmaCells[0].psc, '120');
    expect(cells.wcdmaCells[0].rscp, '-80');
    expect(cells.wcdmaCells[0].ecio, '-8');
    expect(cells.wcdmaCells[1].psc, '121');
  });

  test('CardType round-trips current_card_type', () {
    final card = CardType.fromJson(<String, dynamic>{
      'current_card_type': '1',
    });
    expect(card.currentCardType, '1');
    expect(card.toJson()['current_card_type'], '1');
  });
}
