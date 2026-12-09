import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/login_result.dart';
import 'package:zlt_x28/models/next_login.dart';
import 'package:zlt_x28/models/reset_login_time.dart';
import 'package:zlt_x28/models/sms_list.dart';

import 'package:zlt_x28/models/network_mode.dart';
import 'package:zlt_x28/models/band_lock.dart';
import 'package:zlt_x28/models/cell_lock.dart';
import 'package:zlt_x28/models/neighbor_cell.dart';
import 'package:zlt_x28/models/at_command.dart';
import 'package:zlt_x28/models/plmn_scan.dart';

import 'dart:convert';

class RouterParseJson {
  CommandResult? commandResult(Map<String, dynamic> json) {
    return CommandResult.fromJson(json);
  }

  Map<String, dynamic>? rawMap(String body) {
    final trimmed = body.trim();
    if (trimmed.isEmpty) return null;
    try {
      final decoded = jsonDecode(trimmed);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      return <String, dynamic>{'value': decoded};
    } catch (_) {
      final start = trimmed.indexOf('{');
      final end = trimmed.lastIndexOf('}');
      if (start >= 0 && end > start) {
        try {
          final decoded = jsonDecode(trimmed.substring(start, end + 1));
          if (decoded is Map<String, dynamic>) return decoded;
          if (decoded is Map) return Map<String, dynamic>.from(decoded);
        } catch (_) {}
      }
      return null;
    }
  }

  NextLogin nextLoginResponse(Map<String, dynamic> json) {
    return NextLogin.fromJson(json);
  }

  LoginResult loginResult(Map<String, dynamic> json) {
    return LoginResult.fromJson(json);
  }

  SmsList smsListResponse(Map<String, dynamic> json) {
    return SmsList.fromJson(json, entries: _smsEntries(json));
  }

  String _decodeSmsToken(String token) {
    var value = token.trim();
    if (value.isEmpty) {
      return '';
    }
    final remainder = value.length % 4;
    if (remainder != 0) {
      value = value.padRight(value.length + (4 - remainder), '=');
    }
    try {
      return utf8.decode(base64Decode(value), allowMalformed: true);
    } catch (_) {
      return token;
    }
  }

  SmsEntry? _smsEntryFromToken(String token) {
    final decoded = _decodeSmsToken(token);
    if (decoded.trim().isEmpty) {
      return null;
    }
    final parts = decoded.split(' ');
    if (parts.length < 3) {
      return null;
    }
    var text = '';
    if (parts.length > 5) {
      text = parts.sublist(5).join(' ');
    }
    return SmsEntry(
      index: parts[0],
      flag: parts[1],
      phoneNumber: parts[2].replaceAll(r'$', ' '),
      date: parts.length > 3 ? parts[3] : '',
      time: parts.length > 4 ? parts[4] : '',
      text: text,
    );
  }

  List<SmsEntry> _smsEntries(Map<String, dynamic> json) {
    final entries = <SmsEntry>[];
    final rawList = json['sms_list'];
    if (rawList is String) {
      if (rawList.trim().isEmpty) {
        return entries;
      }
      for (final token in rawList.split(',')) {
        if (token.trim().isEmpty) {
          continue;
        }
        final entry = _smsEntryFromToken(token);
        if (entry != null) {
          entries.add(entry);
        }
      }
      return entries;
    }
    if (rawList is List) {
      for (final item in rawList) {
        if (item is String) {
          final entry = _smsEntryFromToken(item);
          if (entry != null) {
            entries.add(entry);
          }
        } else if (item is Map) {
          final map = Map<String, dynamic>.from(item);
          entries.add(
            SmsEntry(
              index: map['index']?.toString() ?? '',
              flag: map['flag']?.toString() ?? '',
              phoneNumber: (map['phone_number']?.toString() ?? '').replaceAll(
                r'$',
                ' ',
              ),
              date: map['date']?.toString() ?? '',
              time: map['time']?.toString() ?? '',
              text: map['text']?.toString() ?? '',
            ),
          );
        }
      }
    }
    return entries;
  }

  NetworkMode networkModeResponse(Map<String, dynamic> json) {
    return NetworkMode.fromJson(json);
  }

  BandLock bandLockResponse(Map<String, dynamic> json) {
    return BandLock.fromJson(json);
  }

  CellLock cellLockResponse(Map<String, dynamic> json) {
    return CellLock.fromJson(json);
  }

  NeighborCell neighborCellResponse(Map<String, dynamic> json) {
    return NeighborCell.fromJson(json);
  }

  AtCommand atCommandResponse(Map<String, dynamic> json) {
    return AtCommand.fromJson(json);
  }

  PlmnScan plmnScanResponse(Map<String, dynamic> json) {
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
  }

  ResetLoginTime resetLoginTimeResponse(Map<String, dynamic> json) {
    return ResetLoginTime.fromJson(json);
  }
}
