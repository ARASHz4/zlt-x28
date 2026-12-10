import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/wifi_clients.dart';
import 'package:zlt_x28/models/wifi_init_status.dart';
import 'package:zlt_x28/models/wifi_power.dart';
import 'package:zlt_x28/models/wlan_para.dart';
import 'package:zlt_x28/models/wps_config.dart';
import 'package:zlt_x28/models/wps_success_state.dart';
import 'package:zlt_x28/models/wireless_5g_advance.dart';
import 'package:zlt_x28/models/wireless_5g_config.dart';
import 'package:zlt_x28/models/wireless_advance.dart';
import 'package:zlt_x28/models/wireless_config.dart';
import 'package:zlt_x28/parse_json/wifi_parse_json.dart';

void main() {
  test('WirelessConfig parses panel fields and ssidList', () {
    final config = WirelessConfig.fromJson(<String, dynamic>{
      'ssid': 'dGVzdA==',
      'key': 'secret123',
      'wifiOpen': '1',
      'broadcast': '1',
      'authenticationType': '2',
      'wifiMode': '0',
      'isEdit': '0',
      'channel': 'auto',
      'bandWidth': '1',
      'wifiWorkMode': '2',
      'ssidList': <dynamic>['test', 'guest'],
      'wan_wlan2g_client_link_status': 'connected',
      'wan_wlan_client_reconnect_count': '3',
    });
    expect(config.ssid, 'dGVzdA==');
    expect(config.wifiMode, '0');
    expect(config.isEdit, '0');
    expect(config.channel, 'auto');
    expect(config.bandWidth, '1');
    expect(config.ssidList, <String>['test', 'guest']);
    expect(config.clientLinkStatus, 'connected');
    expect(config.reconnectCount, '3');
  });

  test('WirelessConfig ssidList accepts map form', () {
    final config = WirelessConfig.fromJson(<String, dynamic>{
      'ssidList': <String, dynamic>{'0': 'main', '1': 'guest'},
    });
    expect(config.ssidList, <String>['main', 'guest']);
  });

  test('WirelessConfig toJson omits null optional fields', () {
    final config = WirelessConfig(ssid: 'abc');
    final json = config.toJson();
    expect(json['ssid'], 'abc');
    expect(json.containsKey('wifiSames'), isFalse);
    expect(json.containsKey('wifiMode'), isFalse);
  });

  test('Wireless5gConfig parses wifiSames as bool and 2.4 propagation', () {
    final config = Wireless5gConfig.fromJson(<String, dynamic>{
      'ssid': 'dGVzdA==',
      'wifiOpen': '1',
      'wifiSames': '1',
      'wifiOpen_24': '1',
      'broadcast_24': '0',
      'wifiMode': '1',
      'ssidList': <dynamic>['test'],
    });
    expect(config.wifiSames, isTrue);
    expect(config.wifiOpen24, '1');
    expect(config.broadcast24, '0');
    expect(config.wifiMode, '1');
    expect(config.ssidList, <String>['test']);
  });

  test('Wireless5gConfig wifiSames false string parses false', () {
    final config = Wireless5gConfig.fromJson(<String, dynamic>{
      'wifiSames': '0',
    });
    expect(config.wifiSames, isFalse);
  });

  test('WirelessAdvance parses connectNum and limits', () {
    final advance = WirelessAdvance.fromJson(<String, dynamic>{
      'countryCode': 'IR',
      'txPower': '100',
      'channel': '6',
      'wifiWorkMode': '1',
      'bandWidth': '1',
      'maxNum': '32',
      'eliminateNum': '-75',
      'connectNum': '-70',
      'wifiOpen': '1',
      'wifiwmm': '0',
      'performance': '1',
      'maxNum24Limit': '64',
    });
    expect(advance.connectNum, '-70');
    expect(advance.eliminateNum, '-75');
    expect(advance.maxNum24Limit, '64');
    expect(advance.wifiOpen, isTrue);
    expect(advance.wifiwmm, isFalse);
  });

  test('WirelessAdvance toJson emits string booleans only', () {
    final advance = WirelessAdvance(wifiOpen: true, wifiwmm: false);
    final json = advance.toJson();
    expect(json['wifiOpen'], '1');
    expect(json['wifiwmm'], '0');
    expect(json.containsKey('performance'), isFalse);
    expect(json.containsKey('wifiPMF'), isFalse);
    expect(json.containsKey('apIsolateSw'), isFalse);
    expect(json.containsKey('domainEdit'), isFalse);
  });

  test('Wireless5gAdvance keeps dfsSwitch wire value inverted', () {
    final off = Wireless5gAdvance.fromJson(<String, dynamic>{
      'dfsSwitch': '0',
      'connectNum': '-65',
      'maxNumLimit': '128',
    });
    expect(off.dfsSwitch, '0');
    expect(off.connectNum, '-65');
    expect(off.maxNumLimit, '128');
    expect(off.toJson()['dfsSwitch'], '0');
    final on = Wireless5gAdvance(dfsSwitch: '1');
    expect(on.toJson()['dfsSwitch'], '1');
  });

  test('WifiInitStatus and InitPage parse panel keys', () {
    final status = WifiInitStatus.fromJson(<String, dynamic>{
      'wifiStatus': '1',
    });
    expect(status.wifiStatus, '1');
    final page = InitPage.fromJson(<String, dynamic>{'wlan5g_preferred': '1'});
    expect(page.wlan5gPreferred, '1');
    expect(page.toJson()['wlan5g_preferred'], '1');
  });

  test('WifiClientList parses wlan24g entries', () {
    final list = WifiClientList.fromJson(<String, dynamic>{
      'wlan24g_wifi_info': <dynamic>[
        <String, dynamic>{
          'user': 'phone',
          'mac': 'AA:BB:CC:DD:EE:FF',
          'ip': '192.168.70.10',
          'ssid': 'test',
          'rssi': '-48',
          'txrate': '866',
          'rxrate': '866',
        },
      ],
    }, 'wlan24g_wifi_info');
    expect(list.entries.length, 1);
    expect(list.entries.first.mac, 'AA:BB:CC:DD:EE:FF');
    expect(list.entries.first.ip, '192.168.70.10');
    expect(list.entries.first.rssi, '-48');
  });

  test('WifiPower parses both band values', () {
    final power = WifiPower.fromJson(<String, dynamic>{
      'txPower': '100',
      'txPower5g': '50',
    });
    expect(power.txPower, '100');
    expect(power.txPower5g, '50');
    expect(power.toJson(), <String, dynamic>{
      'txPower': '100',
      'txPower5g': '50',
    });
  });

  test('WpsSuccessState parses panel flag', () {
    final state = WpsSuccessState.fromJson(<String, dynamic>{
      'wps_is_success_state': '1',
    });
    expect(state.state, '1');
    expect(state.toJson()['wps_is_success_state'], '1');
  });

  test('WpsConfig parses 2.4 and 5G switches', () {
    final wps = WpsConfig.fromJson(<String, dynamic>{
      'wlan2g_wps_switch': '1',
      'wlan5g_wps_switch': '0',
    });
    expect(wps.wlan2gWpsSwitch, '1');
    expect(wps.wlan5gWpsSwitch, '0');
    expect(wps.toJson(), <String, dynamic>{
      'wlan2g_wps_switch': '1',
      'wlan5g_wps_switch': '0',
    });
  });

  test('WlanPara parses nested band options', () {
    final para = WlanPara.fromJson(<String, dynamic>{
      'authentication': <dynamic>[
        <String, dynamic>{'name': 'Open', 'value': '0'},
        <String, dynamic>{'name': 'WPA2-PSK', 'value': '2'},
      ],
      'countryCode': <dynamic>[
        <String, dynamic>{'name': 'Iran', 'value': 'IR'},
      ],
      'wlan_2g': <String, dynamic>{
        'txOption': <dynamic>[
          <String, dynamic>{'name': '100%', 'value': '100'},
        ],
        'wifiWorkMode': <dynamic>[
          <String, dynamic>{'name': 'b/g/n', 'value': '1'},
        ],
        'bandWidth': <dynamic>[
          <String, dynamic>{'name': '20MHz', 'value': '0'},
        ],
        'channel_2g': <dynamic>['1', '6', '11'],
        'channel_2g_default': 'auto',
      },
      'wlan_5g': <String, dynamic>{
        'txOption': <dynamic>[
          <String, dynamic>{'name': '50%', 'value': '50'},
        ],
        'channel_5g': <dynamic>['36', '44'],
        'channel_5g_default': 'auto',
      },
    });
    expect(para.authentication.length, 2);
    expect(para.authentication[1].name, 'WPA2-PSK');
    expect(para.authentication[1].value, '2');
    expect(para.countryCode.single.value, 'IR');
    expect(para.txOption2g.single.value, '100');
    expect(para.txOption5g.single.value, '50');
    expect(para.workMode2g.single.name, 'b/g/n');
    expect(para.bandWidth2g.single.value, '0');
    expect(para.channel2g, <String>['1', '6', '11']);
    expect(para.channel5g, <String>['36', '44']);
    expect(para.channel2gDefault, 'auto');
    expect(para.channel5gDefault, 'auto');
  });

  test('WlanPara channel map by country is preserved', () {
    final para = WlanPara.fromJson(<String, dynamic>{
      'wlan_2g': <String, dynamic>{
        'channel_2g': <String, dynamic>{
          'US': <dynamic>['1', '6', '11'],
          'IR': <dynamic>['1', '6'],
        },
      },
    });
    expect(para.channelsByCountry2g['US'], <String>['1', '6', '11']);
    expect(para.channelsByCountry2g['IR'], <String>['1', '6']);
  });

  test('WifiParseJson parses init status from raw map', () {
    final parse = WifiParseJson();
    final status = parse.wifiInitStatusResponse(<String, dynamic>{
      'success': true,
      'wifiStatus': '1',
    });
    expect(status?.wifiStatus, '1');
    final page = parse.initPageResponse(<String, dynamic>{
      'wlan5g_preferred': '0',
    });
    expect(page?.wlan5gPreferred, '0');
    final power = parse.wifiPowerResponse(<String, dynamic>{
      'txPower': '15',
      'txPower5g': '15',
    });
    expect(power?.txPower, '15');
    final wpsState = parse.wpsSuccessStateResponse(<String, dynamic>{
      'wps_is_success_state': '1',
    });
    expect(wpsState?.state, '1');
  });

  test('WifiParseJson returns null for invalid input', () {
    final parse = WifiParseJson();
    expect(parse.wifiInitStatusResponse(<int>[1, 2, 3]), isNull);
    expect(parse.wlanParaResponse(42), isNull);
    // Shared decode contract: null input yields an empty model.
    expect(parse.wifiPowerResponse(null)?.txPower, isNull);
  });

  test('WifiParseJson parses client lists', () {
    final parse = WifiParseJson();
    final clients24 = parse.wifiClients24Response(<String, dynamic>{
      'wlan24g_wifi_info': <dynamic>[
        <String, dynamic>{'mac': '11:22:33:44:55:66', 'ip': '10.0.0.2'},
      ],
    });
    expect(clients24?.entries.single.mac, '11:22:33:44:55:66');
    final clients5g = parse.wifiClients5gResponse(<String, dynamic>{
      'wlan5g_wifi_info': <dynamic>[],
    });
    expect(clients5g?.entries, isEmpty);
  });
}
