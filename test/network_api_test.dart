import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/models/dhcp_config.dart';
import 'package:zlt_x28/models/multi_dhcp_config.dart';
import 'package:zlt_x28/models/vlan_config.dart';
import 'package:zlt_x28/models/traffic_limit.dart';
import 'package:zlt_x28/models/broadband_config.dart';
import 'package:zlt_x28/models/multi_wan_config.dart';
import 'package:zlt_x28/models/network_mode_switch.dart';
import 'package:zlt_x28/models/wan_link_detect.dart';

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

  test('NetworkApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_network_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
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
      if (msg.startsWith('getLteStatus:') &&
          (msg.contains('timeout') || msg.contains('Request failed'))) {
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
      final dir = Directory.systemTemp.createTempSync(
        'zlt_network_api_state_test_',
      );
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
      final api = NetworkApi(client);

      final connectRes = await api.connectNetwork();
      expect(connectRes == null, isTrue);
      final disconnectRes = await api.disconnectNetwork();
      expect(disconnectRes == null, isTrue);

      final failures = <String>[];

      Future<void> check(
        String name,
        Future<HttpError?> Function() action,
      ) async {
        final error = await action();
        if (error != null) {
          failures.add('$name: ${error.displayMessage()}');
        }
      }

      final dhcp = await api.getDhcpConfig();
      if (dhcp.isSuccess) {
        await check('setDhcpConfig', () {
          return api.setDhcpConfig(
            data: DhcpConfig.fromJson(withoutMeta(dhcp.data!.toJson())),
          );
        });
      }
      final multi = await api.getMultiDhcpConfig();
      if (multi.isSuccess) {
        await check('setMultiDhcpConfig', () {
          return api.setMultiDhcpConfig(
            data: MultiDhcpConfig.fromJson(withoutMeta(multi.data!.toJson())),
          );
        });
      }
      final vlan = await api.getVlanConfig();
      if (vlan.isSuccess) {
        await check('setVlanConfig', () {
          return api.setVlanConfig(
            data: VlanConfig.fromJson(withoutMeta(vlan.data!.toJson())),
          );
        });
      }
      final route = await api.getRouteTable();
      if (route.isSuccess) {
        await check('setRouteTable', () {
          return api.setRouteTable(datas: route.data!.datas);
        });
      }
      final lease = await api.getStaticLease();
      if (lease.isSuccess) {
        await check('setStaticLease', () {
          return api.setStaticLease(datas: lease.data!.datas);
        });
      }
      final binding = await api.getIpMacBinding();
      if (binding.isSuccess) {
        await check('setIpMacBinding', () {
          return api.setIpMacBinding(datas: binding.data!.datas);
        });
      }
      await check('applyFilter', () {
        return api.applyFilter();
      });
      final traffic = await api.getTrafficLimit();
      if (traffic.isSuccess) {
        await check('setTrafficLimit', () {
          return api.setTrafficLimit(
            data: TrafficLimit.fromJson(withoutMeta(traffic.data!.toJson())),
          );
        });
      }
      final broadband = await api.getBroadbandConfig();
      if (broadband.isSuccess) {
        await check('setBroadbandConfig', () {
          return api.setBroadbandConfig(
            data: BroadbandConfig.fromJson(
              withoutMeta(broadband.data!.toJson()),
            ),
          );
        });
      }
      final multiWan = await api.getMultiWanConfig();
      if (multiWan.isSuccess) {
        await check('setMultiWanConfig', () {
          return api.setMultiWanConfig(
            data: MultiWanConfig.fromJson(withoutMeta(multiWan.data!.toJson())),
          );
        });
      }
      final netMode = await api.getNetworkModeSwitch();
      if (netMode.isSuccess) {
        await check('setNetworkModeSwitch', () {
          return api.setNetworkModeSwitch(
            data: NetworkModeSwitch.fromJson(
              withoutMeta(netMode.data!.toJson()),
            ),
          );
        });
      }
      final wanLink = await api.getWanLinkDetect();
      if (wanLink.isSuccess) {
        await check('setWanLinkDetect', () {
          return api.setWanLinkDetect(
            data: WanLinkDetect.fromJson(withoutMeta(wanLink.data!.toJson())),
          );
        });
      }
      final networkSet = await api.getNetworkSetMode();
      if (networkSet.isSuccess) {
        final raw = networkSet.data!.toJson();
        await check('setAutoDial', () {
          return api.setAutoDial(dialMode: raw['dialMode']?.toString() ?? '1');
        });
        await check('setFlightMode', () {
          return api.setFlightMode(
            flightMode: raw['flightMode']?.toString() ?? '0',
          );
        });
        await check('setFlightMode(lteCA)', () {
          return api.setFlightMode(lteCA: raw['lteCA']?.toString() ?? '1');
        });
        await check('setFlightMode(nrCA)', () {
          return api.setFlightMode(nrCA: raw['nrCA']?.toString() ?? '1');
        });
      }

      expect(failures, isEmpty, reason: failures.join('\n'));

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: allowStateChanging ? false : 'Set ZLT_ALLOW_STATE_CHANGING=true to run state-changing network tests.',
  );
}
