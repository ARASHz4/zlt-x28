import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/utils/band_mask.dart';

void main() {
  test('decode small mask', () {
    expect(bandIndexesFromMask('5'), <int>{0, 2});
    expect(bandIndexesFromMask('0'), isEmpty);
    expect(bandIndexesFromMask(''), isEmpty);
    expect(bandIndexesFromMask('invalid'), isEmpty);
  });

  test('decode 4G support mask', () {
    final indexes = bandIndexesFromMask('7A0880800D5');
    expect(indexes.contains(0), isTrue);
    expect(indexes.contains(2), isTrue);
    expect(bandMaskFromIndexes(indexes), '7a0880800d5');
  });

  test('decode 5G support mask round-trips', () {
    const mask = '3000000001A0080800D5';
    final indexes = bandIndexesFromMask(mask);
    expect(indexes.isNotEmpty, isTrue);
    expect(bandMaskFromIndexes(indexes), mask.toLowerCase());
  });

  test('encode selected indexes', () {
    expect(bandMaskFromIndexes(<int>{0, 2}), '5');
    expect(bandMaskFromIndexes(<int>{}), '0');
    expect(bandMaskFromIndexes(<int>{1}), '2');
  });

  test('preserve unknown bits outside support mask', () {
    final result = bandMaskFromIndexes(
      <int>{0},
      preserveHex: '10000000000000005',
      supportHex: 'FF',
    );
    expect(result, '10000000000000001');
  });
}
