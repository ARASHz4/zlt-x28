import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/cell_lock_5g.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/phy_cell_lock.dart';

void main() {
  test('PhyCellLock parses the cmd 160 payload', () {
    final lock = PhyCellLock.fromJson(<String, dynamic>{
      'lte_lock_sw': '1',
      'lte_lock_freq': '1500,1600',
      'lte_lock_pci': '10,20',
      'nr_lock_sw': '0',
      'nr_lock_freq': '',
      'nr_lock_pci': '',
      'nr_lock_cell_band': '',
      'lock_4g_flag': '1',
      'lock_5g_flag': '0',
      'FREQ': '1500',
      'PCI': '10',
      'FREQ_5G': '630000',
      'PCI_5G': '111',
      'current_band_5g': '78',
    });
    expect(lock.lteLockSw, '1');
    expect(lock.lteLockFreq, '1500,1600');
    expect(lock.nrLockSw, '0');
    expect(lock.lock4gFlag, '1');
    expect(lock.lock5gFlag, '0');
    expect(lock.freq, '1500');
    expect(lock.pci, '10');
    expect(lock.freq5g, '630000');
    expect(lock.currentBand5g, '78');
    expect(lock.toJson()['lte_lock_freq'], '1500,1600');
    expect(lock.toJson()['nr_lock_pci'], '');
  });

  test('CellLock5g serializes the subcmd 1 payload', () {
    final payload = CellLock5g(
      nrLockSw: '1',
      nrLockFreq: '630000',
      nrLockPci: '111',
      nrLockCellBand: '78',
    ).toJson();
    expect(payload, <String, dynamic>{
      'nr_lock_sw': '1',
      'nr_lock_freq': '630000',
      'nr_lock_pci': '111',
      'nr_lock_cell_band': '78',
    });
  });

  test('PciScan zips comma lists into scanned cells', () {
    final scan = PciScan.fromJson(<String, dynamic>{
      'pcid_4g': '10,20',
      'rsrp_4g': '-90,-100',
      'earfcn_4g': '1500,1600',
      'eci': '1001,1002',
      'pcid_5g': '111',
      'rsrp_5g': '-95',
      'earfcn_5g': '630000',
      'nci': '2001',
    });
    expect(scan.isNotEmpty, isTrue);
    expect(scan.cells4g.length, 2);
    expect(scan.cells4g[1].pci, '20');
    expect(scan.cells4g[1].rsrp, '-100');
    expect(scan.cells4g[1].earfcn, '1600');
    expect(scan.cells4g[1].cellId, '1002');
    expect(scan.cells5g.length, 1);
    expect(scan.cells5g.single.earfcn, '630000');
    expect(scan.cells5g.single.cellId, '2001');
  });

  test('PciScan pads missing list parts with dash', () {
    final scan = PciScan.fromJson(<String, dynamic>{
      'pcid_4g': '10,20',
      'rsrp_4g': '-90',
      'earfcn_4g': '',
    });
    expect(scan.cells4g.length, 2);
    expect(scan.cells4g[1].rsrp, '-');
    expect(scan.cells4g[1].earfcn, '-');
    expect(scan.cells4g[1].cellId, '-');
  });

  test('NeighborCell parses semicolon info rows', () {
    final cells = NeighborCell.fromJson(<String, dynamic>{
      'lte_info': '1500,10,-90,-10,5;1600,20,-100,-12,3',
      'nr_info': '630000,111,-95,-8,10',
    });
    expect(cells.lteCells.length, 2);
    expect(cells.lteCells[0].arfcn, '1500');
    expect(cells.lteCells[0].pci, '10');
    expect(cells.lteCells[0].rsrp, '-90');
    expect(cells.lteCells[0].sinr, '5');
    expect(cells.lteCells[1].pci, '20');
    expect(cells.nrCells.single.pci, '111');
    expect(cells.nrCells.single.sinr, '10');
  });

  test('NeighborCell handles empty info', () {
    final cells = NeighborCell.fromJson(<String, dynamic>{
      'lte_info': '',
      'nr_info': '',
    });
    expect(cells.lteCells, isEmpty);
    expect(cells.nrCells, isEmpty);
  });
}
