import 'package:zlt_x28/parse_json/parse_json.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/session_guard.dart';
import 'package:zlt_x28/http/models/http_error.dart';

class RouterApiBase {
  RouterApiBase(this.client);

  final BaseHttpClient client;
  final ParseJson parse = ParseJson();

  Map<String, dynamic>? decodeMap(dynamic data) {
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
      return parse.rawMap(data);
    }
    if (data == null) {
      return <String, dynamic>{};
    }
    return null;
  }

  HttpError httpErrorFromResponse(int? statusCode, dynamic data) {
    final code = statusCode ?? 1000;
    final map = decodeMap(data);
    if (map != null) {
      return HttpError.fromJson(code, map);
    }
    return HttpError.fromJson(code, data);
  }

  HttpError? routerFailure(int statusCode, Map<String, dynamic> json, int cmd) {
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
    final isHttpFailure = statusCode >= 400;

    if (!isExplicitFailure && !isAuthError && !isHttpFailure) {
      return null;
    }

    if (isAuthError) {
      SessionGuard.notifyExpired();
    }

    return HttpError.fromJson(
      isHttpFailure ? statusCode : (isAuthError ? 401 : 400),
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
  }
}
