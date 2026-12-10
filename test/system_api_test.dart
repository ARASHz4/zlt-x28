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
          return api.setDateTime(data: dateTime.data!);
        });
      }
      final dst = await api.getDstSettings();
      if (dst.isSuccess) {
        await check('setDstSettings', () {
          return api.setDstSettings(data: dst.data!);
        });
      }
      final adb = await api.getAdbSwitch();
      if (adb.isSuccess) {
        await check('setAdbSwitch', () {
          return api.setAdbSwitch(enabled: adb.data?.adbSwitch == '1');
        });
      }
      final modemLog = await api.getModemLogSwitch();
      if (modemLog.isSuccess) {
        await check('setModemLogSwitch', () {
          return api.setModemLogSwitch(data: modemLog.data!);
        });
      }
      final service = await api.getSysService();
      if (service.isSuccess) {
        await check('setSysService', () {
          return api.setSysService(enabled: service.data?.telnetOrca == '1');
        });
      }
      final ssh = await api.getSshSettings();
      if (ssh.isSuccess) {
        await check('setSshSettings', () {
          return api.setSshSettings(enabled: ssh.data?.ssh == '1');
        });
      }
      final commLog = await api.getCommLogBackup();
      if (commLog.isSuccess) {
        await check('setCommLogBackup', () {
          return api.setCommLogBackup(data: commLog.data!);
        });
      }
      final unormal = await api.getUnormalReboot();
      if (unormal.isSuccess) {
        await check('setUnormalReboot', () {
          return api.setUnormalReboot(
            enabled: unormal.data?.sysUnormalRebootSwitch == '1',
          );
        });
      }
      final tr069Log = await api.getTr069LogSwitch();
      if (tr069Log.isSuccess) {
        await check('setTr069LogSwitch', () {
          return api.setTr069LogSwitch(
            enabled: tr069Log.data?.switchValue == '1',
          );
        });
      }
      final sfp = await api.getSfpIpa();
      if (sfp.isSuccess) {
        await check('setSfpIpa', () {
          return api.setSfpIpa(value: sfp.data?.sfpIpaSwitch ?? '0');
        });
      }
      final lights = await api.getLightsOut();
      if (lights.isSuccess) {
        await check('setLightsOut', () {
          return api.setLightsOut(data: lights.data!);
        });
      }
      final wifiSched = await api.getWifiSchedule();
      if (wifiSched.isSuccess) {
        await check('setWifiSchedule', () {
          return api.setWifiSchedule(data: wifiSched.data!);
        });
      }
      final restart = await api.getRestartTimer();
      if (restart.isSuccess) {
        await check('setRestartTimer', () {
          return api.setRestartTimer(data: restart.data!);
        });
      }
      final logInfo = await api.getLogInfo();
      if (logInfo.isSuccess) {
        await check('setLogInfo', () {
          return api.setLogInfo(data: logInfo.data!);
        });
      }
      final remoteCap = await api.getRemoteCapture();
      if (remoteCap.isSuccess) {
        await check('setRemoteCapture', () {
          return api.setRemoteCapture(data: remoteCap.data!);
        });
      }
      final autoUpgrade = await api.getAutoUpgrade();
      if (autoUpgrade.isSuccess) {
        await check('setAutoUpgrade', () {
          return api.setAutoUpgrade(data: autoUpgrade.data!);
        });
      }
      final fota = await api.getFota();
      if (fota.isSuccess) {
        await check('setFota', () {
          return api.setFota(data: fota.data!);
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
