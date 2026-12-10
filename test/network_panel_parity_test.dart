import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/apn_config.dart';
import 'package:zlt_x28/models/arp_aging.dart';
import 'package:zlt_x28/models/broadband_config.dart';
import 'package:zlt_x28/models/lan_info.dart';
import 'package:zlt_x28/models/route_table.dart';
import 'package:zlt_x28/models/traffic_limit.dart';
import 'package:zlt_x28/models/wlan_wan_mode.dart';
import 'package:zlt_x28/parse_json/network_parse_json.dart';

void main() {
  test('LanInfo parses pool range and real interface', () {
    final lan = LanInfo.fromJson(<String, dynamic>{
      'lan_ip': '192.168.70.1',
      'lan_dhcp_enable': '1',
      'dhcp_start_ip': '192.168.70.100',
      'dhcp_end_ip': '192.168.70.200',
      'lan_real_iface': 'br0',
    });
    expect(lan.dhcpStartIp, '192.168.70.100');
    expect(lan.dhcpEndIp, '192.168.70.200');
    expect(lan.lanRealIface, 'br0');
    expect(lan.toJson()['dhcp_start_ip'], '192.168.70.100');
    expect(lan.toJson()['lan_real_iface'], 'br0');
  });

  test('RouteEntry computes netmaskBits from mask', () {
    expect(RouteEntry.computeNetmaskBits('255.255.255.0'), '24');
    expect(RouteEntry.computeNetmaskBits('255.255.0.0'), '16');
    expect(RouteEntry.computeNetmaskBits('255.0.0.0'), '8');
    expect(RouteEntry.computeNetmaskBits('255.255.255.255'), '32');
    expect(RouteEntry.computeNetmaskBits('255.0.255.0'), isNull);
    expect(RouteEntry.computeNetmaskBits('bad'), isNull);
  });

  test('RouteEntry toJson emits bool valid and computed bits', () {
    final entry = RouteEntry(
      ip: '10.0.0.0',
      netmask: '255.255.255.0',
      gateway: '10.0.0.1',
      ifName: 'WAN',
      valid: true,
    );
    final json = entry.toJson();
    expect(json['valid'], isTrue);
    expect(json['netmaskBits'], '24');
    final off = RouteEntry(valid: false);
    expect(off.toJson()['valid'], isFalse);
  });

  test('RouteEntry parses string valid from router', () {
    final entry = RouteEntry.fromJson(<String, dynamic>{
      'ip': '10.0.0.0',
      'valid': '1',
      'netmaskBits': '24',
    });
    expect(entry.valid, isTrue);
    expect(entry.netmaskBits, '24');
  });

  test('ArpAging parses panel key and aliases', () {
    expect(
      ArpAging.fromJson(<String, dynamic>{'arpTime': '300'}).arpTime,
      '300',
    );
    expect(
      ArpAging.fromJson(<String, dynamic>{'arp_aging': '60'}).arpTime,
      isNull,
    );
    expect(ArpAging.fromJson(<String, dynamic>{'aging': '120'}).arpTime, '120');
    expect(ArpAging(arpTime: '45').toJson(), <String, dynamic>{
      'arpTime': '45',
    });
  });

  test('WlanWanMode parses alias keys', () {
    final mode = WlanWanMode.fromJson(<String, dynamic>{
      'ssid': 'uplink',
      'security': '2',
      'key': 'secretpw',
    });
    expect(mode.ssid, 'uplink');
    expect(mode.encryption, '2');
    expect(mode.password, 'secretpw');
    expect(mode.toJson(), <String, dynamic>{
      'ssid': 'uplink',
      'encryption': '2',
      'password': 'secretpw',
    });
  });

  test('ApnConfig typed parse with nat name and select type', () {
    final apn = ApnConfig.fromJson(<String, dynamic>{
      'apnProfileName': 'Internet',
      'apnName': 'mcinet',
      'apnMTU': '1500',
      'apnNatName': 'nat0',
      'apnNat': '1',
      'selectType': '1',
      'authType': '2',
      'pppType': '1',
      'pppUsername': 'user',
      'pppPasswd': 'pass',
    });
    expect(apn.apnProfileName, 'Internet');
    expect(apn.apnName, 'mcinet');
    expect(apn.apnNatName, 'nat0');
    expect(apn.apnNat, isTrue);
    expect(apn.selectType, '1');
    expect(apn.authType, '2');
    final json = apn.toJson();
    expect(json['apnNat'], '1');
    expect(json['selectType'], '1');
    expect(json.containsKey('subcmd'), isFalse);
  });

  test('ApnConfig skips NULL values', () {
    final apn = ApnConfig.fromJson(<String, dynamic>{
      'apnName': 'NULL',
      'apnMTU': '',
    });
    expect(apn.apnName, isNull);
    expect(apn.apnMTU, isNull);
  });

  test('BroadbandConfig carries mode strategy and backup switch', () {
    final config = BroadbandConfig.fromJson(<String, dynamic>{
      'networkMode': '2',
      'priorityStrategy': '1',
      'uisMode': '1',
      'wifiMode2': '0',
      'wifiMode5': '1',
      'dhcpBackWs': '1',
      'vlanSw': '1',
      'vlanId': '10',
      'Dhcpv6Mode': '2',
    });
    expect(config.networkMode, '2');
    expect(config.priorityStrategy, '1');
    expect(config.uisMode, '1');
    expect(config.wifiMode2, '0');
    expect(config.wifiMode5, '1');
    expect(config.dhcpBackWs, '1');
    expect(config.vlanSw, '1');
    expect(config.toJson()['uisMode'], '1');
    expect(config.toJson()['vlanSw'], '1');
  });

  test('TrafficLimit carries statisticsReset', () {
    final limit = TrafficLimit.fromJson(<String, dynamic>{
      'usedFlow': '1024',
      'statisticsReset': '1',
      'dl_mon_flow': '2048',
    });
    expect(limit.statisticsReset, '1');
    expect(limit.usedFlow, '1024');
    expect(limit.toJson()['statisticsReset'], '1');
  });

  test('NetworkParseJson parses signal and arp payloads', () {
    final parse = NetworkParseJson();
    final signal = parse.networkSignalResponse(<String, dynamic>{
      'success': true,
      'RSRP': '-80',
      'RSRP_5G': '-95',
    });
    expect(signal, isNotNull);
    final arp = parse.arpAgingResponse(<String, dynamic>{'arpTime': '600'});
    expect(arp?.arpTime, '600');
    expect(parse.networkSignalResponse(42), isNull);
  });
}
