import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/parse_json/auth_parse_json.dart';
import 'package:zlt_x28/parse_json/radio_parse_json.dart';
import 'package:zlt_x28/parse_json/sms_parse_json.dart';

void main() {
  final smsParser = SmsParseJson();
  final radioParser = RadioParseJson();
  final authParser = AuthParseJson();

  test('smsListResponse decodes base64 entries', () {
    final entry1 = base64Encode(
      utf8.encode('7 0 MY\$SERVICE 2026/12/08 16:07:33 Hello world from modem'),
    );
    final entry2 = base64Encode(
      utf8.encode('9 1 +989120000000 2026/12/09 08:15:00 Second message here'),
    );
    final result = smsParser.smsListResponse(
      jsonEncode(<String, dynamic>{
        'success': true,
        'cmd': 12,
        'sms_total': '2',
        'receive_full': '0',
        'sms_list': '$entry1,$entry2',
      }),
    )!;

    expect(result.smsTotal, 2);
    expect(result.entries.length, 2);

    final first = result.entries[0];
    expect(first.index, '7');
    expect(first.flag, '0');
    expect(first.isUnread, isTrue);
    expect(first.phoneNumber, 'MY SERVICE');
    expect(first.date, '2026/12/08');
    expect(first.time, '16:07:33');
    expect(first.text, 'Hello world from modem');

    final second = result.entries[1];
    expect(second.index, '9');
    expect(second.isUnread, isFalse);
    expect(second.phoneNumber, '+989120000000');
    expect(second.text, 'Second message here');
  });

  test('smsListResponse handles empty list', () {
    final result = smsParser.smsListResponse(
      jsonEncode(<String, dynamic>{
        'success': true,
        'cmd': 12,
        'sms_total': '0',
        'sms_list': '',
      }),
    )!;

    expect(result.smsTotal, 0);
    expect(result.entries, isEmpty);
  });

  test('smsListResponse handles missing list field', () {
    final result = smsParser.smsListResponse(
      jsonEncode(<String, dynamic>{'success': true, 'cmd': 12}),
    )!;

    expect(result.entries, isEmpty);
    expect(result.smsTotal, 0);
  });

  test('plmnScanResponse parses pipe separated entries', () {
    final result = radioParser.plmnScanResponse(
      jsonEncode(<String, dynamic>{
        'success': true,
        'cmd': 228,
        'sccan_plmn_list': '1,TestNet,field-x,00101,7|2,CurrentNet,field-y,00102,11|0,WeakNet,field-z,00103,2',
      }),
    )!;

    expect(result.entries.length, 3);

    final first = result.entries[0];
    expect(first.status, '1');
    expect(first.name, 'TestNet');
    expect(first.plmn, '00101');
    expect(first.act, '7');
    expect(first.ratLabel, '4G');

    final second = result.entries[1];
    expect(second.status, '2');
    expect(second.ratLabel, '5G');

    final third = result.entries[2];
    expect(third.status, '0');
    expect(third.ratLabel, '3G');
  });

  test('plmnScanResponse handles empty list', () {
    final result = radioParser.plmnScanResponse(
      jsonEncode(<String, dynamic>{
        'success': true,
        'cmd': 228,
        'sccan_plmn_list': '',
      }),
    )!;

    expect(result.entries, isEmpty);
  });

  test('resetLoginTimeResponse parses token', () {
    final result = authParser.resetLoginTimeResponse(
      jsonEncode(<String, dynamic>{
        'success': true,
        'cmd': 233,
        'token': 'abc123token',
      }),
    )!;

    expect(result.token, 'abc123token');
  });

  test('nextLoginResponse parses token', () {
    final result = authParser.nextLoginResponse(
      jsonEncode(<String, dynamic>{
        'success': true,
        'cmd': 232,
        'token': 'tok-232',
      }),
    )!;

    expect(result.token, 'tok-232');
  });
}
