import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/firewall_api.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/http/network_api.dart';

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

List<dynamic> _datasOf(Map<String, dynamic> raw) {
  final datas = raw['datas'];
  if (datas is List) {
    return datas;
  }
  return <dynamic>[];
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

  test('FirewallApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_firewall_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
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

  test(
    'FirewallApi setters round-trip current values',
    () async {
      final dir = Directory.systemTemp.createTempSync(
        'zlt_firewall_state_test_',
      );
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
      final api = FirewallApi(client);
      final networkApi = NetworkApi(client);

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

      final fw = await api.getFirewallSwitch();
      if (fw.isSuccess) {
        await check('setFirewallSwitch', () {
          return api.setFirewallSwitch(
            data: <String, dynamic>{
              'fw_switch': fw.data!.toJson()['fw_switch']?.toString() ?? '1',
            },
          );
        });
      }
      final dmz = await api.getDmz();
      if (dmz.isSuccess) {
        await check('setDmz', () {
          return api.setDmz(
            data: <String, dynamic>{
              'enabled': dmz.data!.toJson()['enabled']?.toString() ?? '0',
              'ip': dmz.data!.toJson()['ip']?.toString() ?? '',
            },
          );
        });
      }
      final remote = await api.getRemoteWebPort();
      if (remote.isSuccess) {
        await check('setRemoteWebPort', () {
          return api.setRemoteWebPort(data: withoutMeta(remote.data!.toJson()));
        });
      }
      final upnp = await api.getUpnpStatus();
      if (upnp.isSuccess) {
        await check('setUpnpStatus', () {
          return api.setUpnpStatus(
            data: <String, dynamic>{
              'upnpSwitch':
                  upnp.data!.toJson()['upnpSwitch']?.toString() ?? '0',
            },
          );
        });
      }
      final ddos = await api.getDdos();
      if (ddos.isSuccess) {
        await check('setDdos', () {
          return api.setDdos(data: withoutMeta(ddos.data!.toJson()));
        });
      }
      final simple = await api.getSimpleAccess();
      if (simple.isSuccess) {
        await check('setSimpleAccess', () {
          return api.setSimpleAccess(data: withoutMeta(simple.data!.toJson()));
        });
      }
      final parent = await api.getParentControl();
      if (parent.isSuccess) {
        await check('setParentControl', () {
          return api.setParentControl(
            data: <String, dynamic>{
              'enable': parent.data!.toJson()['enable']?.toString() ?? '0',
            },
          );
        });
      }

      final portForward = await api.getPortForward();
      if (portForward.isSuccess) {
        await check('setPortForward', () {
          return api.setPortForward(
            datas: _datasOf(portForward.data!.toJson()),
          );
        });
      }
      final ipPort = await api.getIpPortFilter();
      if (ipPort.isSuccess) {
        await check('setIpPortFilter', () {
          return api.setIpPortFilter(datas: _datasOf(ipPort.data!.toJson()));
        });
      }
      final macRules = await api.getMacFilterRules();
      if (macRules.isSuccess) {
        await check('setMacFilterRules', () {
          return api.setMacFilterRules(
            datas: _datasOf(macRules.data!.toJson()),
          );
        });
      }
      final portFilter = await api.getPortFilter();
      if (portFilter.isSuccess) {
        await check('setPortFilter', () {
          return api.setPortFilter(datas: _datasOf(portFilter.data!.toJson()));
        });
      }
      final urlFilter = await api.getUrlFilter();
      if (urlFilter.isSuccess) {
        await check('setUrlFilter', () {
          return api.setUrlFilter(datas: _datasOf(urlFilter.data!.toJson()));
        });
      }
      final binding = await networkApi.getIpMacBinding();
      if (binding.isSuccess) {
        await check('setIpMacBinding', () {
          return networkApi.setIpMacBinding(
            datas: _datasOf(binding.data!.toJson()),
          );
        });
      }
      final speed = await api.getSpeedLimit();
      if (speed.isSuccess) {
        await check('setSpeedLimit', () {
          return api.setSpeedLimit(datas: _datasOf(speed.data!.toJson()));
        });
      }
      final game = await api.getGameTraffic();
      if (game.isSuccess) {
        await check('setGameTraffic', () {
          return api.setGameTraffic(datas: _datasOf(game.data!.toJson()));
        });
      }
      final defaults = await api.getDefaultFilter();
      if (defaults.isSuccess) {
        await check('setDefaultFilter', () {
          return api.setDefaultFilter(datas: _datasOf(defaults.data!.toJson()));
        });
      }
      final macDefaults = await api.getMacDefaultFilter();
      if (macDefaults.isSuccess) {
        await check('setMacDefaultFilter', () {
          return api.setMacDefaultFilter(
            datas: _datasOf(macDefaults.data!.toJson()),
          );
        });
      }
      final urlDefaults = await api.getUrlDefaultFilter();
      if (urlDefaults.isSuccess) {
        await check('setUrlDefaultFilter', () {
          return api.setUrlDefaultFilter(
            datas: _datasOf(urlDefaults.data!.toJson()),
          );
        });
      }
      await check('applyFilter', () {
        return api.applyFilter();
      });

      expect(failures, isEmpty, reason: failures.join('\n'));

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: allowStateChanging ? false : 'Set ZLT_ALLOW_STATE_CHANGING=true to run firewall setter round-trip tests.',
  );
}
