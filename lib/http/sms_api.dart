import 'dart:convert';

import 'package:zlt_x28/models/send_sms.dart';
import 'package:zlt_x28/models/send_ussd.dart';
import 'package:zlt_x28/models/sms_info.dart';
import 'package:zlt_x28/models/sms_list.dart';
import 'package:zlt_x28/models/delete_phone_book.dart';
import 'package:zlt_x28/models/phone_book.dart';
import 'package:zlt_x28/models/set_phone_book.dart';
import 'package:zlt_x28/models/sms_setting.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class SmsApi extends RouterApiBase {
  SmsApi(super.client);

  Future<HttpResponse<SmsInfo>> getSmsInfo() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 12, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 12);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.smsInfoResponse(json));
  }

  Future<HttpResponse<SmsList>> getSmsList({
    int pageNum = 1,
    int subcmd = 0,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 12,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 12);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.smsListResponse(json));
  }

  Future<HttpResponse<SmsInfo>> markSmsRead({required String index}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 12,
          method: 'POST',
          extra: <String, dynamic>{'index': index},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 12);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.smsInfoResponse(json));
  }

  Future<HttpResponse<SmsInfo>> deleteSms({required String index}) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 14,
          method: 'POST',
          extra: <String, dynamic>{'index': index, 'subcmd': 0},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 14);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.smsInfoResponse(json));
  }

  Future<HttpResponse<SendSms>> sendSms({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 13, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 13);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sendSmsResponse(json));
  }

  Future<HttpResponse<SendUssd>> sendUssd({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 350, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 350);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.sendUssdResponse(json));
  }

  Future<HttpResponse<SmsSetting>> getSmsSetting() async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(client.commandData(cmd: 16, method: 'GET')),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 16);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.smsSettingResponse(json));
  }

  Future<HttpResponse<SmsSetting>> setSmsSetting({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 16, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 16);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.smsSettingResponse(json));
  }

  Future<HttpResponse<PhoneBook>> getPhoneBook({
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
          cmd: 361,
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
    final failure = routerFailure(response.statusCode ?? 200, json, 361);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.phoneBookResponse(json));
  }

  Future<HttpResponse<SetPhoneBook>> setPhoneBook({
    required Map<String, dynamic> data,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(cmd: 360, method: 'POST', extra: data),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 360);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.setPhoneBookResponse(json));
  }

  Future<HttpResponse<DeletePhoneBook>> deletePhoneBook({
    required String delId,
  }) async {
    final http = await client.dio();
    final response = await http.post(
      BaseHttpClient.cgi,
      data: jsonEncode(
        client.commandData(
          cmd: 362,
          method: 'POST',
          extra: <String, dynamic>{'delId': delId, 'subcmd': 0},
        ),
      ),
    );
    final json = decodeMap(response.data);
    if (json == null) {
      return HttpFailure(
        httpErrorFromResponse(response.statusCode, response.data),
      );
    }
    final failure = routerFailure(response.statusCode ?? 200, json, 362);
    if (failure != null) {
      return HttpFailure(failure);
    }
    return HttpSuccess(parse.deletePhoneBookResponse(json));
  }
}
