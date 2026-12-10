import 'package:zlt_x28/models/login_result.dart';
import 'package:zlt_x28/models/next_login.dart';
import 'package:zlt_x28/models/reset_login_time.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class AuthParseJson extends ParseJson {
  NextLogin? nextLoginResponse(dynamic data) {
    try {
      final json = toMap(data);
      if (json == null) {
        return null;
      }
      return NextLogin.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LoginResult? loginResult(
    dynamic data, {
    String fallbackSessionId = '',
    String fallbackToken = '',
  }) {
    try {
      final json = toMap(data);
      if (json == null) {
        return null;
      }
      final merged = <String, dynamic>{
        ...json,
        if ((json['sessionId'] == null ||
                json['sessionId'].toString().isEmpty) &&
            json['success'] == true)
          'sessionId': fallbackSessionId,
        if (fallbackToken.isNotEmpty &&
            (json['token'] == null || json['token'].toString().isEmpty))
          'token': fallbackToken,
      };
      return LoginResult.fromJson(merged);
    } catch (_) {
      return null;
    }
  }

  ResetLoginTime? resetLoginTimeResponse(dynamic data) {
    try {
      final json = toMap(data);
      if (json == null) {
        return null;
      }
      return ResetLoginTime.fromJson(json);
    } catch (_) {
      return null;
    }
  }
}
