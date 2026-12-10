import 'package:zlt_x28/parse_json/parse_json.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';

class ApiBase {
  ApiBase(this.client);

  final BaseHttpClient client;
  final ParseJson _baseParse = ParseJson();

  Map<String, dynamic>? decodeMap(dynamic data) {
    return _baseParse.toMap(data);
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
    return _baseParse.failureFor(
      json,
      statusCode,
      cmd,
      notifySessionExpired: notifySessionExpired,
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
    final failure = _baseParse.failureFor(
      data,
      statusCode,
      cmd,
      notifySessionExpired: notifySessionExpired,
    );
    if (failure != null) {
      return failure;
    }
    final result = _baseParse.commandResult(data);
    if (result?.success == true) {
      return null;
    }
    final json = _baseParse.toMap(data) ?? const <String, dynamic>{};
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
    T? Function(dynamic data) parseModel, {
    bool notifySessionExpired = true,
  }) {
    final failure = _baseParse.failureFor(
      data,
      statusCode,
      cmd,
      notifySessionExpired: notifySessionExpired,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    final envelope = _baseParse.commandResult(data);
    if (envelope?.success == false) {
      final json = _baseParse.toMap(data) ?? const <String, dynamic>{};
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
    return HttpSuccess(parseModel(data));
  }
}
