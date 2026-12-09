import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/advance_api.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/advance/bloc/advance_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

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

class AdvancePage extends StatelessWidget {
  const AdvancePage({super.key, required this.client});

  final BaseHttpClient client;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AdvanceBloc>(
      create: (context) {
        return AdvanceBloc(advanceApi: AdvanceApi(client))
          ..add(const AdvanceStarted());
      },
      child: const _AdvanceView(),
    );
  }
}

class _AdvanceView extends StatefulWidget {
  const _AdvanceView();

  @override
  State<_AdvanceView> createState() {
    return _AdvanceViewState();
  }
}

class _AdvanceViewState extends State<_AdvanceView> {
  final Map<String, Map<String, TextEditingController>> _controllers =
      <String, Map<String, TextEditingController>>{};
  final Map<String, bool> _switchValues = <String, bool>{};
  String _displayValue = 'A';
  bool _rsrpOn = false;
  final TextEditingController _rsrpValueController = TextEditingController();
  String _sleepValue = '0';
  final TextEditingController _sleepCustomController = TextEditingController();
  bool _oneNetOn = false;
  bool _dmOn = false;
  bool _ipPassOn = false;
  final TextEditingController _ipPassMacController = TextEditingController();
  String _ipPassMode = '0';
  List<Map<String, dynamic>> _multiIpEntries = <Map<String, dynamic>>[];
  bool _pciLockOn = false;
  String _pciLockMode = '0';
  List<String> _pci4gList = <String>[];
  List<String> _pci5gList = <String>[];
  bool _l2tpSwitch = false;
  List<Map<String, dynamic>> _l2tpEntries = <Map<String, dynamic>>[];
  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> _sectionKeys = <String, GlobalKey>{};
  bool _seeded = false;

  @override
  void dispose() {
    for (final section in _controllers.values) {
      for (final controller in section.values) {
        controller.dispose();
      }
    }
    _rsrpValueController.dispose();
    _scrollController.dispose();
    _sleepCustomController.dispose();
    _ipPassMacController.dispose();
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
      return state.ueConfig;
    }
    if (id == 'warmControl') {
      return state.warmControl;
    }
    if (id == 'snmp') {
      return state.snmp;
    }
    if (id == 'tr069') {
      return state.tr069;
    }
    if (id == 'tr369') {
      return state.tr369;
    }
    if (id == 'portal') {
      return state.portal;
    }
    if (id == 'telecomDm') {
      return state.telecomDm;
    }
    if (id == 'linkDm') {
      return state.linkDm;
    }
    if (id == 'mqtt') {
      return state.mqtt;
    }
    if (id == 'ddns') {
      return state.ddns;
    }
    if (id == 'sipAlg') {
      return state.sipAlg;
    }
    if (id == 'vpnGeneric') {
      return state.vpnGeneric;
    }
    if (id == 'gre') {
      return state.gre;
    }
    if (id == 'vxlan') {
      return state.vxlan;
    }
    if (id == 'ipsec') {
      return state.ipsec;
    }
    if (id == 'voiceBasic') {
      return state.voiceBasic;
    }
    if (id == 'voiceAdvance') {
      return state.voiceAdvance;
    }
    if (id == 'voipAdvance') {
      return state.voipAdvance;
    }
    return const <String, dynamic>{};
  }

  List<Map<String, dynamic>> _copyMaps(dynamic value) {
    final result = <Map<String, dynamic>>[];
    if (value is List) {
      for (final item in value) {
        if (item is Map) {
          result.add(Map<String, dynamic>.from(item));
        }
      }
    }
    return result;
  }

  void _seedFromState(AdvanceState state) {
    if (_seeded || state.loading) {
      return;
    }
    final buffer = _rawStr(state.displaySolution['buffer']);
    _displayValue = <String>['A', 'B', 'C', 'D'].contains(buffer)
        ? buffer
        : 'A';
    final rsrpRaw = _rawStr(state.rsrpThreshold['rsrpThreshold']);
    _rsrpOn = rsrpRaw.isNotEmpty && rsrpRaw != '0';
    _rsrpValueController.text = _rsrpOn ? rsrpRaw : '';
    final sleepRaw = _rawStr(state.sleep['sleepTime']);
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
    _oneNetOn = _isOn(state.oneNet['onenet']);
    _dmOn = _isOn(state.dmPlatform['dm']);
    _ipPassOn = _isOn(state.ipPassthrough['ipPassSwitch']);
    _ipPassMacController.text = _rawStr(state.ipPassthrough['mac']);
    _ipPassMode = _rawStr(state.ipPassthrough['mode']).isEmpty
        ? '0'
        : _rawStr(state.ipPassthrough['mode']);

    _multiIpEntries = <Map<String, dynamic>>[];
    final multiNum =
        int.tryParse(_rawStr(state.multiIpPassthrough['multiPassNum'])) ?? 0;
    for (var i = 1; i <= multiNum; i++) {
      _multiIpEntries.add(<String, dynamic>{
        'flag': _isOn(state.multiIpPassthrough['ipPassFlag$i']),
        'mode': _rawStr(state.multiIpPassthrough['mode$i']),
        'mac': _rawStr(state.multiIpPassthrough['ipPassMac$i']),
      });
    }

    _pciLockOn = _isOn(state.pciLock['pciSwitch']);
    _pciLockMode = _rawStr(state.pciLock['lockMode']).isEmpty
        ? '0'
        : _rawStr(state.pciLock['lockMode']);
    _pci4gList = _splitCsv(state.pciLock['pci4gList']);
    _pci5gList = _splitCsv(state.pciLock['pci5gList']);

    _l2tpSwitch = _isOn(state.l2tpv3['l2tpv3Switch']);
    _l2tpEntries = _copyMaps(state.l2tpv3['datas']);

    for (final section in _controllers.values) {
      for (final controller in section.values) {
        controller.dispose();
      }
    }
    _controllers.clear();
    _switchValues.clear();
    for (final spec in _genericSpecs) {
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
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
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
      bloc.add(UeConfigApplied(data));
    } else if (id == 'warmControl') {
      bloc.add(WarmControlApplied(data));
    } else if (id == 'snmp') {
      bloc.add(SnmpApplied(data));
    } else if (id == 'tr069') {
      bloc.add(Tr069Applied(data));
    } else if (id == 'tr369') {
      bloc.add(Tr369Applied(data));
    } else if (id == 'portal') {
      bloc.add(PortalApplied(data));
    } else if (id == 'telecomDm') {
      bloc.add(TelecomDmApplied(data));
    } else if (id == 'linkDm') {
      bloc.add(LinkDmApplied(data));
    } else if (id == 'mqtt') {
      bloc.add(MqttApplied(data));
    } else if (id == 'ddns') {
      bloc.add(DdnsApplied(data));
    } else if (id == 'sipAlg') {
      bloc.add(SipAlgApplied(data));
    } else if (id == 'vpnGeneric') {
      bloc.add(VpnGenericApplied(data));
    } else if (id == 'gre') {
      bloc.add(GreApplied(data));
    } else if (id == 'vxlan') {
      bloc.add(VxlanApplied(data));
    } else if (id == 'ipsec') {
      bloc.add(IpsecApplied(data));
    } else if (id == 'voiceBasic') {
      bloc.add(VoiceBasicApplied(data));
    } else if (id == 'voiceAdvance') {
      bloc.add(VoiceAdvanceApplied(data));
    } else if (id == 'voipAdvance') {
      bloc.add(VoipAdvanceApplied(data));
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

  Future<Map<String, dynamic>?> _showMultiIpDialog(
    BuildContext context,
    Map<String, dynamic>? initial,
  ) async {
    final t = AppLocalizations.of(context)!;
    final modeController = TextEditingController(
      text: _rawStr(initial?['mode']),
    );
    final macController = TextEditingController(text: _rawStr(initial?['mac']));
    var flagValue = initial?['flag'] == true;
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(t.edit),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text('ipPassFlag'),
                    value: flagValue,
                    onChanged: (value) {
                      setDialogState(() {
                        flagValue = value;
                      });
                    },
                  ),
                  _textField(modeController, 'mode'),
                  const SizedBox(height: 12),
                  _textField(macController, t.macAddress),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    dialogContext.navigatorPop();
                  },
                  child: Text(t.cancel),
                ),
                FilledButton(
                  onPressed: () {
                    dialogContext.navigatorPop(<String, dynamic>{
                      'flag': flagValue,
                      'mode': modeController.text.trim(),
                      'mac': macController.text.trim(),
                    });
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    modeController.dispose();
    macController.dispose();
    return result;
  }

  Future<Map<String, dynamic>?> _showL2tpDialog(
    BuildContext context,
    Map<String, dynamic>? initial,
  ) async {
    final t = AppLocalizations.of(context)!;
    final nameController = TextEditingController(
      text: _rawStr(initial?['name']),
    );
    final localController = TextEditingController(
      text: _rawStr(initial?['localIP']),
    );
    final peerController = TextEditingController(
      text: _rawStr(initial?['peerIP']),
    );
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(t.edit),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _textField(nameController, 'name'),
              const SizedBox(height: 12),
              _textField(localController, 'localIP'),
              const SizedBox(height: 12),
              _textField(peerController, 'peerIP'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop();
              },
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () {
                dialogContext.navigatorPop(<String, dynamic>{
                  'name': nameController.text.trim(),
                  'localIP': localController.text.trim(),
                  'peerIP': peerController.text.trim(),
                });
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    nameController.dispose();
    localController.dispose();
    peerController.dispose();
    return result;
  }

  Future<bool> _confirmAction(BuildContext context, String message) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          content: Text(message),
          actions: [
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
    return confirm == true;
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

  void _scrollToSection(String id) {
    final keyContext = _keyFor(id).currentContext;
    if (keyContext == null) {
      return;
    }
    Scrollable.ensureVisible(
      keyContext,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      alignment: 0.05,
    );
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
        final sleepOptions = <String>[
          '5',
          '10',
          '30',
          '60',
          '120',
          'custom',
          '0',
        ];

        final chips = <(String, String)>[
          ('display', t.displaySolution),
          ('ueConfig', t.ueConfig),
          ('rsrp', t.rsrpThreshold),
          ('warmControl', t.warmControl),
          ('sleep', t.sleepSettings),
          ('snmp', t.snmpSettings),
          ('tr069', t.tr069Settings),
          ('tr369', t.tr369Settings),
          ('portal', t.portalSettings),
          ('oneNet', t.onenetSettings),
          ('dmPlatform', t.dmPlatformSettings),
          ('telecomDm', t.telecomDmSettings),
          ('linkDm', t.linkDmSettings),
          ('mqtt', t.mqttSettings),
          ('ipPassthrough', t.ipPassthroughSettings),
          ('multiIpPassthrough', t.multiIpPassthroughSettings),
          ('ddns', t.ddnsSettings),
          ('sipAlg', t.sipAlgSettings),
          ('pciLock', t.pciLockSettings),
          ('antenna', t.antennaStatusTitle),
          ('vpnGeneric', t.vpnGenericSettings),
          ('l2tpv3', t.l2tpv3Settings),
          ('gre', t.greSettings),
          ('ipsec', t.ipsecSettings),
          ('ipsecStatus', t.ipsecStatusTitle),
          ('vxlan', t.vxlanSettings),
          ('voiceBasic', t.voiceBasicSettings),
          ('voiceAdvance', t.voiceAdvanceSettings),
          ('voipAdvance', t.voipAdvanceSettings),
        ];

        return Column(
          children: [
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                children: [
                  for (final chip in chips)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        label: Text(chip.$2),
                        onPressed: () {
                          _scrollToSection(chip.$1);
                        },
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  _seeded = false;
                  context.read<AdvanceBloc>().add(const AdvanceRefreshed());
                },
                child: ListView(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  children: [
                    SectionCard(
                      initiallyExpanded: false,
                      key: _keyFor('display'),
                      title: t.displaySolution,
                      subtitle: t.currentSettings,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DropdownButtonFormField<String>(
                            initialValue: _displayValue,
                            decoration: InputDecoration(
                              labelText: 'buffer',
                              border: const OutlineInputBorder(),
                            ),
                            items: const <DropdownMenuItem<String>>[
                              DropdownMenuItem<String>(
                                value: 'A',
                                child: Text('A'),
                              ),
                              DropdownMenuItem<String>(
                                value: 'B',
                                child: Text('B'),
                              ),
                              DropdownMenuItem<String>(
                                value: 'C',
                                child: Text('C'),
                              ),
                              DropdownMenuItem<String>(
                                value: 'D',
                                child: Text('D'),
                              ),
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
                      raw: state.ueConfig,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'ueConfig', state);
                      },
                    ),
                    SectionCard(
                      initiallyExpanded: false,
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
                    _genericSection(
                      context,
                      spec: _specById('warmControl'),
                      sectionKey: _keyFor('warmControl'),
                      raw: state.warmControl,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'warmControl', state);
                      },
                    ),
                    SectionCard(
                      initiallyExpanded: false,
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
                            decoration: InputDecoration(
                              labelText: 'sleepTime',
                              border: const OutlineInputBorder(),
                            ),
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
                            context.read<AdvanceBloc>().add(
                              SleepApplied(value),
                            );
                          }),
                        ],
                      ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('snmp'),
                      sectionKey: _keyFor('snmp'),
                      raw: state.snmp,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'snmp', state);
                      },
                    ),
                    _genericSection(
                      context,
                      spec: _specById('tr069'),
                      sectionKey: _keyFor('tr069'),
                      raw: state.tr069,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'tr069', state);
                      },
                      header: InfoRow(
                        label: 'tr069_connect_status',
                        value: _txt(state.tr069['tr069_connect_status']),
                      ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('tr369'),
                      sectionKey: _keyFor('tr369'),
                      raw: state.tr369,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'tr369', state);
                      },
                    ),
                    _genericSection(
                      context,
                      spec: _specById('portal'),
                      sectionKey: _keyFor('portal'),
                      raw: state.portal,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'portal', state);
                      },
                    ),
                    SectionCard(
                      initiallyExpanded: false,
                      key: _keyFor('oneNet'),
                      title: t.onenetSettings,
                      subtitle: t.currentSettings,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _switchTile(t.onenetSettings, _oneNetOn, busy, (
                            value,
                          ) {
                            setState(() {
                              _oneNetOn = value;
                            });
                          }),
                          _applyButton(busy, () {
                            context.read<AdvanceBloc>().add(
                              OneNetApplied(_oneNetOn),
                            );
                          }),
                        ],
                      ),
                    ),
                    SectionCard(
                      initiallyExpanded: false,
                      key: _keyFor('dmPlatform'),
                      title: t.dmPlatformSettings,
                      subtitle: t.currentSettings,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _switchTile(t.dmPlatformSettings, _dmOn, busy, (
                            value,
                          ) {
                            setState(() {
                              _dmOn = value;
                            });
                          }),
                          _applyButton(busy, () {
                            context.read<AdvanceBloc>().add(DmApplied(_dmOn));
                          }),
                        ],
                      ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('telecomDm'),
                      sectionKey: _keyFor('telecomDm'),
                      raw: state.telecomDm,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'telecomDm', state);
                      },
                    ),
                    _genericSection(
                      context,
                      spec: _specById('linkDm'),
                      sectionKey: _keyFor('linkDm'),
                      raw: state.linkDm,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'linkDm', state);
                      },
                    ),
                    _genericSection(
                      context,
                      spec: _specById('mqtt'),
                      sectionKey: _keyFor('mqtt'),
                      raw: state.mqtt,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'mqtt', state);
                      },
                    ),
                    SectionCard(
                      initiallyExpanded: false,
                      key: _keyFor('ipPassthrough'),
                      title: t.ipPassthroughSettings,
                      subtitle: t.currentSettings,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          InfoRow(
                            label: 'networkMode',
                            value: _txt(state.ipPassthrough['networkMode']),
                          ),
                          Text(
                            t.ipPassWarning,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                          const SizedBox(height: 8),
                          _switchTile('ipPassSwitch', _ipPassOn, busy, (value) {
                            setState(() {
                              _ipPassOn = value;
                            });
                          }),
                          _textField(
                            _ipPassMacController,
                            t.macAddress,
                            enabled: !busy,
                          ),
                          const SizedBox(height: 12),
                          DropdownButtonFormField<String>(
                            initialValue: _ipPassMode,
                            decoration: InputDecoration(
                              labelText: 'mode',
                              border: const OutlineInputBorder(),
                            ),
                            items: const <DropdownMenuItem<String>>[
                              DropdownMenuItem<String>(
                                value: '0',
                                child: Text('0'),
                              ),
                              DropdownMenuItem<String>(
                                value: '1',
                                child: Text('1'),
                              ),
                            ],
                            onChanged: busy
                                ? null
                                : (value) {
                                    if (value == null) {
                                      return;
                                    }
                                    setState(() {
                                      _ipPassMode = value;
                                    });
                                  },
                          ),
                          const SizedBox(height: 12),
                          _applyButton(busy, () async {
                            final confirmed = await _confirmAction(
                              context,
                              t.ipPassWarning,
                            );
                            if (!confirmed || !context.mounted) {
                              return;
                            }
                            final data = _withoutMeta(state.ipPassthrough);
                            data['ipPassSwitch'] = _ipPassOn ? '1' : '0';
                            data['ipPassMac'] = _ipPassMacController.text
                                .trim();
                            data['mode'] = _ipPassMode;
                            if (!context.mounted) {
                              return;
                            }
                            context.read<AdvanceBloc>().add(
                              IpPassthroughApplied(data),
                            );
                          }),
                        ],
                      ),
                    ),
                    SectionCard(
                      initiallyExpanded: false,
                      key: _keyFor('multiIpPassthrough'),
                      title: t.multiIpPassthroughSettings,
                      subtitle: t.currentSettings,
                      trailing: TextButton.icon(
                        onPressed: busy
                            ? null
                            : () async {
                                final result = await _showMultiIpDialog(
                                  context,
                                  null,
                                );
                                if (result != null) {
                                  setState(() {
                                    _multiIpEntries.add(result);
                                  });
                                }
                              },
                        icon: const Icon(Icons.add),
                        label: Text(t.add),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (_multiIpEntries.isEmpty)
                            Text(t.noData)
                          else
                            for (var i = 0; i < _multiIpEntries.length; i++)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: Icon(
                                  _multiIpEntries[i]['flag'] == true
                                      ? Icons.check_circle_outline
                                      : Icons.cancel_outlined,
                                ),
                                title: Text(_txt(_multiIpEntries[i]['mac'])),
                                subtitle: Text(
                                  'mode: ${_rawStr(_multiIpEntries[i]['mode'])}',
                                ),
                                trailing: Wrap(
                                  spacing: 4,
                                  children: [
                                    IconButton(
                                      tooltip: t.edit,
                                      icon: const Icon(Icons.edit_outlined),
                                      onPressed: busy
                                          ? null
                                          : () async {
                                              final result =
                                                  await _showMultiIpDialog(
                                                    context,
                                                    _multiIpEntries[i],
                                                  );
                                              if (result != null) {
                                                setState(() {
                                                  _multiIpEntries[i] = result;
                                                });
                                              }
                                            },
                                    ),
                                    IconButton(
                                      tooltip: t.delete,
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: busy
                                          ? null
                                          : () {
                                              setState(() {
                                                _multiIpEntries.removeAt(i);
                                              });
                                            },
                                    ),
                                  ],
                                ),
                              ),
                          const SizedBox(height: 12),
                          _applyButton(busy, () {
                            final data = _withoutMeta(state.multiIpPassthrough);
                            data['multiPassNum'] = _multiIpEntries.length
                                .toString();
                            for (var i = 0; i < _multiIpEntries.length; i++) {
                              final entry = _multiIpEntries[i];
                              data['ipPassFlag${i + 1}'] = entry['flag'] == true
                                  ? '1'
                                  : '0';
                              data['mode${i + 1}'] = _rawStr(entry['mode']);
                              data['ipPassMac${i + 1}'] = _rawStr(entry['mac']);
                            }
                            context.read<AdvanceBloc>().add(
                              MultiIpPassthroughApplied(data),
                            );
                          }),
                        ],
                      ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('ddns'),
                      sectionKey: _keyFor('ddns'),
                      raw: state.ddns,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'ddns', state);
                      },
                      header: InfoRow(
                        label: 'status',
                        value: _txt(state.ddns['status']),
                      ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('sipAlg'),
                      sectionKey: _keyFor('sipAlg'),
                      raw: state.sipAlg,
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
                          Text(
                            '4G: ',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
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
                          Text(
                            '5G: ',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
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
                            for (final pci in _splitCsv(
                              state.pciScan['pcid_4g'],
                            ))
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
                            for (final pci in _splitCsv(
                              state.pciScan['pcid_5g'],
                            ))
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
                            final data = _withoutMeta(state.pciLock);
                            data['pciSwitch'] = _pciLockOn ? '1' : '0';
                            data['lockMode'] = _pciLockMode;
                            data['pci4gList'] = _pci4gList.join(',');
                            data['pci5gList'] = _pci5gList.join(',');
                            context.read<AdvanceBloc>().add(
                              PciLockApplied(data),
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
                            value: _txt(state.antenna['antenna_status']),
                          ),
                          InfoRow(
                            label: 'manual_status',
                            value: _txt(state.antenna['manual_status']),
                          ),
                          InfoRow(
                            label: 'antennaMode',
                            value: _txt(state.antenna['antennaMode']),
                          ),
                          InfoRow(
                            label: 'antennaSw',
                            value: _txt(state.antenna['antennaSw']),
                          ),
                        ],
                      ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('vpnGeneric'),
                      sectionKey: _keyFor('vpnGeneric'),
                      raw: state.vpnGeneric,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'vpnGeneric', state);
                      },
                      header: Column(
                        children: [
                          InfoRow(
                            label: 'vpn_status',
                            value: _txt(state.vpnGeneric['vpn_status']),
                          ),
                          InfoRow(
                            label: 'vpn_ipsec_status',
                            value: _txt(state.vpnGeneric['vpn_ipsec_status']),
                          ),
                        ],
                      ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('gre'),
                      sectionKey: _keyFor('gre'),
                      raw: state.gre,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'gre', state);
                      },
                    ),
                    SectionCard(
                      initiallyExpanded: false,
                      key: _keyFor('l2tpv3'),
                      title: t.l2tpv3Settings,
                      subtitle: t.currentSettings,
                      trailing: TextButton.icon(
                        onPressed: busy
                            ? null
                            : () async {
                                final result = await _showL2tpDialog(
                                  context,
                                  null,
                                );
                                if (result != null) {
                                  setState(() {
                                    _l2tpEntries.add(result);
                                  });
                                }
                              },
                        icon: const Icon(Icons.add),
                        label: Text(t.add),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _switchTile('l2tpv3Switch', _l2tpSwitch, busy, (
                            value,
                          ) {
                            setState(() {
                              _l2tpSwitch = value;
                            });
                          }),
                          if (_l2tpEntries.isEmpty)
                            Text(t.noData)
                          else
                            for (var i = 0; i < _l2tpEntries.length; i++)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text(_txt(_l2tpEntries[i]['name'])),
                                subtitle: Text(
                                  '${_rawStr(_l2tpEntries[i]['localIP'])} -> ${_rawStr(_l2tpEntries[i]['peerIP'])}',
                                ),
                                trailing: Wrap(
                                  spacing: 4,
                                  children: [
                                    IconButton(
                                      tooltip: t.edit,
                                      icon: const Icon(Icons.edit_outlined),
                                      onPressed: busy
                                          ? null
                                          : () async {
                                              final result =
                                                  await _showL2tpDialog(
                                                    context,
                                                    _l2tpEntries[i],
                                                  );
                                              if (result != null) {
                                                setState(() {
                                                  _l2tpEntries[i] = result;
                                                });
                                              }
                                            },
                                    ),
                                    IconButton(
                                      tooltip: t.delete,
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: busy
                                          ? null
                                          : () {
                                              setState(() {
                                                _l2tpEntries.removeAt(i);
                                              });
                                            },
                                    ),
                                  ],
                                ),
                              ),
                          const SizedBox(height: 12),
                          _applyButton(busy, () {
                            final data = _withoutMeta(state.l2tpv3);
                            data['l2tpv3Switch'] = _l2tpSwitch ? '1' : '0';
                            data['datas'] = _l2tpEntries;
                            context.read<AdvanceBloc>().add(
                              L2tpv3Applied(data),
                            );
                          }),
                        ],
                      ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('ipsec'),
                      sectionKey: _keyFor('ipsec'),
                      raw: state.ipsec,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'ipsec', state);
                      },
                    ),
                    SectionCard(
                      initiallyExpanded: false,
                      key: _keyFor('ipsecStatus'),
                      title: t.ipsecStatusTitle,
                      child: state.ipsecStatus.isEmpty
                          ? Text(t.noData)
                          : Column(
                              children: [
                                for (final entry
                                    in state.ipsecStatus.entries.take(16))
                                  if (entry.key != 'success' &&
                                      entry.key != 'cmd' &&
                                      entry.key != 'message')
                                    InfoRow(
                                      label: entry.key,
                                      value: _txt(entry.value),
                                    ),
                              ],
                            ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('vxlan'),
                      sectionKey: _keyFor('vxlan'),
                      raw: state.vxlan,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'vxlan', state);
                      },
                    ),
                    _genericSection(
                      context,
                      spec: _specById('voiceBasic'),
                      sectionKey: _keyFor('voiceBasic'),
                      raw: state.voiceBasic,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'voiceBasic', state);
                      },
                      header: Column(
                        children: [
                          InfoRow(
                            label: 'voipRegStatus',
                            value: _txt(state.voiceBasic['voipRegStatus']),
                          ),
                          InfoRow(
                            label: 'volteRegStatus',
                            value: _txt(state.voiceBasic['volteRegStatus']),
                          ),
                          InfoRow(
                            label: 'voipAuthStatus',
                            value: _txt(state.voiceBasic['voipAuthStatus']),
                          ),
                        ],
                      ),
                    ),
                    _genericSection(
                      context,
                      spec: _specById('voiceAdvance'),
                      sectionKey: _keyFor('voiceAdvance'),
                      raw: state.voiceAdvance,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'voiceAdvance', state);
                      },
                    ),
                    _genericSection(
                      context,
                      spec: _specById('voipAdvance'),
                      sectionKey: _keyFor('voipAdvance'),
                      raw: state.voipAdvance,
                      busy: busy,
                      onApply: () {
                        _applyGeneric(context, 'voipAdvance', state);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
