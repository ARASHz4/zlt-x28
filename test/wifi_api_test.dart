import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/wifi_api.dart';
import 'package:zlt_x28/http/models/http_response.dart';

Map<String, dynamic> withoutMeta(Map<String, dynamic> raw) {
  final result = <String, dynamic>{};
  for (final entry in raw.entries) {
    if (entry.key == 'success' ||
        entry.key == 'cmd' ||
        entry.key == 'message') {
      continue;
    }
    result[entry.key] = entry.value;
  }
  return result;
}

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

  final allowStateChanging =
      Platform.environment['ZLT_ALLOW_STATE_CHANGING'] == 'true';

  test('WifiApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_wifi_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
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

  test(
    'WifiApi setters round-trip current values',
    () async {
      final dir = Directory.systemTemp.createTempSync('zlt_wifi_state_test_');
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
      final api = WifiApi(client);

      final failures = <String>[];

      Future<void> check(
        String name,
        Future<HttpResponse<dynamic>> Function() action,
      ) async {
        final res = await action();
        if (res.isFailure) {
          failures.add('$name: ${res.error?.displayMessage()}');
        }
      }

      final wireless = await api.getWirelessConfig();
      if (wireless.isSuccess) {
        await check('setWirelessConfig', () {
          return api.setWirelessConfig(
            data: withoutMeta(wireless.data!.toJson()),
          );
        });
      }
      for (final subcmd in <int>[1, 2, 3]) {
        final slot = await api.getWirelessConfig(subcmd: subcmd);
        if (slot.isSuccess) {
          await check('setWirelessConfig(subcmd:$subcmd)', () {
            final data = withoutMeta(slot.data!.toJson());
            data['subcmd'] = subcmd;
            return api.setWirelessConfig(data: data);
          });
        }
      }
      final main5g = await api.getWireless5gConfig(subcmd: 0);
      if (main5g.isSuccess) {
        await check('setWireless5gConfig(subcmd:0)', () {
          final data = withoutMeta(main5g.data!.toJson());
          data['subcmd'] = 0;
          return api.setWireless5gConfig(data: data);
        });
      }
      for (final subcmd in <int>[1, 2, 3]) {
        final slot = await api.getWireless5gConfig(subcmd: subcmd);
        if (slot.isSuccess) {
          await check('setWireless5gConfig(subcmd:$subcmd)', () {
            final data = withoutMeta(slot.data!.toJson());
            data['subcmd'] = subcmd;
            return api.setWireless5gConfig(data: data);
          });
        }
      }
      final advance24 = await api.getWirelessAdvance();
      if (advance24.isSuccess) {
        await check('setWirelessAdvance', () {
          return api.setWirelessAdvance(
            data: withoutMeta(advance24.data!.toJson()),
          );
        });
      }
      final advance5g = await api.getWireless5gAdvance();
      if (advance5g.isSuccess) {
        await check('setWireless5gAdvance', () {
          return api.setWireless5gAdvance(
            data: withoutMeta(advance5g.data!.toJson()),
          );
        });
      }
      final tpc = await api.getWlan5gTpc();
      if (tpc.isSuccess) {
        await check('setWlan5gTpc', () {
          return api.setWlan5gTpc(
            data: <String, dynamic>{
              'tpcSwitch': tpc.data!.toJson()['tpcSwitch']?.toString() ?? '0',
            },
          );
        });
      }
      final wps = await api.getWpsConfig(subcmd: 0);
      if (wps.isSuccess) {
        await check('setWpsConfig', () {
          return api.setWpsConfig(
            data: <String, dynamic>{
              'wlan2g_wps_switch':
                  wps.data!.toJson()['wlan2g_wps_switch']?.toString() ?? '0',
              'subcmd': 0,
            },
          );
        });
      }
      for (final subcmd in <String>['1', '0']) {
        final filter = await api.getMacFilter(subcmd: subcmd);
        if (filter.isSuccess) {
          await check('setMacFilter($subcmd)', () {
            final raw = filter.data!.toJson();
            final datas = raw['datas'];
            return api.setMacFilter(
              subcmd: subcmd,
              datas: datas is Map<String, dynamic>
                  ? datas
                  : <String, dynamic>{
                      'macfilter': 'close',
                      'maclist': <dynamic>[],
                    },
            );
          });
        }
      }

      expect(failures, isEmpty, reason: failures.join('\n'));

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: allowStateChanging ? false : 'Set ZLT_ALLOW_STATE_CHANGING=true to run Wi-Fi setter round-trip tests.',
  );
}
