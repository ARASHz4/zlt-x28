import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/models/esim_info.dart';
import 'package:zlt_x28/models/l2tpv3.dart';
import 'package:zlt_x28/models/mesh_setting.dart';
import 'package:zlt_x28/models/slice_config.dart';
import 'package:zlt_x28/models/tr069.dart';
import 'package:zlt_x28/models/vpn_only_one.dart';
import 'package:zlt_x28/models/warm_control.dart';

void main() {
  test('WarmControl uses panel keys only', () {
    final warm = WarmControl.fromJson(<String, dynamic>{
      'warmSwitch': '2',
      'warmValue': '70',
      'fanSpeedStatus': '1',
    });
    expect(warm.warmSwitch, '2');
    expect(warm.warmValue, '70');
    expect(warm.toJson(), <String, dynamic>{
      'warmSwitch': '2',
      'warmValue': '70',
    });
  });

  test('Tr069 toJson excludes display-only and dropped keys', () {
    final tr069 = Tr069.fromJson(<String, dynamic>{
      'url': 'https://acs.example.com',
      'enabled': '1',
      'tr069_auth_type': 'digest',
      'tr069_connect_status': '0',
      'apn': 'internet',
      'autoUpdate': '1',
    });
    expect(tr069.tr069AuthType, 'digest');
    final json = tr069.toJson();
    expect(json.containsKey('tr069_auth_type'), isFalse);
    expect(json.containsKey('tr069_connect_status'), isFalse);
    expect(json.containsKey('apn'), isFalse);
    expect(json.containsKey('autoUpdate'), isFalse);
    expect(json['enabled'], '1');
  });

  test('SliceConfig parses panel keys', () {
    final slice = SliceConfig.fromJson(<String, dynamic>{
      'slice_sw': '1',
      'slice_dnn': 'dnn1',
      'slice_appid': 'app1',
      'slice_fqdn': 'fqdn1',
      'ip': '10.0.0.1',
      'port': '1234',
      'proid': '5',
    });
    expect(slice.sliceSw, isTrue);
    expect(slice.sliceDnn, 'dnn1');
    expect(slice.proid, '5');
  });

  test('EsimInfo parses GET 247 payload', () {
    final info = EsimInfo.fromJson(<String, dynamic>{
      'vendor': '2',
      'esim_sdk_version': '1.2',
      'e': '8900000000000000001',
      'iccid': '8986000000000000001',
      'imei': '350000000000001',
      'm': 'mval',
      'd': 'dval',
      'esim_status': '1',
    });
    expect(info.vendor, '2');
    expect(info.e, '8900000000000000001');
    expect(info.esimStatus, '1');
  });

  test('MeshSetting parses switch and role', () {
    final mesh = MeshSetting.fromJson(<String, dynamic>{
      'mesh_switch': '1',
      'mesh_role': '2',
      'curMode': '2',
    });
    expect(mesh.meshSwitch, isTrue);
    expect(mesh.meshRole, '2');
    expect(mesh.curMode, '2');
  });

  test('VpnOnlyOne and L2tpv3Status parse panel keys', () {
    final only = VpnOnlyOne.fromJson(<String, dynamic>{
      'vpn_switch': '0',
      'greSwitch': '1',
      'l2tpv3Switch': '0',
      'vxlanSwitch': '0',
      'ipsecSwitch': '0',
    });
    expect(only.greSwitch, '1');
    final status = L2tpv3Status.fromJson(<String, dynamic>{'status': 5});
    expect(status.status, '5');
  });

  test('L2tpEntry carries tunnel ids and state', () {
    final entry = L2tpEntry.fromJson(<String, dynamic>{
      'name': 't1',
      'localIP': '10.0.0.1',
      'peerIP': '10.0.0.2',
      'number': '0',
      'tunnelID': '100',
      'peertunnelID': '200',
      'sessionID': '300',
      'peersessionID': '400',
      'state': '1',
    });
    expect(entry.tunnelID, '100');
    expect(entry.peersessionID, '400');
    expect(entry.state, '1');
    expect(entry.toJson()['number'], '0');
  });
}
