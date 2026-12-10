import 'dart:convert';

import 'package:zlt_x28/models/login_result.dart';
import 'package:zlt_x28/models/next_login.dart';
import 'package:zlt_x28/models/reset_login_time.dart';
import 'package:zlt_x28/utils/crypto_utils.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';
import 'package:zlt_x28/parse_json/auth_parse_json.dart';

class AuthApi extends ApiBase {
  AuthApi(super.client);

  final AuthParseJson parse = AuthParseJson();

  Future<HttpResponse<NextLogin?>> getNextLoginTime() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.nextLoginTime.value,
          method: 'GET',
          sessionId: '',
          language: client.language,
        ),
      ),
    );

    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }

    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.nextLoginTime.value,
      notifySessionExpired: false,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }

    return HttpSuccess(parse.nextLoginResponse(response.data));
  }

  Future<HttpResponse<ResetLoginTime?>> resetLoginTime() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.resetLoginTime.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.resetLoginTime.value,
      notifySessionExpired: false,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    final result = parse.resetLoginTimeResponse(response.data);
    final token = result?.token ?? '';
    if (token.isNotEmpty) {
      client.setSession(token: token);
    }
    return HttpSuccess(result);
  }

  Future<HttpResponse<LoginResult?>> login({
    required String username,
    required String password,
  }) async {
    final tokenRes = await getNextLoginTime();
    var token = '';
    if (tokenRes.isSuccess) {
      token = tokenRes.data?.token ?? '';
    }

    final newSessionId =
        CryptoUtils.md5(CryptoUtils.randomHex(16)) +
        CryptoUtils.md5(CryptoUtils.randomHex(16));
    final passwd = CryptoUtils.sha256Hex('$token$password');

    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.login.value,
          method: 'POST',
          sessionId: newSessionId,
          language: client.language,
          extra: <String, dynamic>{
            'username': username,
            'passwd': passwd,
            'isAutoUpgrade': '0',
            'subcmd': 0,
            if (token.isNotEmpty) 'token': token,
          },
        ),
      ),
    );

    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, response.data),
      );
    }

    final failure = routerFailure(
      response.statusCode ?? 1000,
      json,
      Cmd.login.value,
      notifySessionExpired: false,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }

    final result = parse.loginResult(
      response.data,
      sessionId: newSessionId,
      token: token,
    );
    final envelope = parse.commandResult(response.data);
    final loggedIn =
        envelope?.success == true &&
        (result?.sessionId ?? '').isNotEmpty &&
        result?.loginFail != '1' &&
        result?.loginFail2 != '1';
    if (!loggedIn) {
      final parts = <String>[];
      final baseMessage = (envelope?.message ?? '').trim();
      parts.add(baseMessage.isNotEmpty ? baseMessage : 'Login failed');
      final loginFail = result?.loginFail ?? '';
      if (loginFail.isNotEmpty) {
        parts.add('loginFail: $loginFail');
      }
      final loginFail2 = result?.loginFail2 ?? '';
      if (loginFail2.isNotEmpty) {
        parts.add('loginFail2: $loginFail2');
      }
      return HttpFailure(
        HttpError.fromJson(response.statusCode ?? 1000, <String, dynamic>{
          ...json,
          'message': parts.join(' - '),
        }),
      );
    }
    client.setSession(
      sessionId: result?.sessionId,
      language: client.language,
      token: result?.token,
    );

    return HttpSuccess(result);
  }

  Future<HttpError?> logout() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.logout.value, method: 'POST'),
      ),
    );

    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.logout.value,
      notifySessionExpired: false,
    );
  }
}
