import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/router_api_base.dart';

void main() {
  final base = RouterApiBase(BaseHttpClient(host: '127.0.0.1'));

  test('success false variants are failures', () {
    final cases = <Object?>[false, 'false', 'FALSE', 'False', 0, '0'];
    for (final success in cases) {
      final error = base.routerFailure(200, <String, dynamic>{
        'success': success,
        'cmd': 999,
      }, 999);
      expect(error, isNotNull, reason: 'success=$success must be a failure');
    }
  });

  test('success true and missing success are not explicit failures', () {
    expect(
      base.routerFailure(200, <String, dynamic>{
        'success': true,
        'cmd': 999,
      }, 999),
      isNull,
    );
    expect(base.routerFailure(200, <String, dynamic>{'cmd': 999}, 999), isNull);
  });

  test('auth and http errors are failures', () {
    expect(
      base.routerFailure(200, <String, dynamic>{
        'success': true,
        'message': 'NO_AUTH',
      }, 999),
      isNotNull,
    );
    expect(
      base.routerFailure(500, <String, dynamic>{'success': true}, 999),
      isNotNull,
    );
  });
}
