import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

class CryptoUtils {
  const CryptoUtils._();

  static String randomHex(int bytesLength) {
    final r = Random.secure();
    final bytes = List<int>.generate(bytesLength, (_) {
      return r.nextInt(256);
    });
    return bytes.map((b) {
      return b.toRadixString(16).padLeft(2, '0');
    }).join();
  }

  static String md5(String input) {
    final bytes = utf8.encode(input);
    final origBitLen = bytes.length * 8;

    final padded = BytesBuilder();
    padded.add(bytes);
    padded.addByte(0x80);
    while ((padded.length % 64) != 56) {
      padded.addByte(0x00);
    }
    final fullLen = ByteData(8);
    final big = BigInt.from(origBitLen);
    for (var i = 0; i < 8; i++) {
      fullLen.setUint8(i, ((big >> (8 * i)) & BigInt.from(0xff)).toInt());
    }
    padded.add(Uint8List.view(fullLen.buffer));

    final data = padded.toBytes();

    var a0 = 0x67452301;
    var b0 = 0xefcdab89;
    var c0 = 0x98badcfe;
    var d0 = 0x10325476;

    const s = <int>[
      7,
      12,
      17,
      22,
      7,
      12,
      17,
      22,
      7,
      12,
      17,
      22,
      7,
      12,
      17,
      22,
      5,
      9,
      14,
      20,
      5,
      9,
      14,
      20,
      5,
      9,
      14,
      20,
      5,
      9,
      14,
      20,
      4,
      11,
      16,
      23,
      4,
      11,
      16,
      23,
      4,
      11,
      16,
      23,
      4,
      11,
      16,
      23,
      6,
      10,
      15,
      21,
      6,
      10,
      15,
      21,
      6,
      10,
      15,
      21,
      6,
      10,
      15,
      21,
    ];

    const k = <int>[
      0xd76aa478,
      0xe8c7b756,
      0x242070db,
      0xc1bdceee,
      0xf57c0faf,
      0x4787c62a,
      0xa8304613,
      0xfd469501,
      0x698098d8,
      0x8b44f7af,
      0xffff5bb1,
      0x895cd7be,
      0x6b901122,
      0xfd987193,
      0xa679438e,
      0x49b40821,
      0xf61e2562,
      0xc040b340,
      0x265e5a51,
      0xe9b6c7aa,
      0xd62f105d,
      0x02441453,
      0xd8a1e681,
      0xe7d3fbc8,
      0x21e1cde6,
      0xc33707d6,
      0xf4d50d87,
      0x455a14ed,
      0xa9e3e905,
      0xfcefa3f8,
      0x676f02d9,
      0x8d2a4c8a,
      0xfffa3942,
      0x8771f681,
      0x6d9d6122,
      0xfde5380c,
      0xa4beea44,
      0x4bdecfa9,
      0xf6bb4b60,
      0xbebfbc70,
      0x289b7ec6,
      0xeaa127fa,
      0xd4ef3085,
      0x04881d05,
      0xd9d4d039,
      0xe6db99e5,
      0x1fa27cf8,
      0xc4ac5665,
      0xf4292244,
      0x432aff97,
      0xab9423a7,
      0xfc93a039,
      0x655b59c3,
      0x8f0ccc92,
      0xffeff47d,
      0x85845dd1,
      0x6fa87e4f,
      0xfe2ce6e0,
      0xa3014314,
      0x4e0811a1,
      0xf7537e82,
      0xbd3af235,
      0x2ad7d2bb,
      0xeb86d391,
    ];

    for (var i = 0; i < data.length; i += 64) {
      final m = List<int>.filled(16, 0);
      for (var j = 0; j < 16; j++) {
        final idx = i + j * 4;
        m[j] =
            data[idx] |
            (data[idx + 1] << 8) |
            (data[idx + 2] << 16) |
            (data[idx + 3] << 24);
      }

      var a = a0;
      var b = b0;
      var c = c0;
      var d = d0;

      for (var j = 0; j < 64; j++) {
        int f;
        int g;
        if (j < 16) {
          f = (b & c) | ((~b) & d);
          g = j;
        } else if (j < 32) {
          f = (d & b) | ((~d) & c);
          g = (5 * j + 1) % 16;
        } else if (j < 48) {
          f = b ^ c ^ d;
          g = (3 * j + 5) % 16;
        } else {
          f = c ^ (b | (~d));
          g = (7 * j) % 16;
        }

        final temp = d;
        d = c;
        c = b;
        final sum = _u32(a + f + k[j] + m[g]);
        b = _u32(b + _rotl(sum, s[j]));
        a = temp;
      }

      a0 = _u32(a0 + a);
      b0 = _u32(b0 + b);
      c0 = _u32(c0 + c);
      d0 = _u32(d0 + d);
    }

    return _toLittleEndianHex(a0) +
        _toLittleEndianHex(b0) +
        _toLittleEndianHex(c0) +
        _toLittleEndianHex(d0);
  }

  static String sha256Hex(String input) {
    final bytes = utf8.encode(input);
    final origBitLen = bytes.length * 8;

    final padded = BytesBuilder();
    padded.add(bytes);
    padded.addByte(0x80);
    while ((padded.length % 64) != 56) {
      padded.addByte(0x00);
    }
    final lenBuf = ByteData(8);
    final big = BigInt.from(origBitLen);
    for (var i = 0; i < 8; i++) {
      lenBuf.setUint8(7 - i, ((big >> (8 * i)) & BigInt.from(0xff)).toInt());
    }
    padded.add(Uint8List.view(lenBuf.buffer));
    final data = padded.toBytes();

    final h = <int>[
      0x6a09e667,
      0xbb67ae85,
      0x3c6ef372,
      0xa54ff53a,
      0x510e527f,
      0x9b05688c,
      0x1f83d9ab,
      0x5be0cd19,
    ];

    const k = <int>[
      0x428a2f98,
      0x71374491,
      0xb5c0fbcf,
      0xe9b5dba5,
      0x3956c25b,
      0x59f111f1,
      0x923f82a4,
      0xab1c5ed5,
      0xd807aa98,
      0x12835b01,
      0x243185be,
      0x550c7dc3,
      0x72be5d74,
      0x80deb1fe,
      0x9bdc06a7,
      0xc19bf174,
      0xe49b69c1,
      0xefbe4786,
      0x0fc19dc6,
      0x240ca1cc,
      0x2de92c6f,
      0x4a7484aa,
      0x5cb0a9dc,
      0x76f988da,
      0x983e5152,
      0xa831c66d,
      0xb00327c8,
      0xbf597fc7,
      0xc6e00bf3,
      0xd5a79147,
      0x06ca6351,
      0x14292967,
      0x27b70a85,
      0x2e1b2138,
      0x4d2c6dfc,
      0x53380d13,
      0x650a7354,
      0x766a0abb,
      0x81c2c92e,
      0x92722c85,
      0xa2bfe8a1,
      0xa81a664b,
      0xc24b8b70,
      0xc76c51a3,
      0xd192e819,
      0xd6990624,
      0xf40e3585,
      0x106aa070,
      0x19a4c116,
      0x1e376c08,
      0x2748774c,
      0x34b0bcb5,
      0x391c0cb3,
      0x4ed8aa4a,
      0x5b9cca4f,
      0x682e6ff3,
      0x748f82ee,
      0x78a5636f,
      0x84c87814,
      0x8cc70208,
      0x90befffa,
      0xa4506ceb,
      0xbef9a3f7,
      0xc67178f2,
    ];

    final w = List<int>.filled(64, 0);
    for (var i = 0; i < data.length; i += 64) {
      for (var j = 0; j < 16; j++) {
        final idx = i + j * 4;
        w[j] =
            (data[idx] << 24) |
            (data[idx + 1] << 16) |
            (data[idx + 2] << 8) |
            data[idx + 3];
      }
      for (var j = 16; j < 64; j++) {
        final s0 =
            _rotr(w[j - 15], 7) ^ _rotr(w[j - 15], 18) ^ (_u32(w[j - 15]) >> 3);
        final s1 =
            _rotr(w[j - 2], 17) ^ _rotr(w[j - 2], 19) ^ (_u32(w[j - 2]) >> 10);
        w[j] = _u32(w[j - 16] + s0 + w[j - 7] + s1);
      }

      var a = h[0];
      var b = h[1];
      var c = h[2];
      var d = h[3];
      var e = h[4];
      var f = h[5];
      var g = h[6];
      var hh = h[7];

      for (var j = 0; j < 64; j++) {
        final s1 = _rotr(e, 6) ^ _rotr(e, 11) ^ _rotr(e, 25);
        final ch = (e & f) ^ ((~e) & g);
        final temp1 = _u32(hh + s1 + ch + k[j] + w[j]);
        final s0 = _rotr(a, 2) ^ _rotr(a, 13) ^ _rotr(a, 22);
        final maj = (a & b) ^ (a & c) ^ (b & c);
        final temp2 = _u32(s0 + maj);

        hh = g;
        g = f;
        f = e;
        e = _u32(d + temp1);
        d = c;
        c = b;
        b = a;
        a = _u32(temp1 + temp2);
      }

      h[0] = _u32(h[0] + a);
      h[1] = _u32(h[1] + b);
      h[2] = _u32(h[2] + c);
      h[3] = _u32(h[3] + d);
      h[4] = _u32(h[4] + e);
      h[5] = _u32(h[5] + f);
      h[6] = _u32(h[6] + g);
      h[7] = _u32(h[7] + hh);
    }

    return h.map((v) {
      return v.toRadixString(16).padLeft(8, '0');
    }).join();
  }

  static int _u32(int x) {
    return x & 0xffffffff;
  }

  static int _rotl(int x, int n) {
    return _u32((x << n) | (x >> (32 - n)));
  }

  static int _rotr(int x, int n) {
    return _u32((x >> n) | (x << (32 - n)));
  }

  static String _toLittleEndianHex(int v) {
    final b = ByteData(4)..setUint32(0, _u32(v), Endian.little);
    final bytes = Uint8List.view(b.buffer);
    return bytes.map((x) {
      return x.toRadixString(16).padLeft(2, '0');
    }).join();
  }
}
