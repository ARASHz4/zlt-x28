import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/device_info.dart';
import 'package:zlt_x28/models/detection_version.dart';
import 'package:zlt_x28/models/dst_settings.dart';
import 'package:zlt_x28/models/restart_timer.dart';

void main() {
  test('DeviceInfo parses expanded panel payload', () {
    final info = DeviceInfo.fromJson(<String, dynamic>{
      'board_type': 'X28',
      'fake_version': '1.0.1',
      'real_fwversion': '8.5.4.3',
      'hwversion': '2.0',
      'config_version': '3',
      'device_sn': 'SN001',
      'IMSI': '432110000000001',
      'ICCID': '8986000000000000001',
      'device_msisdn': '+989120000000',
      'module_sn': 'MSN001',
      'cpu_usage': '12',
      'memory': '512,256,128,256',
      'flash_total': '1024',
      'flash_availeble': '512',
      'negotiatton_rate': '1000,100,1000',
      'device_temperature': '55',
    });
    expect(info.boardType, 'X28');
    expect(info.fakeVersion, '1.0.1');
    expect(info.imsi, '432110000000001');
    expect(info.iccid, '8986000000000000001');
    expect(info.deviceMsisdn, '+989120000000');
    expect(info.moduleSn, 'MSN001');
    expect(info.memory, '512,256,128,256');
    expect(info.flashAvaileble, '512');
    expect(info.negotiattonRate, '1000,100,1000');
    expect(info.toJson()['board_type'], 'X28');
  });

  test('DetectionVersion parses all fields', () {
    final detection = DetectionVersion.fromJson(<String, dynamic>{
      'get_version': 'true',
      'ver': '9.0.0',
      'realver': '8.5.4.3',
      'url': 'https://example.com/fw.bin',
      'auto_grade': '1',
    });
    expect(detection.getVersion, 'true');
    expect(detection.ver, '9.0.0');
    expect(detection.realver, '8.5.4.3');
    expect(detection.autoGrade, '1');
  });

  test('DstSettings parses daylight label', () {
    final dst = DstSettings.fromJson(<String, dynamic>{
      'dst_switch': '0',
      'daylight_saving_time': '2026-03-22 02:00',
    });
    expect(dst.dstSwitch, isFalse);
    expect(dst.daylightSavingTime, '2026-03-22 02:00');
  });

  test('RestartTimer has no restartMode wire key', () {
    final timer = RestartTimer.fromJson(<String, dynamic>{
      'timrRestartSwitch': '1',
      'restartHour': '3',
      'restartMinute': '30',
      'restartSecond': '0',
      'restartWeek': '1,3,5',
      'restartMode': 'x',
    });
    final json = timer.toJson();
    expect(json.containsKey('restartMode'), isFalse);
    expect(json['restartWeek'], '1,3,5');
    expect(json['timrRestartSwitch'], '1');
  });
}
