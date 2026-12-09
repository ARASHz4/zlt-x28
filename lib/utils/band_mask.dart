Set<int> bandIndexesFromMask(String hex) {
  final value = BigInt.tryParse(hex.trim(), radix: 16) ?? BigInt.zero;
  final result = <int>{};
  var remaining = value;
  var bit = 0;
  while (remaining > BigInt.zero) {
    if ((remaining & BigInt.one) == BigInt.one) {
      result.add(bit);
    }
    remaining = remaining >> 1;
    bit++;
  }
  return result;
}

String bandMaskFromIndexes(
  Set<int> indexes, {
  String preserveHex = '',
  String supportHex = '',
}) {
  var value = BigInt.zero;
  for (final index in indexes) {
    value |= BigInt.one << index;
  }
  final preserve =
      BigInt.tryParse(preserveHex.trim(), radix: 16) ?? BigInt.zero;
  final support = BigInt.tryParse(supportHex.trim(), radix: 16) ?? BigInt.zero;
  value |= preserve & ~support;
  return value.toRadixString(16);
}
