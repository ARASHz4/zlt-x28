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

    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.nextLoginTime.value,
      parse.nextLoginResponse,
      notifySessionExpired: false,
    );
  }

  Future<HttpResponse<ResetLoginTime?>> resetLoginTime() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.resetLoginTime.value, method: 'GET'),
      ),
    );
    final res = modelResponse(
      response.statusCode,
      response.data,
      Cmd.resetLoginTime.value,
      parse.resetLoginTimeResponse,
      notifySessionExpired: false,
    );
    if (res.isSuccess) {
      final token = res.data?.token ?? '';
      if (token.isNotEmpty) {
        client.setSession(token: token);
      }
    }
    return res;
  }

  Future<HttpResponse<LoginResult?>> login({
    required String username,
    required String password,
    String isAutoUpgrade = '0',
    int subcmd = 0,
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
            'isAutoUpgrade': isAutoUpgrade,
            'subcmd': subcmd,
            if (token.isNotEmpty) 'token': token,
          },
        ),
      ),
    );

    final failure = parse.failureFor(
      response.data,
      response.statusCode,
      Cmd.login.value,
      notifySessionExpired: false,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }

    final result = parse.loginResult(
      response.data,
      fallbackSessionId: newSessionId,
      fallbackToken: token,
    );
    final envelope = parse.commandResult(response.data);
    final loggedIn =
        envelope?.success == true &&
        (result?.sessionId ?? '').isNotEmpty &&
        result?.loginFail != '1' &&
        result?.loginFail2 != '1';
    if (!loggedIn) {
      final message = envelope?.message ?? '';
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, <String, dynamic>{
          ...parse.toMap(response.data) ?? const <String, dynamic>{},
          'message': message.isNotEmpty ? message : 'Login failed',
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
