import 'package:zlt_x28/models/login_result.dart';
import 'package:zlt_x28/models/next_login.dart';
import 'package:zlt_x28/models/reset_login_time.dart';
import 'package:zlt_x28/parse_json/parse_json.dart';

class AuthParseJson extends ParseJson {
  NextLogin? nextLoginResponse(Map<String, dynamic> json) {
    try {
      return NextLogin.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  LoginResult? loginResult(Map<String, dynamic> json) {
    try {
      return LoginResult.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  ResetLoginTime? resetLoginTimeResponse(Map<String, dynamic> json) {
    try {
      return ResetLoginTime.fromJson(json);
    } catch (_) {
      return null;
    }
  }
}
