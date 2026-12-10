import 'package:zlt_x28/models/at_command.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/network_signal.dart';
import 'package:zlt_x28/models/plmn_lock.dart';
import 'package:zlt_x28/models/plmn_scan.dart';
import 'package:zlt_x28/models/sim_status.dart';
import 'package:zlt_x28/models/unlock_sim.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class RadioParseJson extends ParseJson {
  NetworkSignal? networkSignalResponse(Map<String, dynamic> json) {
    try {
      return NetworkSignal.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  NetworkMode? networkModeResponse(Map<String, dynamic> json) {
    try {
      return NetworkMode.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  BandLock? bandLockResponse(Map<String, dynamic> json) {
    try {
      return BandLock.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  CellLock? cellLockResponse(Map<String, dynamic> json) {
    try {
      return CellLock.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  NeighborCell? neighborCellResponse(Map<String, dynamic> json) {
    try {
      return NeighborCell.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  AtCommand? atCommandResponse(Map<String, dynamic> json) {
    try {
      return AtCommand.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  PlmnScan? plmnScanResponse(Map<String, dynamic> json) {
    try {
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
    } catch (_) {
      return null;
    }
  }

  PlmnLock? plmnLockResponse(Map<String, dynamic> json) {
    try {
      return PlmnLock.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  SimStatus? simStatusResponse(Map<String, dynamic> json) {
    try {
      return SimStatus.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  UnlockSim? unlockSimResponse(Map<String, dynamic> json) {
    try {
      return UnlockSim.fromJson(json);
    } catch (_) {
      return null;
    }
  }
}
