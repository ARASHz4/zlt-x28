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

  Future<HttpError?> deleteSms({required String index}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.deleteSms.value,
          method: 'POST',
          extra: <String, dynamic>{'index': index, 'subcmd': 0},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.deleteSms.value,
    );
  }

  Future<HttpError?> sendSms({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: Cmd.sendSms.value, method: 'POST', extra: data),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      Cmd.sendSms.value,
    );
  }

  Future<HttpResponse<CommandResult?>> sendUssd({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.sendUssd.value,
          method: 'POST',
          extra: data,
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

  Future<HttpError?> setSmsSetting({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.smsSetting.value,
          method: 'POST',
          extra: data,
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
    int subcmd = 0,
    int perPage = 10,
    int pageNum = 1,
    String? group,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.phoneBook.value,
          method: 'GET',
          extra: <String, dynamic>{
            'subcmd': subcmd,
            'per_page': perPage,
            'page_num': pageNum,
            'group': ?group,
          },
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

  Future<HttpError?> setPhoneBook({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: Cmd.phoneBookSave.value,
          method: 'POST',
          extra: data,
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
}
