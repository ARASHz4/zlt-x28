import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:zlt_x28/models/command_result.dart';

class ParseJson {
  CommandResult? commandResult(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return CommandResult.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse command result fail $ex');
      }
      return null;
    }
  }

  Map<String, dynamic>? decode(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data;
    }
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }
    if (data is String) {
      final trimmed = data.trim();
      if (trimmed.isEmpty) {
        return <String, dynamic>{};
      }
      return rawMap(data);
    }
    if (data == null) {
      return <String, dynamic>{};
    }
    return null;
  }

  Map<String, dynamic>? rawMap(String body) {
    try {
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
    } catch (_) {
      return null;
    }
  }
}
