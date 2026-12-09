import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/advance_api.dart';
import 'package:zlt_x28/http/base_http_client.dart';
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

  test('AdvanceApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_advance_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN');
    final api = AdvanceApi(client);

    final checks = <String, Future<HttpResponse<dynamic>> Function()>{
      'getDisplaySolution': () {
        return api.getDisplaySolution();
      },
      'getUeConfig': () {
        return api.getUeConfig();
      },
      'getRsrpThreshold': () {
        return api.getRsrpThreshold();
      },
      'getWarmControl': () {
        return api.getWarmControl();
      },
      'getSleepSettings': () {
        return api.getSleepSettings();
      },
      'getSnmp': () {
        return api.getSnmp();
      },
      'getTr069': () {
        return api.getTr069();
      },
      'getTr369': () {
        return api.getTr369();
      },
      'getPortal': () {
        return api.getPortal();
      },
      'getOneNet': () {
        return api.getOneNet();
      },
      'getDmPlatform': () {
        return api.getDmPlatform();
      },
      'getTelecomDm': () {
        return api.getTelecomDm();
      },
      'getLinkDm': () {
        return api.getLinkDm();
      },
      'getMqttSettings': () {
        return api.getMqttSettings();
      },
      'getIpPassthrough': () {
        return api.getIpPassthrough();
      },
      'getMultiIpPassthrough': () {
        return api.getMultiIpPassthrough();
      },
      'getDdns': () {
        return api.getDdns();
      },
      'getSipAlg': () {
        return api.getSipAlg();
      },
      'getPciLock': () {
        return api.getPciLock();
      },
      'getAntennaStatus': () {
        return api.getAntennaStatus();
      },
      'getVpnGeneric': () {
        return api.getVpnGeneric();
      },
      'getL2tpv3': () {
        return api.getL2tpv3();
      },
      'getGre': () {
        return api.getGre();
      },
      'getIpsec': () {
        return api.getIpsec();
      },
      'getIpsecStatus': () {
        return api.getIpsecStatus();
      },
      'getVxlan': () {
        return api.getVxlan();
      },
      'getVoiceAdvance': () {
        return api.getVoiceAdvance();
      },
      'getVoiceBasic': () {
        return api.getVoiceBasic();
      },
      'getVoipAdvance': () {
        return api.getVoipAdvance();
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
