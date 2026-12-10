import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/utils/base64_text.dart';

void main() {
  test('decode handles empty and null', () {
    expect(Base64Text.decode(null), '');
    expect(Base64Text.decode(''), '');
    expect(Base64Text.decode('   '), '');
  });

  test('decode handles padded and unpadded input', () {
    expect(Base64Text.decode('aGVsbG8='), 'hello');
    expect(Base64Text.decode('aGVsbG8'), 'hello');
    expect(Base64Text.decode('  aGVsbG8=  '), 'hello');
  });

  test('decode falls back to raw value on invalid input', () {
    expect(Base64Text.decode('!!!not-base64!!!'), '!!!not-base64!!!');
  });

  test('encode round-trips through decode', () {
    final encoded = Base64Text.encode('My WiFi Name');
    expect(Base64Text.decode(encoded), 'My WiFi Name');
  });
}
