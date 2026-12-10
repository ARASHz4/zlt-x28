import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/advance/bloc/advance_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/ue_config.dart';
import 'package:zlt_x28/models/warm_control.dart';
import 'package:zlt_x28/models/snmp.dart';
import 'package:zlt_x28/models/tr069.dart';
import 'package:zlt_x28/models/tr369.dart';
import 'package:zlt_x28/models/portal.dart';
import 'package:zlt_x28/models/telecom_dm.dart';
import 'package:zlt_x28/models/link_dm.dart';
import 'package:zlt_x28/models/mqtt.dart';
import 'package:zlt_x28/models/ddns.dart';
import 'package:zlt_x28/models/sip_alg.dart';
import 'package:zlt_x28/models/vpn_generic.dart';
import 'package:zlt_x28/models/gre.dart';
import 'package:zlt_x28/models/ipsec.dart';
import 'package:zlt_x28/models/vxlan.dart';
import 'package:zlt_x28/models/voice_basic.dart';
import 'package:zlt_x28/models/voice_advance.dart';
import 'package:zlt_x28/models/voip_advance.dart';

class _SectionSpec {
  const _SectionSpec(
    this.id,
    this.fields,
    this.switchKeys, {
    this.options = const <String, List<String>>{},
  });

  final String id;
  final List<String> fields;
  final List<String> switchKeys;
  final Map<String, List<String>> options;
}

const List<_SectionSpec> _genericSpecs = <_SectionSpec>[
  _SectionSpec('ueConfig', <String>[], <String>[
    'lteSwitch',
    'nrSwitch',
    'srs_sw',
  ]),
  _SectionSpec(
    'snmp',
    <String>[
      'port',
      'trapPort',
      'readCommunity',
      'writeCommunity',
      'authType',
      'authUsername',
      'authPass',
      'privType',
      'privPass',
      'trapIp',
    ],
    <String>['enable'],
    options: <String, List<String>>{
      'authType': <String>[
        'None',
        'MD5',
        'SHA',
        'SHA-224',
        'SHA-256',
        'SHA-384',
        'SHA-512',
      ],
      'privType': <String>['None', 'DES', 'AES-128', 'AES-192', 'AES-256'],
    },
  ),
  _SectionSpec(
    'tr069',
    <String>[
      'url',
      'userName',
      'passwd',
      'connectionRequestPort',
      'linkUserName',
      'linkPasswd',
      'noticeInterval',
    ],
    <String>['enabled', 'acsAuthEnabled', 'cpeAuthEnabled', 'noticeEnabled'],
  ),
  _SectionSpec(
    'tr369',
    <String>[
      'url',
      'port',
      'loginName',
      'loginPsw',
      'version',
      'transProto',
      'mtp',
      'publishTopic',
      'publishTopicFormat',
      'subscriTopic',
      'subscriTopicFormat',
      'endPointID',
    ],
    <String>['enabled'],
    options: <String, List<String>>{
      'mtp': <String>['MQTT', 'CoAP', 'STOMP', 'WebSocket'],
      'version': <String>['3.1', '3.1.1', '5.0'],
      'transProto': <String>['TCP/IP', 'TLS', 'WebSocket', 'WebSocketTLS'],
      'publishTopicFormat': <String>['TOPIC', 'TOPIC-SN'],
      'subscriTopicFormat': <String>['TOPIC', 'TOPIC-SN'],
    },
  ),
  _SectionSpec(
    'portal',
    <String>[
      'serverHostname',
      'serverHttpPort',
      'serverSslPort',
      'portalPort',
      'fragmentPortal',
      'fragmentLogin',
      'fragmentAuth',
      'fragmentPath',
      'fragmentPing',
      'heartTime',
    ],
    <String>['protalSw'],
  ),
  _SectionSpec('telecomDm', <String>['receiveAdd', 'simCenterAdd'], <String>[]),
  _SectionSpec('linkDm', <String>['interval'], <String>['dmp']),
  _SectionSpec(
    'mqtt',
    <String>['mqttIp', 'mqttPort', 'mqttUsername', 'mqttPassword'],
    <String>['mqttSw'],
  ),
  _SectionSpec(
    'ddns',
    <String>['service', 'hostname', 'username', 'password'],
    <String>['enable'],
    options: <String, List<String>>{
      'service': <String>['no-ip', 'changeip', 'dyndns', 'duckdns'],
    },
  ),
  _SectionSpec(
    'sipAlg',
    <String>['sipPort', 'sipStartPort', 'sipEndPort'],
    <String>['sipSwich'],
  ),
  _SectionSpec(
    'vpnGeneric',
    <String>[
      'vpn_mode',
      'vpn_url',
      'vpn_mtu',
      'username',
      'passwd',
      'presharedKey',
      'lns_tunnel_name',
      'lns_challenge_pass',
      'lac_local_ip',
      'lac_tunnel_name',
      'lac_challenge_pass',
    ],
    <String>[
      'vpn_switch',
      'vpn_nat',
      'lns_auth_enable',
      'lac_auth_enable',
      'vpn_defualt',
      'lnsCheckup',
      'IPSec',
    ],
    options: <String, List<String>>{
      'vpn_mode': <String>['0', '1'],
    },
  ),
  _SectionSpec(
    'gre',
    <String>['greIpValue', 'peerIpValue', 'url'],
    <String>['greSwitch'],
  ),
  _SectionSpec(
    'vxlan',
    <String>['tunnelName', 'remoteIP', 'dstport', 'vni'],
    <String>['vxlanSwitch'],
  ),
  _SectionSpec(
    'ipsec',
    <String>[
      'ruleName',
      'connectType',
      'mtu',
      'localIp',
      'localSubnetIp',
      'localMask',
      'peerIp',
      'peerSubnetIp',
      'peerMask',
      'ikeVersion',
      'ikeEncrypt',
      'ikeDic',
      'encrypt',
      'dic',
      'group',
      'ikeGroup',
      'lifeTime',
      'ikeLifeTime',
      'ikeDpddelay',
      'ikeDpdtimeout',
      'preshare',
    ],
    <String>['ipsecSwitch', 'ikeDpdSwitch'],
    options: <String, List<String>>{
      'connectType': <String>['tunnel', 'transport'],
      'ikeVersion': <String>['1', '2'],
      'ikeEncrypt': <String>['des', '3des', 'aes128', 'aes192', 'aes256'],
      'encrypt': <String>['des', '3des', 'aes128', 'aes192', 'aes256'],
      'ikeDic': <String>['md5', 'sha1', 'sha256'],
      'dic': <String>['md5', 'sha1', 'sha256'],
      'ikeGroup': <String>['modp768', 'modp1024', 'modp1536', 'modp2048'],
      'group': <String>['none', 'modp768', 'modp1024', 'modp1536', 'modp2048'],
    },
  ),
  _SectionSpec(
    'voiceBasic',
    <String>[
      'voiceType',
      'ims',
      'pdpType',
      'phoneName',
      'regAccount',
      'regPassword',
      'regAddress',
      'regDomain',
      'regPort',
      'authName',
      'proxyAddress',
      'proxyPort',
      'domainPort',
      'altRegAddress',
      'altRegDomain',
      'altRegPort',
      'altProxyAddress',
      'altProxyPort',
      'altDomainPort',
    ],
    <String>['volteSw', 'voipSw', 'proxySw', 'altServerSw', 'voiceAutoSw'],
    options: <String, List<String>>{
      'voiceType': <String>['0', '1'],
      'pdpType': <String>['IP', 'IPV6', 'IPV4V6'],
    },
  ),
  _SectionSpec(
    'voiceAdvance',
    <String>['dialDelay', 'hotLine', 'slicTxGain', 'slicRxGain', 'digitRules'],
    <String>['digtiSw', 'polaritySw'],
    options: <String, List<String>>{
      'slicTxGain': <String>['-2', '-1', '0', '1', '2'],
      'slicRxGain': <String>['-2', '-1', '0', '1', '2'],
      'dialDelay': <String>['3', '4', '5', '6', '7', '8', '9', '10'],
    },
  ),
  _SectionSpec(
    'voipAdvance',
    <String>[
      'rtpPortStart',
      'rtpPortEnd',
      'altRtpPortStart',
      'altRtpPortEnd',
      'dtmfMode',
      'expireDuration',
      'sessionDuration',
      'minSe',
      'sipTos',
      'rtpTos',
      'firstCompression',
      'secondCompression',
      'thridCompression',
      'parckLabel',
    ],
    <String>[
      'rtpSw',
      'sessionTimerSw',
      'srvSw',
      'hashSw',
      'authHeaderSw',
      'routeInfoSw',
      'removeHeaderSw',
      'cancellationSw',
      'noReinviteSw',
      'sdpSw',
      'vadSw',
      'udpInfoSw',
    ],
    options: <String, List<String>>{
      'parckLabel': <String>['0', '1', '2'],
      'dtmfMode': <String>['1', '0', '2', '9'],
      'firstCompression': <String>['1', '0', '2'],
      'secondCompression': <String>['1', '0', '2'],
      'thridCompression': <String>['1', '0', '2'],
    },
  ),
];

class AdvanceDdnsLockScreen extends StatefulWidget {
  const AdvanceDdnsLockScreen({super.key});

  @override
  State<AdvanceDdnsLockScreen> createState() {
    return _AdvanceDdnsLockScreenState();
  }
}

class _AdvanceDdnsLockScreenState extends State<AdvanceDdnsLockScreen> {
  final Map<String, Map<String, TextEditingController>> _controllers =
      <String, Map<String, TextEditingController>>{};
  final Map<String, bool> _switchValues = <String, bool>{};
  final Map<String, GlobalKey> _sectionKeys = <String, GlobalKey>{};
  String _pciSwitch = '0';
  bool _pciScanned = false;
  String _antennaDirection = 'auto';
  String _pciLockMode = '0';
  List<String> _pci4gList = <String>[];
  List<String> _pci5gList = <String>[];
  bool _seeded = false;

  @override
  void dispose() {
    for (final section in _controllers.values) {
      for (final controller in section.values) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  String _txt(dynamic value) {
    if (value == null) {
      return '-';
    }
    final text = value.toString().trim();
    if (text.isEmpty) {
      return '-';
    }
    return text;
  }

  String _rawStr(dynamic value) {
    if (value == null) {
      return '';
    }
    return value.toString().trim();
  }

  bool _isOn(dynamic value) {
    if (value == true || value == 1) {
      return true;
    }
    final text = _rawStr(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on' || text == 'yes';
  }

  Map<String, dynamic> _withoutMeta(Map<String, dynamic> data) {
    final result = <String, dynamic>{};
    for (final entry in data.entries) {
      if (entry.key == 'success' ||
          entry.key == 'cmd' ||
          entry.key == 'message') {
        continue;
      }
      result[entry.key] = entry.value;
    }
    return result;
  }

  Map<String, dynamic> _rawFor(String id, AdvanceState state) {
    if (id == 'ueConfig') {
      return state.ueConfig.toJson();
    }
    if (id == 'warmControl') {
      return state.warmControl.toJson();
    }
    if (id == 'snmp') {
      return state.snmp.toJson();
    }
    if (id == 'tr069') {
      return state.tr069.toJson();
    }
    if (id == 'tr369') {
      return state.tr369.toJson();
    }
    if (id == 'portal') {
      return state.portal.toJson();
    }
    if (id == 'telecomDm') {
      return state.telecomDm.toJson();
    }
    if (id == 'linkDm') {
      return state.linkDm.toJson();
    }
    if (id == 'mqtt') {
      return state.mqtt.toJson();
    }
    if (id == 'ddns') {
      return state.ddns.toJson();
    }
    if (id == 'sipAlg') {
      return state.sipAlg.toJson();
    }
    if (id == 'vpnGeneric') {
      return state.vpnGeneric.toJson();
    }
    if (id == 'gre') {
      return state.gre.toJson();
    }
    if (id == 'vxlan') {
      return state.vxlan.toJson();
    }
    if (id == 'ipsec') {
      return state.ipsec.toJson();
    }
    if (id == 'voiceBasic') {
      return state.voiceBasic.toJson();
    }
    if (id == 'voiceAdvance') {
      return state.voiceAdvance.toJson();
    }
    if (id == 'voipAdvance') {
      return state.voipAdvance.toJson();
    }
    return const <String, dynamic>{};
  }

  String _sectionTitle(AppLocalizations t, String id) {
    if (id == 'ueConfig') {
      return t.ueConfig;
    }
    if (id == 'warmControl') {
      return t.warmControl;
    }
    if (id == 'snmp') {
      return t.snmpSettings;
    }
    if (id == 'tr069') {
      return t.tr069Settings;
    }
    if (id == 'tr369') {
      return t.tr369Settings;
    }
    if (id == 'portal') {
      return t.portalSettings;
    }
    if (id == 'telecomDm') {
      return t.telecomDmSettings;
    }
    if (id == 'linkDm') {
      return t.linkDmSettings;
    }
    if (id == 'mqtt') {
      return t.mqttSettings;
    }
    if (id == 'ddns') {
      return t.ddnsSettings;
    }
    if (id == 'sipAlg') {
      return t.sipAlgSettings;
    }
    if (id == 'vpnGeneric') {
      return t.vpnGenericSettings;
    }
    if (id == 'gre') {
      return t.greSettings;
    }
    if (id == 'vxlan') {
      return t.vxlanSettings;
    }
    if (id == 'ipsec') {
      return t.ipsecSettings;
    }
    if (id == 'voiceBasic') {
      return t.voiceBasicSettings;
    }
    if (id == 'voiceAdvance') {
      return t.voiceAdvanceSettings;
    }
    if (id == 'voipAdvance') {
      return t.voipAdvanceSettings;
    }
    return id;
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    bool enabled = true,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      obscureText: obscure,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _switchTile(
    String title,
    bool value,
    bool busy,
    void Function(bool) onChanged,
  ) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title),
      value: value,
      onChanged: busy
          ? null
          : (selected) {
              onChanged(selected);
            },
    );
  }

  Widget _genericSection(
    BuildContext context, {
    required _SectionSpec spec,
    required Map<String, dynamic> raw,
    required bool busy,
    required VoidCallback onApply,
    Widget? header,
    Key? sectionKey,
  }) {
    final t = AppLocalizations.of(context)!;
    final controllers =
        _controllers[spec.id] ?? <String, TextEditingController>{};
    return SectionCard(
      key: sectionKey,
      title: _sectionTitle(t, spec.id),
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) ...[header, const SizedBox(height: 12)],
          for (final key in spec.switchKeys)
            _switchTile(key, _switchValues['${spec.id}:$key'] ?? false, busy, (
              value,
            ) {
              setState(() {
                _switchValues['${spec.id}:$key'] = value;
              });
            }),
          for (final field in spec.fields) ...[
            if (spec.options[field] != null)
              DropdownButtonFormField<String>(
                key: ValueKey<String>(
                  '${spec.id}-$field-${controllers[field]!.text}',
                ),
                initialValue:
                    spec.options[field]!.contains(controllers[field]!.text)
                    ? controllers[field]!.text
                    : spec.options[field]!.first,
                decoration: InputDecoration(labelText: field),
                items: spec.options[field]!.map((value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: busy
                    ? null
                    : (value) {
                        if (value != null) {
                          controllers[field]!.text = value;
                        }
                      },
              )
            else
              _textField(
                controllers[field]!,
                field,
                enabled: !busy,
                obscure: field.toLowerCase().contains('pass'),
              ),
            const SizedBox(height: 12),
          ],
          FilledButton.icon(
            onPressed: busy ? null : onApply,
            icon: const Icon(Icons.save_outlined),
            label: Text(busy ? t.loading : t.applySettings),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _buildGenericData(String id, AdvanceState state) {
    final data = _withoutMeta(_rawFor(id, state));
    final controllers = _controllers[id] ?? <String, TextEditingController>{};
    for (final entry in controllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    for (final spec in _genericSpecs) {
      if (spec.id != id) {
        continue;
      }
      for (final key in spec.switchKeys) {
        data[key] = (_switchValues['$id:$key'] ?? false) ? '1' : '0';
      }
    }
    return data;
  }

  void _applyGeneric(BuildContext context, String id, AdvanceState state) {
    final data = _buildGenericData(id, state);
    final bloc = context.read<AdvanceBloc>();
    if (id == 'ueConfig') {
      bloc.add(UeConfigApplied(UeConfig.fromJson(data)));
    } else if (id == 'warmControl') {
      bloc.add(WarmControlApplied(WarmControl.fromJson(data)));
    } else if (id == 'snmp') {
      bloc.add(SnmpApplied(Snmp.fromJson(data)));
    } else if (id == 'tr069') {
      bloc.add(Tr069Applied(Tr069.fromJson(data)));
    } else if (id == 'tr369') {
      bloc.add(Tr369Applied(Tr369.fromJson(data)));
    } else if (id == 'portal') {
      bloc.add(PortalApplied(Portal.fromJson(data)));
    } else if (id == 'telecomDm') {
      bloc.add(TelecomDmApplied(TelecomDm.fromJson(data)));
    } else if (id == 'linkDm') {
      bloc.add(LinkDmApplied(LinkDm.fromJson(data)));
    } else if (id == 'mqtt') {
      bloc.add(MqttApplied(MqttSettings.fromJson(data)));
    } else if (id == 'ddns') {
      bloc.add(DdnsApplied(Ddns.fromJson(data)));
    } else if (id == 'sipAlg') {
      bloc.add(SipAlgApplied(SipAlg.fromJson(data)));
    } else if (id == 'vpnGeneric') {
      bloc.add(VpnGenericApplied(VpnGeneric.fromJson(data)));
    } else if (id == 'gre') {
      bloc.add(GreApplied(Gre.fromJson(data)));
    } else if (id == 'vxlan') {
      bloc.add(VxlanApplied(Vxlan.fromJson(data)));
    } else if (id == 'ipsec') {
      bloc.add(IpsecApplied(Ipsec.fromJson(data)));
    } else if (id == 'voiceBasic') {
      bloc.add(VoiceBasicApplied(VoiceBasic.fromJson(data)));
    } else if (id == 'voiceAdvance') {
      bloc.add(VoiceAdvanceApplied(VoiceAdvance.fromJson(data)));
    } else if (id == 'voipAdvance') {
      bloc.add(VoipAdvanceApplied(VoipAdvance.fromJson(data)));
    }
  }

  _SectionSpec _specById(String id) {
    for (final spec in _genericSpecs) {
      if (spec.id == id) {
        return spec;
      }
    }
    return _genericSpecs.first;
  }

  Widget _applyButton(bool busy, VoidCallback onPressed) {
    final t = AppLocalizations.of(context)!;
    return FilledButton.icon(
      onPressed: busy ? null : onPressed,
      icon: const Icon(Icons.save_outlined),
      label: Text(busy ? t.loading : t.applySettings),
    );
  }

  GlobalKey _keyFor(String id) {
    return _sectionKeys.putIfAbsent(id, () {
      return GlobalKey();
    });
  }

  List<String> _splitCsv(dynamic value) {
    final text = _rawStr(value);
    if (text.isEmpty) {
      return <String>[];
    }
    return text
        .split(',')
        .map((part) {
          return part.trim();
        })
        .where((part) {
          return part.isNotEmpty;
        })
        .toList();
  }

  int _pciMaxNum(AdvanceState state) {
    final value = int.tryParse(_rawStr(state.pciLock.maxNum));
    if (value == null || value <= 0) {
      return 10;
    }
    return value;
  }

  bool _validatePciValue(
    BuildContext context,
    AdvanceState state,
    String value, {
    required bool is5g,
    int? excludeIndex,
  }) {
    final t = AppLocalizations.of(context)!;
    if (!RegExp(r'^\d+$').hasMatch(value)) {
      context.showError(message: t.invalidNumber);
      return false;
    }
    final number = int.tryParse(value) ?? 0;
    final int limit;
    if (_pciLockMode == '1') {
      limit = is5g ? 68719476735 : 268435455;
    } else {
      limit = is5g ? 1007 : 503;
    }
    if (number < 0 || number > limit) {
      context.showError(message: t.invalidNumber);
      return false;
    }
    final list = is5g ? _pci5gList : _pci4gList;
    for (var i = 0; i < list.length; i++) {
      if (i != excludeIndex && list[i] == value) {
        context.showError(message: t.sameCellRecord);
        return false;
      }
    }
    if (excludeIndex == null && list.length >= _pciMaxNum(state)) {
      context.showError(message: t.maxNumReached);
      return false;
    }
    return true;
  }

  Future<void> _showPciEntryDialog(
    BuildContext context, {
    required bool is5g,
    int? editIndex,
  }) async {
    final t = AppLocalizations.of(context)!;
    final state = context.read<AdvanceBloc>().state;
    final list = is5g ? _pci5gList : _pci4gList;
    final controller = TextEditingController(
      text: editIndex == null ? '' : list[editIndex],
    );
    String? errorText;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(editIndex == null ? t.add : t.edit),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    maxLength: 20,
                    decoration: InputDecoration(
                      labelText: is5g ? '5G PCI/ECI' : '4G PCI/ECI',
                    ),
                  ),
                  if (errorText != null) ...<Widget>[
                    const SizedBox(height: 8),
                    Text(
                      errorText!,
                      style: TextStyle(
                        color: Theme.of(context2).colorScheme.error,
                      ),
                    ),
                  ],
                ],
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    dialogContext.navigatorPop();
                  },
                  child: Text(t.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    final value = controller.text.trim();
                    // Validate against a scratch check mirroring the
                    // snackbar messages used by _validatePciValue.
                    var valid = true;
                    final number = int.tryParse(value);
                    final int limit;
                    if (_pciLockMode == '1') {
                      limit = is5g ? 68719476735 : 268435455;
                    } else {
                      limit = is5g ? 1007 : 503;
                    }
                    String? error;
                    if (number == null || number < 0 || number > limit) {
                      error = t.invalidNumber;
                      valid = false;
                    } else {
                      var duplicate = false;
                      for (var i = 0; i < list.length; i++) {
                        if (i != editIndex && list[i] == value) {
                          duplicate = true;
                        }
                      }
                      if (duplicate) {
                        error = t.sameCellRecord;
                        valid = false;
                      } else if (editIndex == null &&
                          list.length >= _pciMaxNum(state)) {
                        error = t.maxNumReached;
                        valid = false;
                      }
                    }
                    if (!valid) {
                      setDialogState(() {
                        errorText = error;
                      });
                      return;
                    }
                    setState(() {
                      if (editIndex == null) {
                        list.add(value);
                      } else {
                        list[editIndex] = value;
                      }
                    });
                    dialogContext.navigatorPop();
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    controller.dispose();
  }

  Widget _pciListSection(
    BuildContext context,
    AppLocalizations t, {
    required String label,
    required bool is5g,
    required bool busy,
  }) {
    final list = is5g ? _pci5gList : _pci4gList;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(label, style: Theme.of(context).textTheme.titleSmall),
            ),
            TextButton.icon(
              onPressed: busy
                  ? null
                  : () {
                      _showPciEntryDialog(context, is5g: is5g);
                    },
              icon: const Icon(Icons.add),
              label: Text(t.add),
            ),
          ],
        ),
        if (list.isEmpty)
          Text(t.noData)
        else
          for (var i = 0; i < list.length; i++)
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              title: Text(list[i]),
              trailing: Wrap(
                spacing: 4,
                children: <Widget>[
                  IconButton(
                    tooltip: t.edit,
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: busy
                        ? null
                        : () {
                            _showPciEntryDialog(
                              context,
                              is5g: is5g,
                              editIndex: i,
                            );
                          },
                  ),
                  IconButton(
                    tooltip: t.delete,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: busy
                        ? null
                        : () async {
                            final confirmed = await showDialog<bool>(
                              context: context,
                              builder: (dialogContext) {
                                return AlertDialog(
                                  title: Text(t.delete),
                                  content: Text(t.deleteMessageConfirm),
                                  actions: <Widget>[
                                    TextButton(
                                      onPressed: () {
                                        dialogContext.navigatorPop(false);
                                      },
                                      child: Text(t.cancel),
                                    ),
                                    FilledButton(
                                      onPressed: () {
                                        dialogContext.navigatorPop(true);
                                      },
                                      child: Text(t.confirm),
                                    ),
                                  ],
                                );
                              },
                            );
                            if (confirmed == true && context.mounted) {
                              setState(() {
                                list.removeAt(i);
                              });
                            }
                          },
                  ),
                ],
              ),
            ),
      ],
    );
  }

  String _antennaLabel(AppLocalizations t, String value) {
    if (value == 'auto') {
      return t.antennaAuto;
    }
    if (value == 'all') {
      return t.antennaAll;
    }
    if (value == 'front') {
      return t.antennaFront;
    }
    if (value == 'back') {
      return t.antennaBack;
    }
    return value.toUpperCase();
  }

  void _seedFromState(AdvanceState state) {
    if (_seeded || state.loading) {
      return;
    }
    final pciSwitch = _rawStr(state.pciLock.pciSwitch);
    _pciSwitch = <String>['0', '1', '2'].contains(pciSwitch) ? pciSwitch : '0';
    final manual = _rawStr(state.antenna.manualStatus);
    _antennaDirection = manual.isEmpty ? 'auto' : manual;
    _pciLockMode = _rawStr(state.pciLock.lockMode).isEmpty
        ? '0'
        : _rawStr(state.pciLock.lockMode);
    _pci4gList = _splitCsv(state.pciLock.pci4gList);
    _pci5gList = _splitCsv(state.pciLock.pci5gList);
    for (final section in _controllers.values) {
      for (final controller in section.values) {
        controller.dispose();
      }
    }
    _controllers.clear();
    _switchValues.clear();
    for (final spec in _genericSpecs) {
      if (!<String>['ddns', 'sipAlg'].contains(spec.id)) {
        continue;
      }
      final raw = _rawFor(spec.id, state);
      final controllers = <String, TextEditingController>{};
      for (final field in spec.fields) {
        controllers[field] = TextEditingController(text: _rawStr(raw[field]));
      }
      _controllers[spec.id] = controllers;
      for (final key in spec.switchKeys) {
        _switchValues['${spec.id}:$key'] = _isOn(raw[key]);
      }
    }
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<AdvanceBloc, AdvanceState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'saved') {
          context.showSnackBar(message: t.saved);
          _seeded = false;
        }
        if (state.successMessage == 'pci_scanned') {
          context.showSnackBar(message: t.pciScanned);
        }
        if (!state.loading) {
          _seedFromState(state);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }
        final busy = state.actionLoading;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<AdvanceBloc>().add(const AdvanceRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              _genericSection(
                context,
                spec: _specById('ddns'),
                sectionKey: _keyFor('ddns'),
                raw: state.ddns.toJson(),
                busy: busy,
                onApply: () {
                  _applyGeneric(context, 'ddns', state);
                },
                header: InfoRow(
                  label: 'status',
                  value: _txt(state.ddns.status),
                ),
              ),
              _genericSection(
                context,
                spec: _specById('sipAlg'),
                sectionKey: _keyFor('sipAlg'),
                raw: state.sipAlg.toJson(),
                busy: busy,
                onApply: () {
                  _applyGeneric(context, 'sipAlg', state);
                },
              ),
              SectionCard(
                key: _keyFor('pciLock'),
                title: t.pciLockSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    SegmentedButton<String>(
                      segments: <ButtonSegment<String>>[
                        ButtonSegment<String>(
                          value: '0',
                          label: Text(t.pciOff),
                        ),
                        ButtonSegment<String>(
                          value: '1',
                          label: Text(t.pciAutoLock),
                        ),
                        ButtonSegment<String>(
                          value: '2',
                          label: Text(t.pciManualLock),
                        ),
                      ],
                      selected: <String>{_pciSwitch},
                      onSelectionChanged: busy
                          ? null
                          : (selection) {
                              setState(() {
                                _pciSwitch = selection.first;
                              });
                            },
                    ),
                    if (_pciSwitch != '0') ...<Widget>[
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        key: ValueKey<String>(_pciLockMode),
                        initialValue: _pciLockMode,
                        decoration: InputDecoration(labelText: t.pciLockMode),
                        items: <DropdownMenuItem<String>>[
                          DropdownMenuItem<String>(
                            value: '0',
                            child: Text(t.pciModeEcgi),
                          ),
                          DropdownMenuItem<String>(
                            value: '1',
                            child: Text(t.pciModeEci),
                          ),
                        ],
                        onChanged: busy
                            ? null
                            : (value) {
                                if (value == null || value == _pciLockMode) {
                                  return;
                                }
                                setState(() {
                                  _pciLockMode = value;
                                });
                                context.read<AdvanceBloc>().add(
                                  PciLockModeApplied(value),
                                );
                              },
                      ),
                      const SizedBox(height: 12),
                      _pciListSection(
                        context,
                        t,
                        label: '4G: ',
                        is5g: false,
                        busy: busy,
                      ),
                      const SizedBox(height: 8),
                      _pciListSection(
                        context,
                        t,
                        label: '5G: ',
                        is5g: true,
                        busy: busy,
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: busy
                            ? null
                            : () {
                                setState(() {
                                  _pciScanned = true;
                                });
                                context.read<AdvanceBloc>().add(
                                  const PciScanRequested(),
                                );
                              },
                        icon: const Icon(Icons.radar),
                        label: Text(t.scanNeighborhood),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: busy
                            ? null
                            : () {
                                setState(() {
                                  _pciScanned = true;
                                });
                                context.read<AdvanceBloc>().add(
                                  const PciScanRequested(scanAll: true),
                                );
                              },
                        icon: const Icon(Icons.wifi_find_outlined),
                        label: Text(t.scanAllCells),
                      ),
                      if (_pciScanned) ...<Widget>[
                        const SizedBox(height: 12),
                        Text(
                          t.pciScanTitle,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        if (state.pciScan.cells4g.isEmpty &&
                            state.pciScan.cells5g.isEmpty)
                          Text(t.noCellData)
                        else ...<Widget>[
                          for (final cell in state.pciScan.cells4g)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              title: Text(
                                'PCI ${_txt(cell.pci)} • RSRP ${_txt(cell.rsrp)} • EARFCN ${_txt(cell.earfcn)}',
                              ),
                              subtitle: Text('ECI ${_txt(cell.cellId)}'),
                              trailing: TextButton(
                                onPressed: busy
                                    ? null
                                    : () {
                                        final value = _pciLockMode == '1'
                                            ? cell.cellId
                                            : cell.pci;
                                        if (_validatePciValue(
                                          context,
                                          state,
                                          value,
                                          is5g: false,
                                        )) {
                                          setState(() {
                                            _pci4gList.add(value);
                                          });
                                        }
                                      },
                                child: Text(t.addToLockList),
                              ),
                            ),
                          for (final cell in state.pciScan.cells5g)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              title: Text(
                                'PCI ${_txt(cell.pci)} • RSRP ${_txt(cell.rsrp)} • EARFCN ${_txt(cell.earfcn)}',
                              ),
                              subtitle: Text('NCI ${_txt(cell.cellId)}'),
                              trailing: TextButton(
                                onPressed: busy
                                    ? null
                                    : () {
                                        final value = _pciLockMode == '1'
                                            ? cell.cellId
                                            : cell.pci;
                                        if (_validatePciValue(
                                          context,
                                          state,
                                          value,
                                          is5g: true,
                                        )) {
                                          setState(() {
                                            _pci5gList.add(value);
                                          });
                                        }
                                      },
                                child: Text(t.addToLockList),
                              ),
                            ),
                        ],
                      ],
                    ],
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      context.read<AdvanceBloc>().add(
                        PciLockApplied(
                          state.pciLock.copyWith(
                            pciSwitch: _pciSwitch,
                            pci4gList: _pci4gList.join(','),
                            pci5gList: _pci5gList.join(','),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                key: _keyFor('antenna'),
                title: t.antennaStatusTitle,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    InfoRow(
                      label: 'antenna_status',
                      value: _txt(state.antenna.antennaStatus),
                    ),
                    InfoRow(
                      label: 'manual_status',
                      value: _txt(state.antenna.manualStatus),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      key: ValueKey<String>(_antennaDirection),
                      initialValue: _antennaDirection,
                      decoration: InputDecoration(
                        labelText: t.antennaDirection,
                      ),
                      items:
                          <String>[
                            'auto',
                            'all',
                            'front',
                            'back',
                            '36all 45all',
                            '36all 45A',
                            '36all 45B',
                            '36A 45all',
                            '36A 45A',
                            '36B 45all',
                            '36B 45A',
                            '36B 45B',
                          ].map((value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(_antennaLabel(t, value)),
                            );
                          }).toList(),
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _antennaDirection = value;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      context.read<AdvanceBloc>().add(
                        AntennaDirectionApplied(_antennaDirection),
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
