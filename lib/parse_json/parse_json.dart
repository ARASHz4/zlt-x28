import 'dart:convert';

import 'package:zlt_x28/http/models/http_error.dart';
import 'package:zlt_x28/http/session_guard.dart';
import 'package:zlt_x28/models/command_result.dart';

class ParseJson {
  CommandResult? commandResult(dynamic data) {
    try {
      final json = toMap(data);
      if (json == null) {
        return null;
      }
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

  Map<String, dynamic>? toMap(dynamic data) {
    try {
      if (data is Map<String, dynamic>) {
        return data;
      }
      if (data is Map) {
        return Map<String, dynamic>.from(data);
      }
      if (data is String) {
        if (data.trim().isEmpty) {
          return <String, dynamic>{};
        }
        return rawMap(data);
      }
      if (data == null) {
        return <String, dynamic>{};
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Classifies a raw response: returns null only when the response is an
  /// explicit success, otherwise the [HttpError] to propagate (auth errors
  /// also notify the [SessionGuard] unless suppressed). The map conversion
  /// happens here, so callers pass the raw response data.
  HttpError? failureFor(
    dynamic data,
    int? statusCode,
    int cmd, {
    bool notifySessionExpired = true,
  }) {
    try {
      final json = toMap(data);
      if (json == null) {
        return HttpError.fromJson(statusCode ?? 1000, data);
      }
      final success = json['success'];
      final message = (json['message'] ?? json['error'] ?? json['msg'] ?? '')
          .toString()
          .trim();
      final normalized = message.toUpperCase();
      final isAuthError =
          normalized == 'NO_AUTH' ||
          normalized == 'LOGIN_TIMEOUT' ||
          normalized == 'SESSION_EXPIRED' ||
          normalized == 'NOT_LOGIN';
      final successText = success?.toString().trim().toLowerCase() ?? '';
      final isExplicitFailure =
          success == false || successText == 'false' || successText == '0';
      final isHttpFailure = (statusCode ?? 200) >= 400;
      // A response is only a success when the router explicitly says so.
      final isNotSuccess = successText != 'true';
      if (!isExplicitFailure &&
          !isNotSuccess &&
          !isAuthError &&
          !isHttpFailure) {
        return null;
      }
      if (isAuthError && notifySessionExpired && !SessionGuard.isSuppressed) {
        SessionGuard.notifyExpired();
      }
      return HttpError.fromJson(
        isHttpFailure ? statusCode! : (isAuthError ? 401 : 400),
        <String, dynamic>{
          ...json,
          'message': message.isNotEmpty
              ? message
              : (isAuthError
                    ? 'Authentication required'
                    : (isHttpFailure
                          ? 'HTTP $statusCode'
                          : 'Router command failed')),
          'detail': 'cmd=$cmd',
        },
      );
    } catch (_) {
      return HttpError.fromJson(statusCode ?? 1000, data);
    }
  }
}
