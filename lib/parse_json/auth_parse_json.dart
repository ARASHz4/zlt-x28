import 'package:zlt_x28/models/login_result.dart';
import 'package:zlt_x28/models/next_login.dart';
import 'package:zlt_x28/models/reset_login_time.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';
import 'package:flutter/foundation.dart';

class AuthParseJson extends ParseJson {
  NextLogin? nextLoginResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return NextLogin.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  LoginResult? loginResult(
    dynamic data, {
    required String sessionId,
    required String token,
  }) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      final merged = <String, dynamic>{
        ...json,
        if ((json['sessionId'] == null ||
                json['sessionId'].toString().isEmpty) &&
            json['success'] == true)
          'sessionId': sessionId,
        if (token.isNotEmpty &&
            (json['token'] == null || json['token'].toString().isEmpty))
          'token': token,
      };
      return LoginResult.fromJson(merged);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }

  ResetLoginTime? resetLoginTimeResponse(dynamic data) {
    try {
      final json = decode(data);
      if (json == null) {
        return null;
      }
      return ResetLoginTime.fromJson(json);
    } catch (ex) {
      if (kDebugMode) {
        print('parse fail $ex');
      }
      return null;
    }
  }
}
