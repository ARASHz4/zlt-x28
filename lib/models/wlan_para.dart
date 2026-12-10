class WlanParaOption {
  const WlanParaOption({required this.name, required this.value});

  final String name;
  final String value;
}

class WlanPara {
  const WlanPara({
    this.authentication = const <WlanParaOption>[],
    this.countryCode = const <WlanParaOption>[],
    this.txOption2g = const <WlanParaOption>[],
    this.txOption5g = const <WlanParaOption>[],
    this.workMode2g = const <WlanParaOption>[],
    this.workMode5g = const <WlanParaOption>[],
    this.bandWidth2g = const <WlanParaOption>[],
    this.bandWidth5g = const <WlanParaOption>[],
    this.channel2g = const <String>[],
    this.channel5g = const <String>[],
    this.channelsByCountry2g = const <String, List<String>>{},
    this.channelsByCountry5g = const <String, List<String>>{},
    this.channel2gDefault,
    this.channel5gDefault,
  });

  final List<WlanParaOption> authentication;
  final List<WlanParaOption> countryCode;
  final List<WlanParaOption> txOption2g;
  final List<WlanParaOption> txOption5g;
  final List<WlanParaOption> workMode2g;
  final List<WlanParaOption> workMode5g;
  final List<WlanParaOption> bandWidth2g;
  final List<WlanParaOption> bandWidth5g;
  final List<String> channel2g;
  final List<String> channel5g;
  final Map<String, List<String>> channelsByCountry2g;
  final Map<String, List<String>> channelsByCountry5g;
  final String? channel2gDefault;
  final String? channel5gDefault;

  static List<WlanParaOption> _options(dynamic raw) {
    final result = <WlanParaOption>[];
    if (raw is List) {
      for (final item in raw) {
        if (item is Map) {
          final name =
              item['name']?.toString() ??
              item['label']?.toString() ??
              item['value']?.toString() ??
              '';
          final value = item['value']?.toString() ?? name;
          if (name.isNotEmpty) {
            result.add(WlanParaOption(name: name, value: value));
          }
        } else if (item != null) {
          result.add(
            WlanParaOption(name: item.toString(), value: item.toString()),
          );
        }
      }
    }
    return result;
  }

  static List<String> _strings(dynamic raw) {
    final result = <String>[];
    if (raw is List) {
      for (final item in raw) {
        if (item != null) {
          result.add(item.toString());
        }
      }
    }
    return result;
  }

  static Map<String, List<String>> _countryChannels(dynamic raw) {
    final result = <String, List<String>>{};
    if (raw is Map) {
      for (final entry in raw.entries) {
        result[entry.key.toString()] = _strings(entry.value);
      }
    }
    return result;
  }

  factory WlanPara.fromJson(Map<String, dynamic> json) {
    final band2g = json['wlan_2g'] is Map
        ? Map<String, dynamic>.from(json['wlan_2g'] as Map)
        : <String, dynamic>{};
    final band5g = json['wlan_5g'] is Map
        ? Map<String, dynamic>.from(json['wlan_5g'] as Map)
        : <String, dynamic>{};
    return WlanPara(
      authentication: _options(json['authentication']),
      countryCode: _options(json['countryCode']),
      txOption2g: _options(band2g['txOption']),
      txOption5g: _options(band5g['txOption']),
      workMode2g: _options(band2g['wifiWorkMode']),
      workMode5g: _options(band5g['wifiWorkMode']),
      bandWidth2g: _options(band2g['bandWidth']),
      bandWidth5g: _options(band5g['bandWidth']),
      channel2g: _strings(band2g['channel_2g'] ?? json['channel_2g']),
      channel5g: _strings(band5g['channel_5g'] ?? json['channel_5g']),
      channelsByCountry2g: _countryChannels(
        band2g['channel_2g'] ?? json['channel_2g'],
      ),
      channelsByCountry5g: _countryChannels(
        band5g['channel_5g'] ?? json['channel_5g'],
      ),
      channel2gDefault:
          (band2g['channel_2g_default'] ?? json['channel_2g_default'])
              ?.toString(),
      channel5gDefault:
          (band5g['channel_5g_default'] ?? json['channel_5g_default'])
              ?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> optionMap(WlanParaOption option) {
      return <String, dynamic>{'name': option.name, 'value': option.value};
    }

    return <String, dynamic>{
      'authentication': authentication.map(optionMap).toList(),
      'countryCode': countryCode.map(optionMap).toList(),
      'wlan_2g': <String, dynamic>{
        'txOption': txOption2g.map(optionMap).toList(),
        'wifiWorkMode': workMode2g.map(optionMap).toList(),
        'bandWidth': bandWidth2g.map(optionMap).toList(),
        'channel_2g': channel2g,
        'channel_2g_default': channel2gDefault,
      },
      'wlan_5g': <String, dynamic>{
        'txOption': txOption5g.map(optionMap).toList(),
        'wifiWorkMode': workMode5g.map(optionMap).toList(),
        'bandWidth': bandWidth5g.map(optionMap).toList(),
        'channel_5g': channel5g,
        'channel_5g_default': channel5gDefault,
      },
    };
  }
}
