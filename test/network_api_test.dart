import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/network_api.dart';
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
  final allowStateChanging = Platform.environment['ZLT_ALLOW_STATE_CHANGING'] == 'true';

  test('NetworkApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_network_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN');
    final api = NetworkApi(client);

    final checks = <String, Future<HttpResponse<dynamic>> Function()>{
      'getWanInfo': () {
        return api.getWanInfo();
      },
      'getLanInfo': () {
        return api.getLanInfo();
      },
      'getLteStatus': () {
        return api.getLteStatus();
      },
      'getApnConfig': () {
        return api.getApnConfig();
      },
      'getDataSwitch': () {
        return api.getDataSwitch();
      },
      'getDataRoaming': () {
        return api.getDataRoaming();
      },
      'getDhcpConfig': () {
        return api.getDhcpConfig();
      },
      'getMultiDhcpConfig': () {
        return api.getMultiDhcpConfig();
      },
      'getVlanConfig': () {
        return api.getVlanConfig();
      },
      'getStaticLease': () {
        return api.getStaticLease();
      },
      'getIpMacBinding': () {
        return api.getIpMacBinding();
      },
      'getRouteTable': () {
        return api.getRouteTable();
      },
      'getNetworkSetMode': () {
        return api.getNetworkSetMode();
      },
      'getTrafficLimit': () {
        return api.getTrafficLimit();
      },
      'getBroadbandConfig': () {
        return api.getBroadbandConfig();
      },
      'getMultiWanConfig': () {
        return api.getMultiWanConfig();
      },
      'getNetworkModeSwitch': () {
        return api.getNetworkModeSwitch();
      },
      'getWanLinkDetect': () {
        return api.getWanLinkDetect();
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

    // Known device/firmware variances observed previously.
    final filtered = failures.where((msg) {
      if (msg.startsWith('getWanInfo:') && msg.contains("Parameters of the CMD can't identify")) {
        return false;
      }
      if (msg.startsWith('getLteStatus:') && msg.contains('timeout')) {
        return false;
      }
      return true;
    }).toList();

    expect(filtered, isEmpty, reason: failures.join('\n'));

    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  test(
    'NetworkApi state-changing endpoints',
    () async {
      final dir = Directory.systemTemp.createTempSync('zlt_network_api_state_test_');
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN');
      final api = NetworkApi(client);

      final connectRes = await api.connectNetwork();
      expect(connectRes.isSuccess, isTrue);
      final disconnectRes = await api.disconnectNetwork();
      expect(disconnectRes.isSuccess, isTrue);

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: allowStateChanging
        ? false
        : 'Set ZLT_ALLOW_STATE_CHANGING=true to run state-changing network tests.',
  );
}
