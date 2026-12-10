import 'dart:convert';

class Base64Text {
  const Base64Text._();

  static String decode(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) {
      return '';
    }
    var padded = trimmed;
    final remainder = padded.length % 4;
    if (remainder != 0) {
      padded = padded.padRight(padded.length + (4 - remainder), '=');
    }
    try {
      return utf8.decode(base64Decode(padded));
    } catch (_) {
      return trimmed;
    }
  }

  static String encode(String value) {
    return base64Encode(utf8.encode(value));
  }
}
