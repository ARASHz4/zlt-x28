import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/radio_api.dart';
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
  final allowStateChanging = Platform.environment['ZLT_ALLOW_STATE_CHANGING'] == 'true';

  test('RadioApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_radio_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
    final api = RadioApi(client);

    final checks = <String, Future<HttpResponse<dynamic>> Function()>{
      'getNetworkSignal': () {
        return api.getNetworkSignal();
      },
      'getNetworkMode': () {
        return api.getNetworkMode();
      },
      'getBandLock': () {
        return api.getBandLock();
      },
      'getCellLock': () {
        return api.getCellLock();
      },
      'getPlmnScanList': () {
        return api.getPlmnScanList();
      },
      'getPlmnLock': () {
        return api.getPlmnLock();
      },
      'getSimStatus': () {
        return api.getSimStatus();
      },
      'getUnlockSim': () {
        return api.getUnlockSim();
      },
      'getNeighborCells': () {
        return api.getNeighborCells();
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
    'RadioApi state-changing endpoints',
    () async {
      final dir = Directory.systemTemp.createTempSync('zlt_radio_state_test_');
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
      final api = RadioApi(client);

      // Intentionally conservative: only AT command query by default.
      final atRes = await api.sendAtCommand(atCommand: 'AT+COPS?');
      expect(atRes.isSuccess, isTrue);

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: allowStateChanging
        ? false
        : 'Set ZLT_ALLOW_STATE_CHANGING=true to run state-changing radio tests.',
  );
}
