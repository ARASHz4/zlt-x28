import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/network_api.dart';

class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.body);

  final String body;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      body,
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  final client = BaseHttpClient(host: '127.0.0.1');
  client.setSession(sessionId: 's', language: 'EN');
  final api = NetworkApi(client);

  test('getter returns failure when success is missing', () async {
    (await client.dio()).httpClientAdapter = _FakeAdapter('{"cmd":133}');
    final res = await api.getWanInfo();
    expect(res.isFailure, isTrue);
    expect(res.isSuccess, isFalse);
  });

  test('getter returns failure when success is false', () async {
    (await client.dio()).httpClientAdapter = _FakeAdapter(
      '{"success":false,"cmd":133,"message":"boom"}',
    );
    final res = await api.getWanInfo();
    expect(res.isFailure, isTrue);
    expect(res.error?.message, 'boom');
  });

  test('getter returns success only when success is true', () async {
    (await client.dio()).httpClientAdapter = _FakeAdapter(
      '{"success":true,"cmd":133,"wan_dns1":"8.8.8.8"}',
    );
    final res = await api.getWanInfo();
    expect(res.isSuccess, isTrue);
    expect(res.data?.toJson()['wan_dns1'], '8.8.8.8');
  });

  test('routerFailure: success missing or non-true is a failure', () {
    final base = ApiBase(BaseHttpClient(host: '127.0.0.1'));
    expect(base.routerFailure(200, <String, dynamic>{'cmd': 1}, 1), isNotNull);
    expect(
      base.routerFailure(200, <String, dynamic>{'success': 'yes', 'cmd': 1}, 1),
      isNotNull,
    );
    expect(
      base.routerFailure(200, <String, dynamic>{'success': true, 'cmd': 1}, 1),
      isNull,
    );
  });
}
