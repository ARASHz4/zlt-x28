import 'package:zlt_x28/parse_json/parse_json.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/session_guard.dart';
import 'package:zlt_x28/http/models/http_response.dart';

class ApiBase {
  ApiBase(this.client);

  final BaseHttpClient client;
  final ParseJson _baseParse = ParseJson();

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
      return _baseParse.rawMap(data);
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

  HttpError? routerFailure(
    int statusCode,
    Map<String, dynamic> json,
    int cmd, {
    bool notifySessionExpired = true,
  }) {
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
    // A response is only a success when the router explicitly says so.
    final isNotSuccess = successText != 'true';

    if (!isExplicitFailure && !isNotSuccess && !isAuthError && !isHttpFailure) {
      return null;
    }

    if (isAuthError && notifySessionExpired && !SessionGuard.isSuppressed) {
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

  /// Runs the shared post-response handling for command (setter) APIs:
  /// decodes the payload, surfaces router/HTTP failures, then checks the
  /// parsed [success] flag. Returns null on success; otherwise the
  /// [HttpError] to propagate, with the message taken from the parsed
  /// [CommandResult] when available.
  HttpError? commandFailure(
    int? statusCode,
    dynamic data,
    int cmd, {
    bool notifySessionExpired = true,
  }) {
    final json = decodeMap(data);
    if (json == null) {
      return httpErrorFromResponse(statusCode, data);
    }
    final failure = routerFailure(
      statusCode ?? 200,
      json,
      cmd,
      notifySessionExpired: notifySessionExpired,
    );
    if (failure != null) {
      return failure;
    }
    final result = _baseParse.commandResult(json);
    if (result?.success == true) {
      return null;
    }
    final message = (result?.message ?? json['message']?.toString() ?? '')
        .trim();
    return HttpError.fromJson(
      statusCode != null && statusCode != 200 ? statusCode : 400,
      <String, dynamic>{
        ...json,
        'message': message.isNotEmpty ? message : 'Command failed',
      },
    );
  }

  /// Shared post-response handling for read APIs returning a typed model:
  /// decodes the payload, surfaces router/HTTP failures, verifies the
  /// parsed envelope [success] flag (carrying its message into the
  /// [HttpError] on failure), then parses the payload model.
  HttpResponse<T?> modelResponse<T>(
    int? statusCode,
    dynamic data,
    int cmd,
    T? Function(Map<String, dynamic> json) parseModel, {
    bool notifySessionExpired = true,
  }) {
    final json = decodeMap(data);
    if (json == null) {
      return HttpFailure(httpErrorFromResponse(statusCode, data));
    }
    final failure = routerFailure(
      statusCode ?? 200,
      json,
      cmd,
      notifySessionExpired: notifySessionExpired,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    final envelope = _baseParse.commandResult(json);
    if (envelope?.success == false) {
      final message = (envelope?.message ?? '').trim();
      return HttpFailure(
        HttpError.fromJson(
          statusCode != null && statusCode != 200 ? statusCode : 400,
          <String, dynamic>{
            ...json,
            'message': message.isNotEmpty ? message : 'Command failed',
          },
        ),
      );
    }
    return HttpSuccess(parseModel(json));
  }
}
