import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'package:hive/hive.dart';

import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/models/session_user.dart';
import 'package:zlt_x28/http/cmd.dart';

class BaseHttpClient {
  BaseHttpClient({String? host}) {
    SessionUser? saved;
    if (Hive.isBoxOpen(SessionStorage.boxName)) {
      saved = SessionStorage().read();
    }

    final resolvedHost = host ?? saved?.host ?? '192.168.70.1';
    this.host = _normalizeHost(resolvedHost);

    final sameHost = saved != null && _normalizeHost(saved.host) == this.host;
    sessionId = sameHost ? saved.sessionId : '';
    token = sameHost ? saved.token : '';
    language = sameHost ? saved.language : (saved?.language ?? 'EN');
  }

  late final String host;
  String sessionId = '';
  String token = '';
  String language = 'EN';
  Dio? _dio;

  static const String cgi = '/cgi-bin/http.cgi';

  Future<Dio> dio() async {
    if (_dio == null) {
      _dio = Dio(
        BaseOptions(
          baseUrl: 'http://$host',
          connectTimeout: const Duration(seconds: 8),
          receiveTimeout: const Duration(seconds: 10),
          sendTimeout: const Duration(seconds: 10),
          headers: <String, Object?>{
            HttpHeaders.contentTypeHeader: 'application/json',
            HttpHeaders.acceptHeader: 'application/json, text/plain, */*',
            'X-Requested-With': 'XMLHttpRequest',
          },
          responseType: ResponseType.plain,
          validateStatus: (_) {
            return true;
          },
        ),
      );

      _dio!.httpClientAdapter = RawSocketAdapter();

      if (kDebugMode) {
        _dio!.interceptors.add(
          LogInterceptor(requestBody: true, responseBody: true),
        );
      }

      _dio!.interceptors.add(
        InterceptorsWrapper(
          onResponse: (response, handler) {
            handler.next(response);
            _maybeRefreshToken(response.requestOptions);
          },
          onError: (error, handler) async {
            if (error.response != null) {
              handler.resolve(error.response!);
              return;
            }

            var statusCode = 1000;
            var message = 'Cannot connect to server';
            final details = error.message ?? error.error?.toString();

            switch (error.type) {
              case DioExceptionType.connectionTimeout:
              case DioExceptionType.sendTimeout:
              case DioExceptionType.receiveTimeout:
                statusCode = 1000;
                message = 'Connection timeout';
                break;
              case DioExceptionType.badResponse:
                statusCode = error.response?.statusCode ?? 1000;
                message = 'Bad response';
                break;
              case DioExceptionType.cancel:
                message = 'Request cancelled';
                break;
              case DioExceptionType.connectionError:
              case DioExceptionType.badCertificate:
              case DioExceptionType.unknown:
                statusCode = 1000;
                message = 'Cannot connect to server';
                break;
              default:
                statusCode = 1000;
                message = 'Cannot connect to server';
                break;
            }

            handler.resolve(
              Response<String>(
                requestOptions: error.requestOptions,
                statusCode: statusCode,
                data: jsonEncode(<String, dynamic>{
                  'success': false,
                  'message': message,
                  'detail': details,
                  'type': error.type.name,
                }),
              ),
            );
          },
        ),
      );
    }

    return _dio!;
  }

  void setSession({String? sessionId, String? language, String? token}) {
    if (sessionId != null) {
      this.sessionId = sessionId;
    }
    if (language != null) {
      this.language = language;
    }
    if (token != null) {
      this.token = token;
    }
  }

  bool _refreshingToken = false;

  void _maybeRefreshToken(RequestOptions options) {
    final data = options.data;
    if (data is! String) {
      return;
    }
    try {
      final decoded = jsonDecode(data);
      if (decoded is! Map) {
        return;
      }
      final methodValue = decoded['method']?.toString() ?? '';
      if (methodValue != 'POST') {
        return;
      }
      final cmdValue = decoded['cmd'];
      final cmd = cmdValue is int
          ? cmdValue
          : int.tryParse(cmdValue?.toString() ?? '');
      if (cmd == Cmd.telecomDmAuth.value ||
          cmd == Cmd.login.value ||
          cmd == Cmd.logout.value ||
          cmd == Cmd.language.value) {
        return;
      }
    } catch (_) {
      return;
    }
    unawaited(refreshToken());
  }

  Future<void> refreshToken() async {
    if (_refreshingToken || sessionId.isEmpty || token.isEmpty) {
      return;
    }
    _refreshingToken = true;
    try {
      final http = await dio();
      final response = await http.post(
        cgi,
        data: jsonEncode(
          commandData(cmd: Cmd.resetLoginTime.value, method: 'GET'),
        ),
      );
      final data = response.data;
      Map<String, dynamic>? map;
      if (data is Map<String, dynamic>) {
        map = data;
      } else if (data is Map) {
        map = Map<String, dynamic>.from(data);
      } else if (data is String) {
        try {
          final decoded = jsonDecode(data);
          if (decoded is Map) {
            map = Map<String, dynamic>.from(decoded);
          }
        } catch (_) {
          map = null;
        }
      }
      final newToken = map?['token']?.toString() ?? '';
      if (newToken.isNotEmpty) {
        token = newToken;
        try {
          if (Hive.isBoxOpen(SessionStorage.boxName)) {
            final saved = SessionStorage().read();
            if (saved != null && _normalizeHost(saved.host) == host) {
              await SessionStorage().save(saved.copyWith(token: newToken));
            }
          }
        } catch (_) {
          // Persisting the refreshed token is best-effort.
        }
      }
    } catch (_) {
      // Token refresh is best-effort; session expiry handling covers failures.
    } finally {
      _refreshingToken = false;
    }
  }

  Map<String, dynamic> commandData({
    required int cmd,
    String method = 'GET',
    String? sessionId,
    String? language,
    Map<String, dynamic> extra = const <String, dynamic>{},
  }) {
    return <String, dynamic>{
      'cmd': cmd,
      'method': method,
      'sessionId': sessionId ?? this.sessionId,
      'language': language ?? this.language,
      if (method == 'POST' && token.isNotEmpty) 'token': token,
      ...extra,
    };
  }

  static String _normalizeHost(String value) {
    var v = value.trim();
    v = v.replaceFirst(RegExp(r'^https?://'), '');
    v = v.replaceAll(RegExp(r'/$'), '');
    return v;
  }
}

/// Dio adapter that speaks minimal HTTP/1.0 over a raw TCP socket.
/// This avoids Dart HttpClient header parsing failures on malformed router responses.
class RawSocketAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final uri = options.uri;
    final host = uri.host;
    final port = uri.hasPort ? uri.port : 80;
    final path = uri.path.isEmpty
        ? '/'
        : uri.hasQuery
        ? '${uri.path}?${uri.query}'
        : uri.path;

    final bodyBytes = await _readRequestBody(requestStream);

    Socket? socket;
    try {
      socket = await Socket.connect(
        host,
        port,
        timeout: options.connectTimeout ?? const Duration(seconds: 8),
      );

      final headers = <String, String>{};
      options.headers.forEach((key, value) {
        if (value == null) return;
        headers[key] = value.toString();
      });
      headers.putIfAbsent('Host', () {
        return host;
      });
      headers['Content-Length'] = bodyBytes.length.toString();
      headers['Connection'] = 'close';

      final request = StringBuffer();
      request.write('${options.method} $path HTTP/1.0\r\n');
      headers.forEach((key, value) {
        request.write('$key: $value\r\n');
      });
      request.write('\r\n');

      socket.add(utf8.encode(request.toString()));
      if (bodyBytes.isNotEmpty) {
        socket.add(bodyBytes);
      }
      await socket.flush();

      final raw = await socket
          .fold<BytesBuilder>(BytesBuilder(), (b, data) {
            b.add(data);
            return b;
          })
          .timeout(options.receiveTimeout ?? const Duration(seconds: 10));

      final bytes = raw.toBytes();
      final parsed = _parseHttpResponse(bytes);
      return ResponseBody.fromString(
        parsed.body,
        parsed.statusCode,
        headers: parsed.headers,
      );
    } on SocketException catch (e) {
      throw DioException(
        requestOptions: options,
        error: e,
        type: DioExceptionType.connectionError,
        message: e.message,
      );
    } on TimeoutException catch (e) {
      throw DioException(
        requestOptions: options,
        error: e,
        type: DioExceptionType.connectionTimeout,
        message: 'Connection timed out',
      );
    } finally {
      socket?.destroy();
    }
  }

  Future<Uint8List> _readRequestBody(Stream<Uint8List>? requestStream) async {
    if (requestStream == null) return Uint8List(0);
    final builder = BytesBuilder();
    await for (final chunk in requestStream) {
      builder.add(chunk);
    }
    return builder.toBytes();
  }

  _RawHttpResponse _parseHttpResponse(Uint8List bytes) {
    var headerEnd = -1;
    var separatorLength = 4;
    for (var i = 0; i < bytes.length - 3; i++) {
      if (bytes[i] == 13 &&
          bytes[i + 1] == 10 &&
          bytes[i + 2] == 13 &&
          bytes[i + 3] == 10) {
        headerEnd = i;
        separatorLength = 4;
        break;
      }
    }
    if (headerEnd < 0) {
      for (var i = 0; i < bytes.length - 1; i++) {
        if (bytes[i] == 10 && bytes[i + 1] == 10) {
          headerEnd = i;
          separatorLength = 2;
          break;
        }
      }
    }

    if (headerEnd < 0) {
      final asText = utf8.decode(bytes, allowMalformed: true);
      if (asText.startsWith('HTTP/')) {
        final lines = asText.split(RegExp(r'\r?\n'));
        var statusCode = 200;
        if (lines.isNotEmpty) {
          final m = RegExp(r'^HTTP/\d\.\d\s+(\d+)')
              .firstMatch(lines.first.trim());
          if (m != null) {
            statusCode = int.tryParse(m.group(1) ?? '') ?? 200;
          }
        }
        final headers = <String, List<String>>{};
        for (final line in lines.skip(1)) {
          final idx = line.indexOf(':');
          if (idx <= 0) {
            continue;
          }
          final name = line.substring(0, idx).trim().toLowerCase();
          final value = line.substring(idx + 1).trim();
          if (name.isEmpty) {
            continue;
          }
          headers
              .putIfAbsent(name, () {
                return <String>[];
              })
              .add(value);
        }
        return _RawHttpResponse(
          statusCode: statusCode,
          headers: headers,
          body: '',
        );
      }
      return _RawHttpResponse(
        statusCode: 200,
        headers: <String, List<String>>{},
        body: asText,
      );
    }

    final headerText = utf8.decode(
      bytes.sublist(0, headerEnd),
      allowMalformed: true,
    );
    final bodyBytes = bytes.sublist(headerEnd + separatorLength);
    final lines = headerText.split(RegExp(r'\r?\n'));
    var statusCode = 200;
    if (lines.isNotEmpty) {
      final m = RegExp(r'^HTTP/\d\.\d\s+(\d+)').firstMatch(lines.first.trim());
      if (m != null) {
        statusCode = int.tryParse(m.group(1) ?? '') ?? 200;
      }
    }

    final headers = <String, List<String>>{};
    for (final line in lines.skip(1)) {
      final idx = line.indexOf(':');
      if (idx <= 0) {
        continue;
      }
      final name = line.substring(0, idx).trim().toLowerCase();
      final value = line.substring(idx + 1).trim();
      if (name.isEmpty) {
        continue;
      }
      headers
          .putIfAbsent(name, () {
            return <String>[];
          })
          .add(value);
    }

    return _RawHttpResponse(
      statusCode: statusCode,
      headers: headers,
      body: utf8.decode(bodyBytes, allowMalformed: true),
    );
  }

  @override
  @override
  void close({bool force = false}) {}
}

class _RawHttpResponse {
  const _RawHttpResponse({
    required this.statusCode,
    required this.headers,
    required this.body,
  });

  final int statusCode;
  final Map<String, List<String>> headers;
  final String body;
}
