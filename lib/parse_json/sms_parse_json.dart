import 'dart:convert';

import 'package:zlt_x28/models/phone_book.dart';
import 'package:zlt_x28/models/sms_info.dart';
import 'package:zlt_x28/models/sms_list.dart';
import 'package:zlt_x28/models/sms_setting.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';
import 'package:flutter/foundation.dart';

class SmsParseJson extends ParseJson {
  SmsInfo? smsInfoResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SmsInfo.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  SmsList? smsListResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SmsList.fromJson(json, entries: _smsEntries(json));
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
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
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return token;
    }
  }

  SmsSetting? smsSettingResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return SmsSetting.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  PhoneBook? phoneBookResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return PhoneBook.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }
}
