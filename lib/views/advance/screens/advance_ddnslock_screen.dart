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
  const _SectionSpec(this.id, this.fields, this.switchKeys);

  final String id;
  final List<String> fields;
  final List<String> switchKeys;
}

const List<_SectionSpec> _genericSpecs = <_SectionSpec>[
  _SectionSpec('ueConfig', <String>[], <String>[
    'lteSwitch',
    'nrSwitch',
    'srs_sw',
  ]),
  _SectionSpec('warmControl', <String>[
    'fanSpeedStatus',
    'warmSwitch',
    'windSpeed',
  ], <String>[]),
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
  ),
  _SectionSpec(
    'tr069',
    <String>[
      'url',
      'userName',
      'passwd',
      'apn',
      'tr069_auth_type',
      'tr069_version',
      'connectionRequestPort',
      'linkUserName',
      'linkPasswd',
      'caFile',
      'caPwd',
      'noticeInterval',
      'editDisabled',
      'needCa',
    ],
    <String>[
      'enabled',
      'acsAuthEnabled',
      'cpeAuthEnabled',
      'autoUpdate',
      'noticeEnabled',
    ],
  ),
  _SectionSpec(
    'tr369',
    <String>[
      'url',
      'port',
      'loginName',
      'loginPsw',
      'version',
      'tr369_version',
      'transProto',
      'mtp',
      'publishTopic',
      'publishTopicFormat',
      'subscriTopic',
      'subscriTopicFormat',
      'endPointID',
    ],
    <String>['enabled'],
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
      'whiteList',
    ],
    <String>['protalSw'],
  ),
  _SectionSpec('telecomDm', <String>['receiveAdd', 'simCenterAdd'], <String>[]),
  _SectionSpec('linkDm', <String>['interval'], <String>['dmp']),
  _SectionSpec(
    'mqtt',
    <String>[
      'mqttIp',
      'mqttPort',
      'mqttUsername',
      'mqttPassword',
      'mqttPublishTopic',
      'mqttSubscribeTopic',
      'mqttPublishCount',
    ],
    <String>['mqttSw', 'mqttPublishSw', 'mqttSubscribeSw'],
  ),
  _SectionSpec(
    'ddns',
    <String>['service', 'hostname', 'username', 'password'],
    <String>['enable'],
  ),
  _SectionSpec(
    'sipAlg',
    <String>['sipPort', 'sipStartPort', 'sipEndPort'],
    <String>['sipSwich', 'sipRedirectSwitch'],
  ),
  _SectionSpec(
    'vpnGeneric',
    <String>[
      'vpn_mode',
      'vpn_url',
      'vpn_peer_ip',
      'vpn_local_ip',
      'vpn_mtu',
      'vpn_defualt',
      'username',
      'passwd',
      'presharedKey',
      'lns_tunnel_name',
      'lns_challenge_pass',
      'lac_local_ip',
      'lac_tunnel_name',
      'lac_challenge_pass',
    ],
    <String>['vpn_switch', 'vpn_nat', 'lns_auth_enable', 'lac_auth_enable'],
  ),
  _SectionSpec(
    'gre',
    <String>[
      'greIpValue',
      'peerIpValue',
      'tunnel',
      'url',
      'workLevel',
      'greDefaultGW',
      'greStatus',
    ],
    <String>['greSwitch', 'greNatSwitch', 'l2tpv3Switch'],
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
      'localId',
      'peerId',
      'preshare',
      'vpnMode',
    ],
    <String>['ipsecSwitch', 'ikeDpdSwitch', 'vpnSwitch'],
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
      'voipVersion',
    ],
    <String>[
      'volteSw',
      'voipSw',
      'proxySw',
      'altServerSw',
      'callWaitSw',
      'voiceAutoSw',
    ],
  ),
  _SectionSpec(
    'voiceAdvance',
    <String>['dialDelay', 'hotLine', 'slicTxGain', 'slicRxGain'],
    <String>['digtiSw', 'polaritySw'],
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
  bool _pciLockOn = false;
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
      initiallyExpanded: false,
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

  void _seedFromState(AdvanceState state) {
    if (_seeded || state.loading) {
      return;
    }
    _pciLockOn = _isOn(state.pciLock.pciSwitch);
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
                initiallyExpanded: false,
                key: _keyFor('pciLock'),
                title: t.pciLockSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile('pciSwitch', _pciLockOn, busy, (value) {
                      setState(() {
                        _pciLockOn = value;
                      });
                    }),
                    InfoRow(label: 'lockMode', value: _txt(_pciLockMode)),
                    const SizedBox(height: 8),
                    Text('4G: ', style: Theme.of(context).textTheme.titleSmall),
                    if (_pci4gList.isEmpty)
                      Text(t.noData)
                    else
                      for (var i = 0; i < _pci4gList.length; i++)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(_pci4gList[i]),
                          trailing: IconButton(
                            tooltip: t.delete,
                            icon: const Icon(Icons.delete_outline),
                            onPressed: busy
                                ? null
                                : () {
                                    setState(() {
                                      _pci4gList.removeAt(i);
                                    });
                                  },
                          ),
                        ),
                    const SizedBox(height: 8),
                    Text('5G: ', style: Theme.of(context).textTheme.titleSmall),
                    if (_pci5gList.isEmpty)
                      Text(t.noData)
                    else
                      for (var i = 0; i < _pci5gList.length; i++)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(_pci5gList[i]),
                          trailing: IconButton(
                            tooltip: t.delete,
                            icon: const Icon(Icons.delete_outline),
                            onPressed: busy
                                ? null
                                : () {
                                    setState(() {
                                      _pci5gList.removeAt(i);
                                    });
                                  },
                          ),
                        ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<AdvanceBloc>().add(
                                const PciScanRequested(),
                              );
                            },
                      icon: const Icon(Icons.radar),
                      label: Text(t.scanPci),
                    ),
                    if (state.pciScan.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        t.pciScanTitle,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      for (final pci in _splitCsv(state.pciScan.pcid4g))
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text('4G PCI $pci'),
                          trailing: TextButton(
                            onPressed: busy
                                ? null
                                : () {
                                    setState(() {
                                      if (!_pci4gList.contains(pci)) {
                                        _pci4gList.add(pci);
                                      }
                                    });
                                  },
                            child: Text(t.addToLockList),
                          ),
                        ),
                      for (final pci in _splitCsv(state.pciScan.pcid5g))
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text('5G PCI $pci'),
                          trailing: TextButton(
                            onPressed: busy
                                ? null
                                : () {
                                    setState(() {
                                      if (!_pci5gList.contains(pci)) {
                                        _pci5gList.add(pci);
                                      }
                                    });
                                  },
                            child: Text(t.addToLockList),
                          ),
                        ),
                    ],
                    const SizedBox(height: 12),
                    _applyButton(busy, () {
                      context.read<AdvanceBloc>().add(
                        PciLockApplied(
                          state.pciLock.copyWith(
                            pciSwitch: _pciLockOn ? '1' : '0',
                            lockMode: _pciLockMode,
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
                initiallyExpanded: false,
                key: _keyFor('antenna'),
                title: t.antennaStatusTitle,
                child: Column(
                  children: [
                    InfoRow(
                      label: 'antenna_status',
                      value: _txt(state.antenna.antennaStatus),
                    ),
                    InfoRow(
                      label: 'manual_status',
                      value: _txt(state.antenna.manualStatus),
                    ),
                    InfoRow(
                      label: 'antennaMode',
                      value: _txt(state.antenna.antennaMode),
                    ),
                    InfoRow(
                      label: 'antennaSw',
                      value: _txt(state.antenna.antennaSw),
                    ),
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
