import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/session_guard.dart';

void main() {
  final base = ApiBase(BaseHttpClient(host: '127.0.0.1'));

  setUp(() {
    SessionGuard.reset();
  });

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

  test('only explicit success true passes; missing success fails', () {
    expect(
      base.routerFailure(200, <String, dynamic>{
        'success': true,
        'cmd': 999,
      }, 999),
      isNull,
    );
    expect(
      base.routerFailure(200, <String, dynamic>{'cmd': 999}, 999),
      isNotNull,
    );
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
  test('auth error notifies session expiry by default', () async {
    var notified = false;
    final sub = SessionGuard.onExpired.listen((_) {
      notified = true;
    });
    base.routerFailure(200, <String, dynamic>{
      'success': false,
      'message': 'NO_AUTH',
    }, 100);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await sub.cancel();
    expect(notified, isTrue);
  });

  test('auth error with notifySessionExpired=false does not notify', () async {
    var notified = false;
    final sub = SessionGuard.onExpired.listen((_) {
      notified = true;
    });
    final error = base.routerFailure(
      200,
      <String, dynamic>{'success': false, 'message': 'NO_AUTH'},
      100,
      notifySessionExpired: false,
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await sub.cancel();
    expect(error, isNotNull);
    expect(notified, isFalse);
  });
}
