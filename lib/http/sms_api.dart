import 'dart:convert';

import 'package:zlt_x28/models/send_sms_response.dart';
import 'package:zlt_x28/models/send_ussd_response.dart';
import 'package:zlt_x28/models/sms_info_response.dart';
import 'package:zlt_x28/models/sms_list_response.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/router_api_base.dart';

class SmsApi extends RouterApiBase {
  SmsApi(super.client);

  Future<HttpResponse<SmsInfoResponse>> getSmsInfo() async {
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

  Future<HttpResponse<SmsListResponse>> getSmsList({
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

  Future<HttpResponse<SmsInfoResponse>> markSmsRead({
    required String index,
  }) async {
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

  Future<HttpResponse<SmsInfoResponse>> deleteSms({
    required String index,
  }) async {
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

  Future<HttpResponse<SendSmsResponse>> sendSms({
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

  Future<HttpResponse<SendUssdResponse>> sendUssd({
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
}
