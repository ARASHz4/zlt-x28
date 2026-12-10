import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/phone_book.dart';
import 'package:zlt_x28/models/sms_setting.dart';
import 'package:zlt_x28/parse_json/sms_parse_json.dart';

void main() {
  test('ussd result decodes hex message like the panel', () {
    final parser = SmsParseJson();
    // "Hi" as UTF-16BE hex groups, plus tab/terminator groups the panel skips.
    final result = parser.ussdResultResponse(<String, dynamic>{
      'message': '0048006900090000',
      'need_reply': '1',
    });
    expect(result, isNotNull);
    expect(result!.content, 'Hi');
    expect(result.needReply, isTrue);
    expect(result.code, '0048006900090000');
  });

  test('ussd result handles error codes', () {
    final parser = SmsParseJson();
    final result = parser.ussdResultResponse(<String, dynamic>{
      'message': '506',
    });
    expect(result!.code, '506');
    expect(result.needReply, isFalse);
  });

  test('sms setting parses maxLen', () {
    final setting = SmsSetting.fromJson(<String, dynamic>{
      'smsSw': '1',
      'maxSize': '100',
      'maxLen': '640',
    });
    expect(setting.maxLen, '640');
    expect(setting.toJson()['maxLen'], '640');
  });

  test('phone book parses total and max counts', () {
    final book = PhoneBook.fromJson(<String, dynamic>{
      'dev_used_record_number': '7',
      'dev_max_record_number': '300',
      'data': <dynamic>[],
    });
    expect(book.total, 7);
    expect(book.max, 300);
  });
}
