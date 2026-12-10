import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/mount_info.dart';
import 'package:zlt_x28/models/self_check.dart';
import 'package:zlt_x28/parse_json/system_parse_json.dart';

void main() {
  test('SelfCheck parses items and skips meta keys', () {
    final check = SelfCheck.fromJson(<String, dynamic>{
      'success': true,
      'cmd': 484,
      'modem_assert': '0',
      'modem_at': '1',
      'sim_status': 'ok',
      'empty_item': '',
      'null_item': 'NULL',
    });
    expect(check.isEmpty, isFalse);
    expect(check.items.length, 3);
    expect(check.items[0].key, 'modem_assert');
    expect(check.items[0].abnormal, isFalse);
    expect(check.items[1].key, 'modem_at');
    expect(check.items[1].abnormal, isTrue);
    expect(check.items[2].key, 'sim_status');
    expect(check.items[2].abnormal, isNull);
    expect(check.items[2].value, 'ok');
  });

  test('SelfCheck empty payload is empty', () {
    expect(const SelfCheck().isEmpty, isTrue);
    expect(
      SelfCheck.fromJson(<String, dynamic>{'success': true}).isEmpty,
      isTrue,
    );
  });

  test('SelfCheck toJson round-trips values', () {
    final check = SelfCheck.fromJson(<String, dynamic>{'a': '1', 'b': 'x'});
    expect(check.toJson(), <String, dynamic>{'a': '1', 'b': 'x'});
  });

  test('MountInfo parses list payload', () {
    final info = MountInfo.fromJson(<String, dynamic>{
      'mount_info': <dynamic>[
        <String, dynamic>{
          'device': '/dev/mmcblk0p1',
          'mountpoint': '/',
          'fstype': 'ext4',
          'options': 'rw,relatime',
        },
        <String, dynamic>{'source': 'tmpfs', 'target': '/tmp', 'type': 'tmpfs'},
      ],
    });
    expect(info.entries.length, 2);
    expect(info.entries[0].source, '/dev/mmcblk0p1');
    expect(info.entries[0].target, '/');
    expect(info.entries[0].fstype, 'ext4');
    expect(info.entries[0].options, 'rw,relatime');
    expect(info.entries[1].source, 'tmpfs');
    expect(info.entries[1].target, '/tmp');
    expect(info.entries[1].fstype, 'tmpfs');
  });

  test('MountInfo parses mount-style text lines', () {
    final info = MountInfo.fromJson(<String, dynamic>{
      'mount_info': '/dev/root on / type ext4 (rw,relatime)\ntmpfs on /tmp type tmpfs (rw)',
    });
    expect(info.entries.length, 2);
    expect(info.entries[0].source, '/dev/root');
    expect(info.entries[0].target, '/');
    expect(info.entries[0].fstype, 'ext4');
    expect(info.entries[0].options, 'rw,relatime');
    expect(info.entries[1].target, '/tmp');
  });

  test('MountInfo empty payload has no entries', () {
    expect(MountInfo.fromJson(<String, dynamic>{}).entries, isEmpty);
    expect(
      MountInfo.fromJson(<String, dynamic>{'mount_info': ''}).entries,
      isEmpty,
    );
  });

  test('SystemParseJson parses self-check payload', () {
    final parse = SystemParseJson();
    final check = parse.selfCheckResponse(<String, dynamic>{
      'success': true,
      'modem_assert': '0',
    });
    expect(check?.items.single.abnormal, isFalse);
    expect(parse.selfCheckResponse(42), isNull);
  });
}
