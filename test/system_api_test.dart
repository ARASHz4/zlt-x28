import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/system_api.dart';
import 'package:zlt_x28/http/models/http_response.dart';
import 'package:zlt_x28/models/multi_apn.dart';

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
  final allowReboot = Platform.environment['ZLT_ALLOW_REBOOT'] == 'true';
  final allowStateChanging =
      Platform.environment['ZLT_ALLOW_STATE_CHANGING'] == 'true';

  test('SystemApi read/custom endpoint', () async {
    final dir = Directory.systemTemp.createTempSync('zlt_system_api_test_');
    Hive.init(dir.path);
    await Hive.openBox<dynamic>('session');

    final client = BaseHttpClient(host: host);
    client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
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
      final dir = Directory.systemTemp.createTempSync(
        'zlt_system_reboot_test_',
      );
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
      final api = SystemApi(client);

      final res = await api.rebootDevice();
      expect(res == null, isTrue);

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: allowReboot
        ? false
        : 'Set ZLT_ALLOW_REBOOT=true to run reboot test (will reboot device).',
  );

  test(
    'SystemApi setters round-trip current values',
    () async {
      final dir = Directory.systemTemp.createTempSync('zlt_system_state_test_');
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('session');

      final client = BaseHttpClient(host: host);
      client.setSession(sessionId: sessionId, language: 'EN', token: envToken);
      final api = SystemApi(client);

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

      final dateTime = await api.getDateTime();
      if (dateTime.isSuccess) {
        await check('setDateTime', () {
          return api.setDateTime(data: withoutMeta(dateTime.data!.toJson()));
        });
      }
      final dst = await api.getDstSettings();
      if (dst.isSuccess) {
        await check('setDstSettings', () {
          return api.setDstSettings(data: withoutMeta(dst.data!.toJson()));
        });
      }
      final adb = await api.getAdbSwitch();
      if (adb.isSuccess) {
        await check('setAdbSwitch', () {
          return api.setAdbSwitch(data: withoutMeta(adb.data!.toJson()));
        });
      }
      final modemLog = await api.getModemLogSwitch();
      if (modemLog.isSuccess) {
        await check('setModemLogSwitch', () {
          return api.setModemLogSwitch(
            data: withoutMeta(modemLog.data!.toJson()),
          );
        });
      }
      final service = await api.getSysService();
      if (service.isSuccess) {
        await check('setSysService', () {
          return api.setSysService(
            data: <String, dynamic>{
              'telnet_orca':
                  service.data!.toJson()['telnet_orca']?.toString() ?? '0',
            },
          );
        });
      }
      final ssh = await api.getSshSettings();
      if (ssh.isSuccess) {
        await check('setSshSettings', () {
          return api.setSshSettings(
            data: <String, dynamic>{
              'ssh': ssh.data!.toJson()['ssh']?.toString() ?? '0',
            },
          );
        });
      }
      final commLog = await api.getCommLogBackup();
      if (commLog.isSuccess) {
        await check('setCommLogBackup', () {
          return api.setCommLogBackup(
            data: withoutMeta(commLog.data!.toJson()),
          );
        });
      }
      final unormal = await api.getUnormalReboot();
      if (unormal.isSuccess) {
        await check('setUnormalReboot', () {
          return api.setUnormalReboot(
            data: <String, dynamic>{
              'sysUnormalRebootSwitch':
                  unormal.data!
                      .toJson()['sysUnormalRebootSwitch']
                      ?.toString() ??
                  '0',
            },
          );
        });
      }
      final tr069Log = await api.getTr069LogSwitch();
      if (tr069Log.isSuccess) {
        await check('setTr069LogSwitch', () {
          return api.setTr069LogSwitch(
            data: <String, dynamic>{
              'switch': tr069Log.data!.toJson()['switch']?.toString() ?? '0',
            },
          );
        });
      }
      final sfp = await api.getSfpIpa();
      if (sfp.isSuccess) {
        await check('setSfpIpa', () {
          return api.setSfpIpa(data: withoutMeta(sfp.data!.toJson()));
        });
      }
      final lights = await api.getLightsOut();
      if (lights.isSuccess) {
        await check('setLightsOut', () {
          return api.setLightsOut(data: withoutMeta(lights.data!.toJson()));
        });
      }
      final wifiSched = await api.getWifiSchedule();
      if (wifiSched.isSuccess) {
        await check('setWifiSchedule', () {
          return api.setWifiSchedule(
            data: withoutMeta(wifiSched.data!.toJson()),
          );
        });
      }
      final restart = await api.getRestartTimer();
      if (restart.isSuccess) {
        await check('setRestartTimer', () {
          return api.setRestartTimer(data: withoutMeta(restart.data!.toJson()));
        });
      }
      final logInfo = await api.getLogInfo();
      if (logInfo.isSuccess) {
        await check('setLogInfo', () {
          return api.setLogInfo(data: withoutMeta(logInfo.data!.toJson()));
        });
      }
      final remoteCap = await api.getRemoteCapture();
      if (remoteCap.isSuccess) {
        await check('setRemoteCapture', () {
          return api.setRemoteCapture(
            data: withoutMeta(remoteCap.data!.toJson()),
          );
        });
      }
      final autoUpgrade = await api.getAutoUpgrade();
      if (autoUpgrade.isSuccess) {
        await check('setAutoUpgrade', () {
          return api.setAutoUpgrade(
            data: withoutMeta(autoUpgrade.data!.toJson()),
          );
        });
      }
      final fota = await api.getFota();
      if (fota.isSuccess) {
        await check('setFota', () {
          return api.setFota(data: withoutMeta(fota.data!.toJson()));
        });
      }
      final multiApn = await api.getMultiApn();
      if (multiApn.isSuccess) {
        await check('setMultiApn', () {
          return api.setMultiApn(
            data: MultiApn.fromJson(withoutMeta(multiApn.data!.toJson())),
          );
        });
      }

      expect(failures, isEmpty, reason: failures.join('\n'));

      await Hive.close();
      dir.deleteSync(recursive: true);
    },
    skip: allowStateChanging ? false : 'Set ZLT_ALLOW_STATE_CHANGING=true to run system setter round-trip tests.',
  );
}
