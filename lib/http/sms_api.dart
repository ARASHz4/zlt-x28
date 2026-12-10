import 'dart:convert';

import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/sms_list.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/api_base.dart';
import 'package:zlt_x28/http/cmd.dart';
import 'package:zlt_x28/models/sms_info.dart';
import 'package:zlt_x28/models/sms_setting.dart';
import 'package:zlt_x28/models/phone_book.dart';
import 'package:zlt_x28/models/ussd_result.dart';
import 'package:zlt_x28/parse_json/sms_parse_json.dart';

class SmsApi extends ApiBase {
  SmsApi(super.client);

  final SmsParseJson parse = SmsParseJson();

  Future<HttpResponse<SmsInfo?>> getSmsInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: Cmd.sms.value, method: 'GET')),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sms.value,
      parse.smsInfoResponse,
    );
  }

  Future<HttpResponse<SmsList?>> getSmsList({
    int pageNum = 1,
    int subcmd = 0,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sms.value,
          method: 'GET',
          extra: <String, dynamic>{'page_num': pageNum, 'subcmd': subcmd},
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
      Cmd.sms.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.smsListResponse(json));
  }

  Future<HttpError?> markSmsRead({required String index}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sms.value,
          method: 'POST',
          extra: <String, dynamic>{'index': index},
        ),
      ),
    );
    return commandFailure(response.statusCode, response.data, Cmd.sms.value);
  }

  Future<HttpError?> deleteSms({required String index, int subcmd = 0}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.deleteSms.value,
          method: 'POST',
          extra: <String, dynamic>{'index': index, 'subcmd': subcmd},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.deleteSms.value,
    );
  }

  Future<HttpError?> sendSms({
    required String phone,
    required String message,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sendSms.value,
          method: 'POST',
          extra: <String, dynamic>{
            'phoneNo': phone,
            'content': base64Encode(utf8.encode(message)),
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.sendSms.value,
    );
  }

  Future<HttpResponse<CommandResult?>> sendUssd({required String code}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sendUssd.value,
          method: 'POST',
          extra: <String, dynamic>{'ussd_code': code, 'subcmd': '0'},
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
      Cmd.sendUssd.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<UssdResult?>> getUssdResult() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sendUssd.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.sendUssd.value,
      parse.ussdResultResponse,
    );
  }

  Future<HttpResponse<CommandResult?>> cancelUssd() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sendUssd.value,
          method: 'POST',
          extra: <String, dynamic>{'subcmd': '1'},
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
      Cmd.sendUssd.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<SmsSetting?>> getSmsSetting() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.smsSetting.value, method: 'GET'),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.smsSetting.value,
      parse.smsSettingResponse,
    );
  }

  Future<HttpError?> setSmsSetting({required SmsSetting data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.smsSetting.value,
          method: 'POST',
          // Mirrors the panel: only smsSw/maxSize always, dmCsca only
          // when the SMSC field is editable (smscSw == '1'); smscSw and
          // the app-only redirect fields are never sent.
          extra: <String, dynamic>{
            'smsSw': data.smsSw ?? '0',
            'maxSize': data.maxSize ?? '',
            if (data.smscSw == '1') 'dmCsca': data.dmCsca ?? '',
          },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.smsSetting.value,
    );
  }

  Future<HttpResponse<PhoneBook?>> getPhoneBook({
    int pageNum = 1,
    String? group,
  }) async {
    final http = await client.dio();
    final extra = <String, dynamic>{
      'subcmd': group == null ? 0 : 1,
      'per_page': 10,
      'page_num': pageNum,
    };
    if (group != null) {
      extra['group'] = group;
    }
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.phoneBook.value,
          method: 'GET',
          extra: extra,
        ),
      ),
    );
    return modelResponse(
      response.statusCode,
      response.data,
      Cmd.phoneBook.value,
      parse.phoneBookResponse,
    );
  }

  Future<HttpError?> setPhoneBook({
    required int subcmd,
    required PhoneBookEntry data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.phoneBookSave.value,
          method: 'POST',
          extra: <String, dynamic>{...data.toJson(), 'subcmd': subcmd},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.phoneBookSave.value,
    );
  }

  Future<HttpError?> deletePhoneBook({required String delId}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.deletePhoneBook.value,
          method: 'POST',
          extra: <String, dynamic>{'delId': delId, 'subcmd': 0},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.deletePhoneBook.value,
    );
  }

  Future<HttpError?> deletePhoneBookAll({String? group}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.deletePhoneBook.value,
          method: 'POST',
          extra: group == null
              ? <String, dynamic>{'subcmd': 2, 'del_all_location': 1}
              : <String, dynamic>{
                  'subcmd': 1,
                  'group': group,
                  'del_all_location': 3,
                },
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.deletePhoneBook.value,
    );
  }
}
