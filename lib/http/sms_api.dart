import 'dart:convert';

import 'package:zlt_x28/models/command_result.dart';
import 'package:zlt_x28/models/sms_list.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';
import 'package:zlt_x28/http/router_cmd.dart';

class SmsApi extends RouterApiBase {
  SmsApi(super.client);

  Future<HttpResponse<CommandResult?>> getSmsInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.sms.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.sms.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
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
          cmd: RouterCmd.sms.value,
          method: 'GET',
          extra: <String, dynamic>{'page_num': pageNum, 'subcmd': subcmd},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.sms.value,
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
          cmd: RouterCmd.sms.value,
          method: 'POST',
          extra: <String, dynamic>{'index': index},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.sms.value,
    );
  }

  Future<HttpError?> deleteSms({required String index}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.deleteSms.value,
          method: 'POST',
          extra: <String, dynamic>{'index': index, 'subcmd': 0},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.deleteSms.value,
    );
  }

  Future<HttpError?> sendSms({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.sendSms.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.sendSms.value,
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
          cmd: RouterCmd.sendUssd.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.sendUssd.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpResponse<CommandResult?>> getSmsSetting() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: RouterCmd.smsSetting.value, method: 'GET'),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.smsSetting.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setSmsSetting({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.smsSetting.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.smsSetting.value,
    );
  }

  Future<HttpResponse<CommandResult?>> getPhoneBook({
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
          cmd: RouterCmd.phoneBook.value,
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
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(
      response.statusCode ?? 200,
      json,
      RouterCmd.phoneBook.value,
    );
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.commandResult(json));
  }

  Future<HttpError?> setPhoneBook({required Map<String, dynamic> data}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.phoneBookSave.value,
          method: 'POST',
          extra: data,
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.phoneBookSave.value,
    );
  }

  Future<HttpError?> deletePhoneBook({required String delId}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: RouterCmd.deletePhoneBook.value,
          method: 'POST',
          extra: <String, dynamic>{'delId': delId, 'subcmd': 0},
        ),
      ),
    );
    return commandFailure(
      response.statusCode,
      response.data,
      RouterCmd.deletePhoneBook.value,
    );
  }
}
