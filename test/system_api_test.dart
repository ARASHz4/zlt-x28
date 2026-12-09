import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/system_api.dart';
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
  final allowReboot = Platform.environment['ZLT_ALLOW_REBOOT'] == 'true';

  test('SystemApi read/custom endpoint', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_system_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN');
    final api = SystemApi(client);

    final checks = <String, Future<HttpResponse<dynamic>> Function()>{
      'sendCommand(cmd:113)': () {
        return api.sendCommand(cmd: 113, method: 'GET');
      },
      'getDateTime': () {
        return api.getDateTime();
      },
      'getDstSettings': () {
        return api.getDstSettings();
      },
      'getAdbSwitch': () {
        return api.getAdbSwitch();
      },
      'getModemLogSwitch': () {
        return api.getModemLogSwitch();
      },
      'getCommLogBackup': () {
        return api.getCommLogBackup();
      },
      'getUnormalReboot': () {
        return api.getUnormalReboot();
      },
      'getTr069LogSwitch': () {
        return api.getTr069LogSwitch();
      },
      'getSfpIpa': () {
        return api.getSfpIpa();
      },
      'getLightsOut': () {
        return api.getLightsOut();
      },
      'getWifiSchedule': () {
        return api.getWifiSchedule();
      },
      'getRestartTimer': () {
        return api.getRestartTimer();
      },
      'getLogInfo': () {
        return api.getLogInfo();
      },
      'getRemoteCapture': () {
        return api.getRemoteCapture();
      },
      'getSelfCheck': () {
        return api.getSelfCheck();
      },
      'getAutoUpgrade': () {
        return api.getAutoUpgrade();
      },
      'getDetectionVersion': () {
        return api.getDetectionVersion();
      },
      'getFota': () {
        return api.getFota();
      },
      'getSysLog': () {
        return api.getSysLog();
      },
      'getMultiApn': () {
        return api.getMultiApn();
      },
      'getApnInfoProcess': () {
        return api.getApnInfoProcess();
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
    'SystemApi.rebootDevice reboots router',
    () async {
      final dir = Directory.systemTemp.createTempSync('zlt_system_reboot_test_');
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN');
      final api = SystemApi(client);

      final res = await api.rebootDevice();
      expect(res.isSuccess, isTrue);

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: allowReboot
        ? false
        : 'Set ZLT_ALLOW_REBOOT=true to run reboot test (will reboot device).',
  );
}
