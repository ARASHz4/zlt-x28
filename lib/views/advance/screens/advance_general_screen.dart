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

class AdvanceGeneralScreen extends StatefulWidget {
  const AdvanceGeneralScreen({super.key});

  @override
  State<AdvanceGeneralScreen> createState() {
    return _AdvanceGeneralScreenState();
  }
}

class _AdvanceGeneralScreenState extends State<AdvanceGeneralScreen> {
  final Map<String, Map<String, TextEditingController>> _controllers =
      <String, Map<String, TextEditingController>>{};
  final Map<String, bool> _switchValues = <String, bool>{};
  final Map<String, GlobalKey> _sectionKeys = <String, GlobalKey>{};
  String _displayValue = 'A';
  bool _rsrpOn = false;
  final TextEditingController _rsrpValueController = TextEditingController();
  String _sleepValue = '0';
  final TextEditingController _sleepCustomController = TextEditingController();
  String _warmSwitch = '1';
  final TextEditingController _warmValueController = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    for (final section in _controllers.values) {
      for (final controller in section.values) {
        controller.dispose();
      }
    }
    _rsrpValueController.dispose();
    _sleepCustomController.dispose();
    _warmValueController.dispose();
    super.dispose();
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

  void _seedFromState(AdvanceState state) {
    if (_seeded || state.loading) {
      return;
    }
    final warmSwitch = _rawStr(state.warmControl.warmSwitch);
    _warmSwitch = <String>['1', '2', '3'].contains(warmSwitch)
        ? warmSwitch
        : '1';
    _warmValueController.text = _rawStr(state.warmControl.warmValue);
    final buffer = _rawStr(state.displaySolution.buffer);
    _displayValue = <String>['A', 'B', 'C', 'D'].contains(buffer)
        ? buffer
        : 'A';
    final rsrpRaw = _rawStr(state.rsrpThreshold.rsrpThreshold);
    _rsrpOn = rsrpRaw.isNotEmpty && rsrpRaw != '0';
    _rsrpValueController.text = _rsrpOn ? rsrpRaw : '';
    final sleepRaw = _rawStr(state.sleep.sleepTime);
    if (<String>['5', '10', '30', '60', '120', '0'].contains(sleepRaw)) {
      _sleepValue = sleepRaw;
      _sleepCustomController.text = '';
    } else if (sleepRaw.isNotEmpty) {
      _sleepValue = 'custom';
      _sleepCustomController.text = sleepRaw;
    } else {
      _sleepValue = '0';
      _sleepCustomController.text = '';
    }
    for (final section in _controllers.values) {
      for (final controller in section.values) {
        controller.dispose();
      }
    }
    _controllers.clear();
    _switchValues.clear();
    for (final spec in _genericSpecs) {
      if (!<String>['ueConfig'].contains(spec.id)) {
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
        if (!state.loading) {
          _seedFromState(state);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }
        final busy = state.actionLoading;
        final sleepOptions = <String>[
          '5',
          '10',
          '30',
          '60',
          '120',
          'custom',
          '0',
        ];

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<AdvanceBloc>().add(const AdvanceRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                key: _keyFor('display'),
                title: t.displaySolution,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _displayValue,
                      decoration: InputDecoration(labelText: 'buffer'),
                      items: const <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(value: 'A', child: Text('A')),
                        DropdownMenuItem<String>(value: 'B', child: Text('B')),
                        DropdownMenuItem<String>(value: 'C', child: Text('C')),
                        DropdownMenuItem<String>(value: 'D', child: Text('D')),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _displayValue = value;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      context.read<AdvanceBloc>().add(
                        DisplaySolutionApplied(_displayValue),
                      );
                    }),
                  ],
                ),
              ),
              _genericSection(
                context,
                spec: _specById('ueConfig'),
                sectionKey: _keyFor('ueConfig'),
                raw: state.ueConfig.toJson(),
                busy: busy,
                onApply: () {
                  _applyGeneric(context, 'ueConfig', state);
                },
              ),
              SectionCard(
                key: _keyFor('rsrp'),
                title: t.rsrpThreshold,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.enabled, _rsrpOn, busy, (value) {
                      setState(() {
                        _rsrpOn = value;
                      });
                    }),
                    _textField(
                      _rsrpValueController,
                      'rsrpThreshold',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      context.read<AdvanceBloc>().add(
                        RsrpApplied(
                          enabled: _rsrpOn,
                          value: _rsrpValueController.text.trim(),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                key: _keyFor('warmControl'),
                title: t.warmControl,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      key: ValueKey<String>(_warmSwitch),
                      initialValue: _warmSwitch,
                      decoration: InputDecoration(labelText: t.warmControl),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text(t.warmOff),
                        ),
                        DropdownMenuItem<String>(
                          value: '2',
                          child: Text(t.warmManual),
                        ),
                        DropdownMenuItem<String>(
                          value: '3',
                          child: Text(t.warmAuto),
                        ),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _warmSwitch = value;
                              });
                            },
                    ),
                    if (_warmSwitch == '2') ...<Widget>[
                      const SizedBox(height: 12),
                      _textField(
                        _warmValueController,
                        t.warmThreshold,
                        enabled: !busy,
                      ),
                    ],
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      final threshold = _warmSwitch == '2'
                          ? _warmValueController.text.trim()
                          : '60';
                      final thresholdValue = int.tryParse(threshold) ?? 0;
                      if (_warmSwitch == '2' &&
                          (thresholdValue < 50 || thresholdValue > 90)) {
                        context.showError(message: t.invalidNumber);
                        return;
                      }
                      context.read<AdvanceBloc>().add(
                        WarmControlApplied(
                          WarmControl(
                            warmSwitch: _warmSwitch,
                            warmValue: threshold,
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                key: _keyFor('sleep'),
                title: t.sleepSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: sleepOptions.contains(_sleepValue)
                          ? _sleepValue
                          : '0',
                      decoration: InputDecoration(labelText: 'sleepTime'),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '5',
                          child: Text('5 ${t.minutesUnit}'),
                        ),
                        DropdownMenuItem<String>(
                          value: '10',
                          child: Text('10 ${t.minutesUnit}'),
                        ),
                        DropdownMenuItem<String>(
                          value: '30',
                          child: Text('30 ${t.minutesUnit}'),
                        ),
                        DropdownMenuItem<String>(
                          value: '60',
                          child: Text('1 ${t.hoursUnit}'),
                        ),
                        DropdownMenuItem<String>(
                          value: '120',
                          child: Text('2 ${t.hoursUnit}'),
                        ),
                        DropdownMenuItem<String>(
                          value: 'custom',
                          child: Text(t.customLabel),
                        ),
                        DropdownMenuItem<String>(
                          value: '0',
                          child: Text(t.sleepNever),
                        ),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _sleepValue = value;
                              });
                            },
                    ),
                    if (_sleepValue == 'custom') ...[
                      const SizedBox(height: 12),
                      _textField(
                        _sleepCustomController,
                        'sleepTime',
                        enabled: !busy,
                      ),
                    ],
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      final value = _sleepValue == 'custom'
                          ? _sleepCustomController.text.trim()
                          : _sleepValue;
                      context.read<AdvanceBloc>().add(SleepApplied(value));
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
