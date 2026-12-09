import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/auth_api.dart';
import 'package:zlt_x28/http/base_http_client.dart';

void main() {
  const envSessionId = String.fromEnvironment('ZLT_SESSION_ID');
  const envHost = String.fromEnvironment('ZLT_HOST');
  final sessionId = envSessionId.isNotEmpty
      ? envSessionId
      : (Platform.environment['ZLT_SESSION_ID'] ?? '');
  final host = envHost.isNotEmpty
      ? envHost
      : (Platform.environment['ZLT_HOST'] ?? '192.168.70.1');
  final username = Platform.environment['ZLT_USERNAME'] ?? '';
  final password = Platform.environment['ZLT_PASSWORD'] ?? '';
  final allowLogout = Platform.environment['ZLT_ALLOW_LOGOUT'] == 'true';

  test('AuthApi.getNextLoginTime returns token', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_auth_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    final api = AuthApi(client);
    final res = await api.getNextLoginTime();

    expect(res.isSuccess, isTrue);
    expect(res.data?.token, isNotNull);
    expect((res.data?.token ?? '').isNotEmpty, isTrue);

    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  test('AuthApi.resetLoginTime returns refreshed token', () async {
    final envToken = Platform.environment['ZLT_TOKEN'] ?? '';
    if (sessionId.isEmpty || envToken.isEmpty) {
      markTestSkipped(
        'Set ZLT_SESSION_ID and ZLT_TOKEN to run resetLoginTime test.',
      );
      return;
    }
    final dir = Directory.systemTemp.createTempSync('zlt_auth_reset_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, token: envToken);
    final api = AuthApi(client);
    final res = await api.resetLoginTime();

    expect(res.isSuccess, isTrue, reason: res.error?.displayMessage());
    expect((res.data?.token ?? '').isNotEmpty, isTrue);
    expect(client.token, res.data!.token);

    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  test(
    'AuthApi.login works with provided credentials',
    () async {
      final dir = Directory.systemTemp.createTempSync('zlt_auth_login_test_');
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(language: 'EN');
      final api = AuthApi(client);
      final res = await api.login(username: username, password: password);

      expect(res.isSuccess, isTrue);
      expect(res.data?.success, isTrue);
      expect((res.data?.sessionId ?? '').isNotEmpty, isTrue);

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: (username.isEmpty || password.isEmpty)
        ? 'Set ZLT_USERNAME and ZLT_PASSWORD to run login test.'
        : false,
  );

  test(
    'AuthApi.logout logs out current session',
    () async {
      final dir = Directory.systemTemp.createTempSync('zlt_auth_logout_test_');
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN');
      final api = AuthApi(client);
      final res = await api.logout();

      expect(res.isSuccess, isTrue);

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: (!allowLogout || sessionId.isEmpty)
        ? 'Set ZLT_ALLOW_LOGOUT=true and ZLT_SESSION_ID to run logout test.'
        : false,
  );
}
