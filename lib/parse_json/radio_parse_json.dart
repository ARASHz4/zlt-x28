import 'package:zlt_x28/models/at_command.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/card_type.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/pci_scan.dart';
import 'package:zlt_x28/models/phy_cell_lock.dart';
import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/plmn_lock.dart';
import 'package:zlt_x28/models/plmn_scan.dart';
import 'package:zlt_x28/models/sim_status.dart';
import 'package:zlt_x28/models/unlock_sim.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';
import 'package:flutter/foundation.dart';

class RadioParseJson extends ParseJson {
  NetworkSignal? networkSignalResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return NetworkSignal.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  NetworkMode? networkModeResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return NetworkMode.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  BandLock? bandLockResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return BandLock.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  PhyCellLock? phyCellLockResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return PhyCellLock.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  PciScan? cellScanResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return PciScan.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  NeighborCell? neighborCellResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return NeighborCell.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  CardType? cardTypeResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return CardType.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  AtCommand? atCommandResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return AtCommand.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  PlmnScan? plmnScanResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      final entries = <PlmnEntry>[];
      final rawList = json['sccan_plmn_list']?.toString() ?? '';
      if (rawList.isNotEmpty) {
        for (final token in rawList.split('|')) {
          if (token.trim().isEmpty) {
            continue;
          }
          final parts = token.split(',');
          if (parts.length < 2) {
            continue;
          }
          entries.add(
            PlmnEntry(
              status: parts.isNotEmpty ? parts[0].trim() : '',
              name: parts.length > 1 ? parts[1].trim() : '',
              field2: parts.length > 2 ? parts[2].trim() : '',
              plmn: parts.length > 3 ? parts[3].trim() : '',
              act: parts.length > 4 ? parts[4].trim() : '',
            ),
          );
        }
      }
      return PlmnScan.fromJson(json, entries: entries);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  PlmnLock? plmnLockResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return PlmnLock.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SimStatus? simStatusResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SimStatus.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  UnlockSim? unlockSimResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return UnlockSim.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }
}
