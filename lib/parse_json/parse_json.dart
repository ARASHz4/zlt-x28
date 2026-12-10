import 'dart:convert';

import 'package:zlt_x28/models/command_result.dart';

class ParseJson {
  CommandResult? commandResult(Map<String, dynamic> json) {
    try {
      return CommandResult.fromJson(json);
    } catch (_) {
      return null;
    }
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
