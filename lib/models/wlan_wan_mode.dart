class WlanWanMode {
  const WlanWanMode({this.ssid, this.encryption, this.password});

  final String? ssid;
  final String? encryption;
  final String? password;

  static String? _pick(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key]?.toString().trim() ?? '';
      if (value.isNotEmpty && value != 'NULL') {
        return value;
      }
    }
    return null;
  }

  factory WlanWanMode.fromJson(Map<String, dynamic> json) {
    return WlanWanMode(
      ssid: _pick(json, <String>['ssid', 'wifiSsid', 'wlanSsid', 'wlan_ssid']),
      encryption: _pick(json, <String>[
        'encryption',
        'encryptType',
        'encrypt_type',
        'security',
        'authType',
        'wpaMode',
      ]),
      password: _pick(json, <String>[
        'password',
        'key',
        'psk',
        'passphrase',
        'wifiPassword',
        'wlanPassword',
      ]),
    );
  }

  Map<String, dynamic> toJson() {
    final result = <String, dynamic>{};
    if (ssid != null) {
      result['ssid'] = ssid;
    }
    if (encryption != null) {
      result['encryption'] = encryption;
    }
    if (password != null) {
      result['password'] = password;
    }
    return result;
  }

  WlanWanMode copyWith({String? ssid, String? encryption, String? password}) {
    return WlanWanMode(
      ssid: ssid ?? this.ssid,
      encryption: encryption ?? this.encryption,
      password: password ?? this.password,
    );
  }
}
