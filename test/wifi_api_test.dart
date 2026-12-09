import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/wifi_api.dart';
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

  test('WifiApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_wifi_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN');
    final api = WifiApi(client);

    final checks = <String, Future<HttpResponse<dynamic>> Function()>{
      'getWifiInfo': () {
        return api.getWifiInfo();
      },
      'getWifi5gInfo': () {
        return api.getWifi5gInfo();
      },
      'getWirelessConfig': () {
        return api.getWirelessConfig();
      },
      'getWirelessConfig(subcmd:1)': () {
        return api.getWirelessConfig(subcmd: 1);
      },
      'getWireless5gConfig(subcmd:0)': () {
        return api.getWireless5gConfig(subcmd: 0);
      },
      'getWireless5gConfig(subcmd:1)': () {
        return api.getWireless5gConfig(subcmd: 1);
      },
      'getWirelessAdvance': () {
        return api.getWirelessAdvance();
      },
      'getWireless5gAdvance': () {
        return api.getWireless5gAdvance();
      },
      'getWlan5gTpc': () {
        return api.getWlan5gTpc();
      },
      'getWpsConfig': () {
        return api.getWpsConfig(subcmd: 0);
      },
      'getMacFilter(2.4G)': () {
        return api.getMacFilter(subcmd: '1');
      },
      'getMacFilter(5G)': () {
        return api.getMacFilter(subcmd: '0');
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
}
