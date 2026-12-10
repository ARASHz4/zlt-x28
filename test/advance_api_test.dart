import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/advance_api.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/models/ue_config.dart';
import 'package:zlt_x28/models/warm_control.dart';
import 'package:zlt_x28/models/snmp.dart';
import 'package:zlt_x28/models/tr069.dart';
import 'package:zlt_x28/models/tr369.dart';
import 'package:zlt_x28/models/portal.dart';
import 'package:zlt_x28/models/telecom_dm.dart';
import 'package:zlt_x28/models/link_dm.dart';
import 'package:zlt_x28/models/mqtt.dart';
import 'package:zlt_x28/models/ddns.dart';
import 'package:zlt_x28/models/sip_alg.dart';
import 'package:zlt_x28/models/pci_lock.dart';
import 'package:zlt_x28/models/vpn_generic.dart';
import 'package:zlt_x28/models/gre.dart';
import 'package:zlt_x28/models/vxlan.dart';
import 'package:zlt_x28/models/voice_basic.dart';
import 'package:zlt_x28/models/voice_advance.dart';
import 'package:zlt_x28/models/voip_advance.dart';
import 'package:zlt_x28/models/ip_passthrough.dart';
import 'package:zlt_x28/models/multi_ip_passthrough.dart';
import 'package:zlt_x28/models/l2tpv3.dart';
import 'package:zlt_x28/models/ipsec.dart';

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

  test('AdvanceApi read endpoints', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_advance_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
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

  test(
    'AdvanceApi setters round-trip current values',
    () async {
      final dir = Directory.systemTemp.createTempSync(
        'zlt_advance_state_test_',
      );
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
      final api = AdvanceApi(client);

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

      final display = await api.getDisplaySolution();
      if (display.isSuccess) {
        await check('setDisplaySolution', () {
          return api.setDisplaySolution(value: display.data?.buffer ?? 'A');
        });
      }
      final rsrp = await api.getRsrpThreshold();
      if (rsrp.isSuccess) {
        await check('setRsrpThreshold', () {
          final rsrpValue = rsrp.data?.rsrpThreshold ?? '0';
          return api.setRsrpThreshold(
            enabled: rsrpValue.isNotEmpty && rsrpValue != '0',
            value: rsrpValue,
          );
        });
      }
      final sleep = await api.getSleepSettings();
      if (sleep.isSuccess) {
        await check('setSleepSettings', () {
          return api.setSleepSettings(sleepTime: sleep.data?.sleepTime ?? '0');
        });
      }
      final oneNet = await api.getOneNet();
      if (oneNet.isSuccess) {
        await check('setOneNet', () {
          return api.setOneNet(enabled: oneNet.data?.onenet == '1');
        });
      }
      final dm = await api.getDmPlatform();
      if (dm.isSuccess) {
        await check('setDmPlatform', () {
          return api.setDmPlatform(enabled: dm.data?.dm == '1');
        });
      }

      final generic =
          <String, Future<HttpError?> Function(Map<String, dynamic>)>{
            'setUeConfig': (data) {
              return api.setUeConfig(data: UeConfig.fromJson(data));
            },
            'setWarmControl': (data) {
              return api.setWarmControl(data: WarmControl.fromJson(data));
            },
            'setSnmp': (data) {
              return api.setSnmp(data: Snmp.fromJson(data));
            },
            'setTr069': (data) {
              return api.setTr069(data: Tr069.fromJson(data));
            },
            'setTr369': (data) {
              return api.setTr369(data: Tr369.fromJson(data));
            },
            'setPortal': (data) {
              return api.setPortal(data: Portal.fromJson(data));
            },
            'setTelecomDm': (data) {
              return api.setTelecomDm(data: TelecomDm.fromJson(data));
            },
            'setLinkDm': (data) {
              return api.setLinkDm(data: LinkDm.fromJson(data));
            },
            'setMqttSettings': (data) {
              return api.setMqttSettings(data: MqttSettings.fromJson(data));
            },
            'setIpPassthrough': (data) {
              return api.setIpPassthrough(data: IpPassthrough.fromJson(data));
            },
            'setMultiIpPassthrough': (data) {
              return api.setMultiIpPassthrough(
                data: MultiIpPassthrough.fromJson(data),
              );
            },
            'setDdns': (data) {
              return api.setDdns(data: Ddns.fromJson(data));
            },
            'setSipAlg': (data) {
              return api.setSipAlg(data: SipAlg.fromJson(data));
            },
            'setPciLock': (data) {
              return api.setPciLock(data: PciLock.fromJson(data));
            },
            'setVpnGeneric': (data) {
              return api.setVpnGeneric(data: VpnGeneric.fromJson(data));
            },
            'setGre': (data) {
              return api.setGre(data: Gre.fromJson(data));
            },
            'setVxlan': (data) {
              return api.setVxlan(data: Vxlan.fromJson(data));
            },
            'setVoiceAdvance': (data) {
              return api.setVoiceAdvance(data: VoiceAdvance.fromJson(data));
            },
            'setVoiceBasic': (data) {
              return api.setVoiceBasic(data: VoiceBasic.fromJson(data));
            },
            'setVoipAdvance': (data) {
              return api.setVoipAdvance(data: VoipAdvance.fromJson(data));
            },
          };

      final getters = <String, Future<HttpResponse<dynamic>> Function()>{
        'setUeConfig': () {
          return api.getUeConfig();
        },
        'setWarmControl': () {
          return api.getWarmControl();
        },
        'setSnmp': () {
          return api.getSnmp();
        },
        'setTr069': () {
          return api.getTr069();
        },
        'setTr369': () {
          return api.getTr369();
        },
        'setPortal': () {
          return api.getPortal();
        },
        'setTelecomDm': () {
          return api.getTelecomDm();
        },
        'setLinkDm': () {
          return api.getLinkDm();
        },
        'setMqttSettings': () {
          return api.getMqttSettings();
        },
        'setIpPassthrough': () {
          return api.getIpPassthrough();
        },
        'setMultiIpPassthrough': () {
          return api.getMultiIpPassthrough();
        },
        'setDdns': () {
          return api.getDdns();
        },
        'setSipAlg': () {
          return api.getSipAlg();
        },
        'setPciLock': () {
          return api.getPciLock();
        },
        'setVpnGeneric': () {
          return api.getVpnGeneric();
        },
        'setGre': () {
          return api.getGre();
        },
        'setVxlan': () {
          return api.getVxlan();
        },
        'setVoiceAdvance': () {
          return api.getVoiceAdvance();
        },
        'setVoiceBasic': () {
          return api.getVoiceBasic();
        },
        'setVoipAdvance': () {
          return api.getVoipAdvance();
        },
      };

      for (final entry in generic.entries) {
        final getter = getters[entry.key];
        if (getter == null) {
          continue;
        }
        final current = await getter();
        if (!current.isSuccess) {
          continue;
        }
        final data = withoutMeta(current.data!.toJson());
        await check(entry.key, () {
          return entry.value(data);
        });
      }

      final l2tp = await api.getL2tpv3();
      if (l2tp.isSuccess) {
        await check('setL2tpv3', () {
          final data = withoutMeta(l2tp.data!.toJson());
          data['datas'] = l2tp.data!.toJson()['datas'] ?? <dynamic>[];
          return api.setL2tpv3(data: L2tpv3.fromJson(data));
        });
      }
      final ipsec = await api.getIpsec();
      if (ipsec.isSuccess) {
        await check('setIpsec', () {
          return api.setIpsec(
            data: Ipsec.fromJson(withoutMeta(ipsec.data!.toJson())),
          );
        });
      }

      expect(failures, isEmpty, reason: failures.join('\n'));

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: allowStateChanging ? false : 'Set ZLT_ALLOW_STATE_CHANGING=true to run advance setter round-trip tests.',
  );
}
