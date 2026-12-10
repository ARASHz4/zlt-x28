import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/date_time_settings.dart';

void main() {
  test('parses systime and timezone from the GET payload', () {
    final settings = DateTimeSettings.fromJson(<String, dynamic>{
      'systime': '2026-12-10 13:51:15',
      'timezone': 'UTC-4',
      'timeServer': 'cn.pool.ntp.org',
      'timeServer2': '',
      'ntpSwitch': '1',
    });
    expect(settings.systime, '2026-12-10 13:51:15');
    expect(settings.timezone, 'UTC-4');
    expect(settings.timeServer, 'cn.pool.ntp.org');
    expect(settings.ntpSwitch, isTrue);
    expect(settings.datetime, isNull);
  });

  test('toJson includes the panel datetime field when set', () {
    final settings = DateTimeSettings.fromJson(<String, dynamic>{
      'systime': '2026-12-10 13:51:15',
      'timezone': 'UTC-4',
      'ntpSwitch': '0',
    }).copyWith(datetime: '121013512026', timezone: 'UTC-3:30');
    final json = settings.toJson();
    expect(json['datetime'], '121013512026');
    expect(json['systime'], '2026-12-10 13:51:15');
    expect(json['timezone'], 'UTC-3:30');
    expect(json['ntpSwitch'], '0');
  });
}
