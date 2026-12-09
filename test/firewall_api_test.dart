import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/firewall_api.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/network_api.dart';

void main() {
  const envSessionId = String.fromEnvironment('ZLT_SESSION_ID');
  const envHost = String.fromEnvironment('ZLT_HOST');
  final sessionId = envSessionId.isNotEmpty
      ? envSessionId
      : (Platform.environment['ZLT_SESSION_ID'] ?? '');
  final host = envHost.isNotEmpty
      ? envHost
      : (Platform.environment['ZLT_HOST'] ?? '192.168.70.1');

  test('FirewallApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_firewall_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN');
    final api = FirewallApi(client);
    final networkApi = NetworkApi(client);

    final checks = <String, Future<HttpResponse<dynamic>> Function()>{
      'getFirewallSwitch': () {
        return api.getFirewallSwitch();
      },
      'getDmz': () {
        return api.getDmz();
      },
      'getRemoteWebPort': () {
        return api.getRemoteWebPort();
      },
      'getUpnpStatus': () {
        return api.getUpnpStatus();
      },
      'getDdos': () {
        return api.getDdos();
      },
      'getSimpleAccess': () {
        return api.getSimpleAccess();
      },
      'getParentControl': () {
        return api.getParentControl();
      },
      'getPortForward': () {
        return api.getPortForward();
      },
      'getSystemPort': () {
        return api.getSystemPort();
      },
      'getIpPortFilter': () {
        return api.getIpPortFilter();
      },
      'getMacFilterRules': () {
        return api.getMacFilterRules();
      },
      'getPortFilter': () {
        return api.getPortFilter();
      },
      'getUrlFilter': () {
        return api.getUrlFilter();
      },
      'getIpMacBinding': () {
        return networkApi.getIpMacBinding();
      },
      'getSpeedLimit': () {
        return api.getSpeedLimit();
      },
      'getGameTraffic': () {
        return api.getGameTraffic();
      },
      'getDefaultFilter': () {
        return api.getDefaultFilter();
      },
      'getMacDefaultFilter': () {
        return api.getMacDefaultFilter();
      },
      'getUrlDefaultFilter': () {
        return api.getUrlDefaultFilter();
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
