import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/dashboard_info.dart';
import 'package:zlt_x28/models/multi_wan_info.dart';
import 'package:zlt_x28/models/sys_status.dart';
import 'package:zlt_x28/models/wan_info.dart';
import 'package:zlt_x28/parse_json/device_parse_json.dart';
import 'package:zlt_x28/parse_json/network_parse_json.dart';

void main() {
  test('DashboardInfo parses canonical panel keys', () {
    final dash = DashboardInfo.fromJson(<String, dynamic>{
      'sent_data': '1024',
      'receive_data': '2048',
      'sent_speed': '12',
      'receive_speed': '48',
      'connections': '7',
      'rsrp': '-82',
    });
    expect(dash.sentData, '1024');
    expect(dash.receiveData, '2048');
    expect(dash.sentSpeed, '12');
    expect(dash.receiveSpeed, '48');
    expect(dash.connections, '7');
    expect(dash.rsrp, '-82');
  });

  test('DashboardInfo accepts alias keys', () {
    final dash = DashboardInfo.fromJson(<String, dynamic>{
      'send_traffic': '10',
      'received_traffic': '20',
      'upload_speed': '1',
      'download_speed': '2',
      'online_users': '3',
      'RSRP': '-70',
    });
    expect(dash.sentData, '10');
    expect(dash.receiveData, '20');
    expect(dash.sentSpeed, '1');
    expect(dash.receiveSpeed, '2');
    expect(dash.connections, '3');
    expect(dash.rsrp, '-70');
  });

  test('DashboardInfo skips empty and NULL values', () {
    final dash = DashboardInfo.fromJson(<String, dynamic>{
      'sent_data': 'NULL',
      'receive_data': '',
      'connections': '4',
    });
    expect(dash.sentData, isNull);
    expect(dash.receiveData, isNull);
    expect(dash.connections, '4');
    expect(dash.toJson(), <String, dynamic>{'connections': '4'});
  });

  test('WanInfo parses mobile wired and wlan groups', () {
    final wan = WanInfo.fromJson(<String, dynamic>{
      'wan_ip': '10.0.0.2',
      'wan_mac': 'aa:bb:cc:dd:ee:ff',
      'wan_dns': '8.8.8.8',
      'wan_dns2': '8.8.4.4',
      'wan_ipv6_ip': '2001:db8::2',
      'wan_ipv6_dns': '2001:db8::53',
      'wired_wan_ip': '192.168.1.2',
      'wired_wan_netmask': '255.255.255.0',
      'wired_wan_gateway': '192.168.1.1',
      'wired_wan_mac': '11:22:33:44:55:66',
      'wired_wan_dns': '1.1.1.1',
      'wired_wan_dns2': '9.9.9.9',
      'wlan_wan_ip': '172.16.0.2',
      'wlan_wan_gateway': '172.16.0.1',
    });
    expect(wan.wanIp, '10.0.0.2');
    expect(wan.wanMac, 'aa:bb:cc:dd:ee:ff');
    expect(wan.wanDns1, '8.8.8.8');
    expect(wan.wanDns2, '8.8.4.4');
    expect(wan.wanIpv6Ip, '2001:db8::2');
    expect(wan.wanIpv6Dns, '2001:db8::53');
    expect(wan.wiredWanIp, '192.168.1.2');
    expect(wan.wiredWanNetmask, '255.255.255.0');
    expect(wan.wiredWanDns2, '9.9.9.9');
    expect(wan.wlanWanIp, '172.16.0.2');
    expect(wan.wlanWanGateway, '172.16.0.1');
    final json = wan.toJson();
    expect(json['wan_dns1'], '8.8.8.8');
    expect(json['wlan_wan_ip'], '172.16.0.2');
  });

  test('WanInfo normalizes NULL to null', () {
    final wan = WanInfo.fromJson(<String, dynamic>{
      'wan_ip': 'NULL',
      'wan_dns1': 'NULL',
      'wan_dns': '8.8.8.8',
      'wan_status': 'NULL',
      'wired_wan_netstatus': 'connected',
    });
    expect(wan.wanIp, isNull);
    expect(wan.wanDns1, '8.8.8.8');
    expect(wan.wanStatus, 'connected');
  });

  test('SysStatus parses card type and wifi switches', () {
    final status = SysStatus.fromJson(<String, dynamic>{
      'signal_lvl': '4',
      'current_card_type': '1',
      'wlan2g_switch': '1',
      'wlan2g_switch_0': '1',
      'wlan5g_switch': '0',
      'wlan5g_switch_0': '1',
      'wifiDown': '0',
    });
    expect(status.currentCardType, '1');
    expect(status.wlan2gSwitch, '1');
    expect(status.wlan2gSwitch0, '1');
    expect(status.wlan5gSwitch, '0');
    expect(status.wlan5gSwitch0, '1');
    expect(status.wifiDown, '0');
    expect(status.toJson()['current_card_type'], '1');
  });

  test('MultiWanInfo parses entries list', () {
    final info = MultiWanInfo.fromJson(<String, dynamic>{
      'multi_wan_info': <dynamic>[
        <String, dynamic>{
          'apn_name': 'internet',
          'ip': '10.1.0.2',
          'gateway': '10.1.0.1',
          'status': 'connected',
        },
        <String, dynamic>{'name': 'wan2', 'wan_ip': '10.2.0.2'},
      ],
    });
    expect(info.entries.length, 2);
    expect(info.entries.first.apn, 'internet');
    expect(info.entries.first.ip, '10.1.0.2');
    expect(info.entries.first.gateway, '10.1.0.1');
    expect(info.entries[1].name, 'wan2');
    expect(info.entries[1].ip, '10.2.0.2');
  });

  test('MultiWiredWanInfo parses entries with mac and dns', () {
    final info = MultiWiredWanInfo.fromJson(<String, dynamic>{
      'multi_wired_wan_info': <dynamic>[
        <String, dynamic>{
          'wired_wan_ip': '192.168.9.2',
          'wired_wan_mac': 'aa:bb:cc:dd:ee:ff',
          'wired_wan_dns': '8.8.8.8',
          'wired_wan_dns2': '8.8.4.4',
          'status': 'connected',
        },
      ],
    });
    expect(info.entries.single.ip, '192.168.9.2');
    expect(info.entries.single.mac, 'aa:bb:cc:dd:ee:ff');
    expect(info.entries.single.dns1, '8.8.8.8');
    expect(info.entries.single.dns2, '8.8.4.4');
    expect(info.entries.single.status, 'connected');
  });

  test('MultiWanInfo empty payload yields no entries', () {
    expect(MultiWanInfo.fromJson(<String, dynamic>{}).entries, isEmpty);
    expect(MultiWiredWanInfo.fromJson(<String, dynamic>{}).entries, isEmpty);
  });

  test('Parsers decode dashboard and multi-wan payloads', () {
    final deviceParse = DeviceParseJson();
    final dash = deviceParse.dashboardInfoResponse(<String, dynamic>{
      'success': true,
      'sent_data': '5',
      'rsrp': '-75',
    });
    expect(dash?.sentData, '5');
    expect(dash?.rsrp, '-75');
    final networkParse = NetworkParseJson();
    final multi = networkParse.multiWanInfoResponse(<String, dynamic>{
      'multi_wan_info': <dynamic>[
        <String, dynamic>{'ip': '10.0.0.9'},
      ],
    });
    expect(multi?.entries.single.ip, '10.0.0.9');
    final wired = networkParse.multiWiredWanInfoResponse(<String, dynamic>{
      'multi_wired_wan_info': <dynamic>[],
    });
    expect(wired?.entries, isEmpty);
    expect(networkParse.multiWanInfoResponse(42), isNull);
  });
}
