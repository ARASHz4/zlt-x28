import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zlt_x28/database/session_storage.dart';
import 'package:zlt_x28/database/settings_storage.dart';
import 'package:zlt_x28/http/auth_api.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/models/login_result.dart';
import 'package:zlt_x28/views/login/bloc/login_bloc.dart';

class _NoSessionAuthApi extends AuthApi {
  _NoSessionAuthApi(super.client);

  @override
  Future<HttpResponse<LoginResult?>> login({
    required String username,
    required String password,
    String isAutoUpgrade = '0',
    int subcmd = 0,
  }) async {
    return HttpSuccess(
      LoginResult(raw: const <String, dynamic>{'success': true}),
    );
  }
}

class _GoodAuthApi extends AuthApi {
  _GoodAuthApi(super.client);

  @override
  Future<HttpResponse<LoginResult?>> login({
    required String username,
    required String password,
    String isAutoUpgrade = '0',
    int subcmd = 0,
  }) async {
    return HttpSuccess(
      LoginResult(
        raw: const <String, dynamic>{'success': true},
        success: true,
        sessionId: 'test-session',
        token: 'test-token',
      ),
    );
  }
}

void main() {
  late Directory dir;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('zlt_login_bloc_test_');
    SharedPreferences.setMockInitialValues(<String, Object>{});
    Hive.init(dir.path);
    await Hive.openBox<dynamic>(SessionStorage.boxName);
  });

  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  Future<LoginState> submit(LoginBloc bloc) async {
    final future = bloc.stream.firstWhere((state) {
      return !state.loading && state.errorMessage != null ||
          state.autoNavigateToHome;
    });
    bloc.add(
      const LoginSubmitted(
        host: '192.168.70.1',
        username: 'user',
        password: 'wrong-password',
        languageCode: 'en',
      ),
    );
    return future.timeout(const Duration(seconds: 5));
  }

  test('login without sessionId does not navigate or save session', () async {
    final bloc = LoginBloc(
      settingsStorage: SettingsStorage(),
      sessionStorage: SessionStorage(),
      authApiFactory: (client) {
        return _NoSessionAuthApi(client);
      },
    );
    final state = await submit(bloc);
    expect(state.autoNavigateToHome, isFalse);
    expect(state.errorMessage, isNotNull);
    expect(SessionStorage().read(), isNull);
    await bloc.close();
  });

  test('successful login navigates and saves session', () async {
    final bloc = LoginBloc(
      settingsStorage: SettingsStorage(),
      sessionStorage: SessionStorage(),
      authApiFactory: (client) {
        return _GoodAuthApi(client);
      },
    );
    final state = await submit(bloc);
    expect(state.autoNavigateToHome, isTrue);
    expect(state.errorMessage, isNull);
    expect(SessionStorage().read()?.sessionId, 'test-session');
    await bloc.close();
  });
}
