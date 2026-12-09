import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/sms_api.dart';
import 'package:zlt_x28/http/models/http_response.dart';

void main() {
  const envSessionId = String.fromEnvironment('ZLT_SESSION_ID');
  const envHost = String.fromEnvironment('ZLT_HOST');
  final sessionId = envSessionId.isNotEmpty
      ? envSessionId
      : (Platform.environment['ZLT_SESSION_ID'] ?? '');
  final host = envHost.isNotEmpty
      ? envHost
      : (Platform.environment['ZLT_HOST'] ?? '192.168.70.1');
  final envToken = Platform.environment['ZLT_TOKEN'] ?? '';
  final allowSmsSend = Platform.environment['ZLT_ALLOW_SMS_SEND'] == 'true';
  final smsNumber = Platform.environment['ZLT_SMS_NUMBER'] ?? '';
  final smsText = Platform.environment['ZLT_SMS_TEXT'] ?? '';
  final allowUssd = Platform.environment['ZLT_ALLOW_USSD'] == 'true';
  final ussdCode = Platform.environment['ZLT_USSD_CODE'] ?? '';

  test('SmsApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_sms_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
    final api = SmsApi(client);

    final checks = <String, Future<HttpResponse<dynamic>> Function()>{
      'getSmsInfo': () {
        return api.getSmsInfo();
      },
      'getSmsList(inbox)': () {
        return api.getSmsList(pageNum: 1, subcmd: 0);
      },
      'getSmsList(outbox)': () {
        return api.getSmsList(pageNum: 1, subcmd: 1);
      },
      'getSmsSetting': () {
        return api.getSmsSetting();
      },
      'getPhoneBook': () {
        return api.getPhoneBook(pageNum: 1, perPage: 10);
      },
    };

    final failures = <String>[];
    for (final entry in checks.entries) {
      final res = await entry.value();
      if (res.isSuccess) {
        expect(res.data, isNotNull);
      } else {
        failures.add('${entry.key}: ${res.error?.displayMessage()}');
      }
    }

    expect(failures, isEmpty, reason: failures.join('\n'));

    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  test(
    'SmsApi.sendSms sends SMS',
    () async {
      final dir = Directory.systemTemp.createTempSync('zlt_sms_send_test_');
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
      final api = SmsApi(client);

      final res = await api.sendSms(
        data: <String, dynamic>{
          'number': smsNumber,
          'smsContent': smsText,
          'index': '-1',
        },
      );
      expect(res.isSuccess, isTrue);

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: (allowSmsSend && smsNumber.isNotEmpty && smsText.isNotEmpty)
        ? false
        : 'Set ZLT_ALLOW_SMS_SEND=true, ZLT_SMS_NUMBER, ZLT_SMS_TEXT to run send SMS test.',
  );

  test(
    'SmsApi.sendUssd sends USSD',
    () async {
      final dir = Directory.systemTemp.createTempSync('zlt_ussd_test_');
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
      final api = SmsApi(client);

      final res = await api.sendUssd(
        data: <String, dynamic>{
          'ussdCode': ussdCode,
        },
      );
      expect(res.isSuccess, isTrue);

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: (allowUssd && ussdCode.isNotEmpty)
        ? false
        : 'Set ZLT_ALLOW_USSD=true and ZLT_USSD_CODE to run USSD test.',
  );
}
