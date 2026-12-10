import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/acl_entry.dart';
import 'package:zlt_x28/models/ddos.dart';
import 'package:zlt_x28/models/dhcp_client_entry.dart';
import 'package:zlt_x28/models/firewall_switch.dart';
import 'package:zlt_x28/models/global_status.dart';
import 'package:zlt_x28/models/parent_time_entry.dart';
import 'package:zlt_x28/models/static_arp_entry.dart';

void main() {
  test('FirewallSwitch parses level', () {
    final fw = FirewallSwitch.fromJson(<String, dynamic>{
      'fw_switch': '1',
      'level': 'high',
    });
    expect(fw.fwSwitch, '1');
    expect(fw.level, 'high');
    expect(fw.toJson()['level'], 'high');
  });

  test('Ddos no longer posts ack flood key', () {
    final ddos = Ddos.fromJson(<String, dynamic>{
      'ddosSwich': '1',
      'ackFloodSwich': '1',
    });
    expect(ddos.ddosSwich, '1');
    expect(ddos.toJson(), <String, dynamic>{'ddosSwich': '1'});
  });

  test('AclEntry round-trips panel keys', () {
    final entry = AclEntry.fromJson(<String, dynamic>{
      'protocol': 'TCP',
      'ippro': 'IPV4',
      'srcIp': '192.168.0.2',
      'destIp': '8.8.8.8',
      'remark': 'test',
      'enableLink': true,
      'enableRule': false,
    });
    expect(entry.enableLink, isTrue);
    expect(entry.enableRule, isFalse);
    expect(entry.toJson()['srcIp'], '192.168.0.2');
    expect(entry.toJson()['enableRule'], isFalse);
  });

  test('StaticArpEntry parses ip mac remark', () {
    final entry = StaticArpEntry.fromJson(<String, dynamic>{
      'ip': '192.168.0.2',
      'mac': 'AA:BB:CC:DD:EE:FF',
      'ippro': 'IPV4',
      'remark': 'r',
      'enableRule': true,
    });
    expect(entry.mac, 'AA:BB:CC:DD:EE:FF');
    expect(entry.enableRule, isTrue);
  });

  test('ParentTimeEntry keeps scheduleDays csv', () {
    final entry = ParentTimeEntry.fromJson(<String, dynamic>{
      'mac': 'AA:BB:CC:DD:EE:FF',
      'startTime': '08:00',
      'endTime': '20:00',
      'scheduleDays': '1,2,3',
      'enableRule': true,
    });
    expect(entry.scheduleDays, '1,2,3');
    expect(entry.toJson()['scheduleDays'], '1,2,3');
  });

  test('DhcpClientList parses dhcp_list_info', () {
    final list = DhcpClientList.fromJson(<String, dynamic>{
      'dhcp_list_info': <dynamic>[
        <String, dynamic>{
          'hostname': 'phone',
          'mac': 'AA:BB:CC:DD:EE:FF',
          'ip': '192.168.0.50',
        },
      ],
    });
    expect(list.entries.single.hostname, 'phone');
    expect(list.entries.single.ip, '192.168.0.50');
  });

  test('GlobalStatus parses localIP', () {
    final status = GlobalStatus.fromJson(<String, dynamic>{
      'localIP': '192.168.0.1',
    });
    expect(status.localIp, '192.168.0.1');
    expect(status.toJson()['localIP'], '192.168.0.1');
  });
}
