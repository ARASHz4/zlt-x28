import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/http/base_http_client.dart';
import 'package:zlt_x28/http/network_api.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class _DialogField {
  const _DialogField(this.key, this.label);

  final String key;
  final String label;
}

class _DialogSwitch {
  const _DialogSwitch(this.key, this.label, this.initial);

  final String key;
  final String label;
  final bool initial;
}

class _DialogResult {
  const _DialogResult({
    required this.values,
    required this.switches,
    required this.ports,
  });

  final Map<String, String> values;
  final Map<String, bool> switches;
  final Set<String> ports;
}

const List<String> _dhcpPortNames = <String>[
  'LAN1',
  'LAN2',
  'LAN3',
  'LAN4',
  'LAN5',
  'LAN6',
  'LAN7',
  'LAN8',
  '2.4G SSID1',
  '2.4G SSID2',
  '2.4G SSID3',
  '2.4G SSID4',
  '2.4G SSID5',
  '2.4G SSID6',
  '2.4G SSID7',
  '2.4G SSID8',
  '5G SSID1',
  '5G SSID2',
  '5G SSID3',
  '5G SSID4',
  '5G SSID5',
  '5G SSID6',
  '5G SSID7',
  '5G SSID8',
  'USB',
];

const List<String> _vlanPortNames = <String>[
  'LAN1',
  'LAN2',
  'LAN3',
  'LAN4',
  'LAN5',
  'LAN6',
  'LAN7',
  'LAN8',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  '',
  'USB',
];

const List<String> _broadbandFields = <String>[
  'LinkMode',
  'IpVersion',
  'IpMode',
  'IpAddr4',
  'Submask4',
  'Gateway4',
  'FirstDns4',
  'SecDns4',
  'backupDns1',
  'backupDns2',
  'backupGateway',
  'backupNetmask',
  'IpAddr6',
  'IpAddr6Len',
  'Gateway6',
  'FirstDns6',
  'SecDns6',
  'Dhcpv6Mode',
  'MTU',
  'MRU',
  'UserName',
  'PassWd',
  'MacClone',
  'vlanId',
  'NatEnable',
  'dhcpSw',
];

const List<String> _netModeFields = <String>[
  'priorityStrategy',
  'wanRouter',
  'wanRouter1',
  'wanRouter2',
  'wanRouter3',
  'apnRouter0',
  'apnRouter1',
  'apnRouter2',
  'apnRouter3',
  'apnNum',
  'wanNum',
  'wifi2Router',
  'wifi5Router',
  'wifiMode2',
  'wifiMode5',
  'lanMark',
];

const List<String> _wanLinkFields = <String>[
  'LinkDetectAction',
  'checkWanLinkDetectMode',
  'selectType',
  'wanLinkDetectSwitch',
  'wanLinkDetectCheckTime',
  'wanLinkDetectIP1',
  'wanLinkDetectIP2',
  'wanLinkDetectIP3',
  'dnsv4_server_sw',
  'dnsv4_server1',
  'dnsv4_server2',
  'dnsv4_server3',
  'dnsv6_server_sw',
  'dnsv6_server1',
  'dnsv6_server2',
  'dnsv6_server3',
  'dial_wait_time',
  'reboot_wait_time',
  'wan_mode',
  'IpVersion',
  'LinkMode',
];

class NetworkPage extends StatelessWidget {
  const NetworkPage({super.key, required this.client});

  final BaseHttpClient client;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<NetworkBloc>(
      create: (context) {
        return NetworkBloc(networkApi: NetworkApi(client))
          ..add(const NetworkStarted());
      },
      child: const _NetworkView(),
    );
  }
}

class _NetworkView extends StatefulWidget {
  const _NetworkView();

  @override
  State<_NetworkView> createState() {
    return _NetworkViewState();
  }
}

class _NetworkViewState extends State<_NetworkView> {
  final TextEditingController _lanIpController = TextEditingController();
  final TextEditingController _netMaskController = TextEditingController();
  final TextEditingController _ipBeginController = TextEditingController();
  final TextEditingController _ipEndController = TextEditingController();
  final TextEditingController _expireTimeController = TextEditingController();
  final TextEditingController _mainDnsController = TextEditingController();
  final TextEditingController _viceDnsController = TextEditingController();
  final TextEditingController _mtuController = TextEditingController();
  final TextEditingController _relayIp1Controller = TextEditingController();
  final TextEditingController _relayIp2Controller = TextEditingController();
  final TextEditingController _domainSuffixController = TextEditingController();
  final TextEditingController _ipv6StartController = TextEditingController();
  final TextEditingController _ipv6EndController = TextEditingController();
  final TextEditingController _ipv6MainDnsController = TextEditingController();
  final TextEditingController _ipv6ViceDnsController = TextEditingController();

  bool _dhcpEnabled = false;
  bool _relayEnabled = false;
  String _ipv6Mode = '0';
  Set<String> _dhcpPorts = <String>{};
  List<Map<String, dynamic>> _reserve = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _bindings = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _multiEntries = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _vlanEntries = <Map<String, dynamic>>[];
  List<Map<String, dynamic>> _routes = <Map<String, dynamic>>[];
  bool _autoDial = false;
  bool _flightMode = false;
  bool _lteCA = false;
  bool _nrCA = false;
  bool _limitSwitch = false;
  bool _flowSmsSwitch = false;
  bool _natFlowSmsSwitch = false;
  bool _intlFlowSmsSwitch = false;
  String _flowUnit = '0';
  final TextEditingController _limitSizeController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _warnPercentageController =
      TextEditingController();
  final TextEditingController _nationLimitController = TextEditingController();
  final TextEditingController _nationWarnController = TextEditingController();
  final TextEditingController _intlLimitController = TextEditingController();
  final TextEditingController _intlWarnController = TextEditingController();
  final TextEditingController _flowNoticeNumberController =
      TextEditingController();
  final TextEditingController _flowNoticeTextController =
      TextEditingController();
  final TextEditingController _nationNoticeNumberController =
      TextEditingController();
  final TextEditingController _nationNoticeTextController =
      TextEditingController();
  final TextEditingController _intlNoticeNumberController =
      TextEditingController();
  final TextEditingController _intlNoticeTextController =
      TextEditingController();
  bool _bbNatEnable = true;
  bool _bbDhcpSw = false;
  final Map<String, TextEditingController> _bbControllers =
      <String, TextEditingController>{};
  final Map<String, TextEditingController> _mwControllers =
      <String, TextEditingController>{};
  final Map<String, bool> _mwSwitches = <String, bool>{};
  List<String> _mwFields = <String>[];
  final Map<String, TextEditingController> _wlControllers =
      <String, TextEditingController>{};
  bool _wlSwitch = false;
  bool _wlDns4Sw = false;
  bool _wlDns6Sw = false;
  String _netMode277 = '1';
  bool _ipPassSwitch = false;
  bool _wanLinkDetectSwitch277 = false;
  final Map<String, TextEditingController> _nmControllers =
      <String, TextEditingController>{};

  bool _seeded = false;

  @override
  void dispose() {
    _lanIpController.dispose();
    _netMaskController.dispose();
    _ipBeginController.dispose();
    _ipEndController.dispose();
    _expireTimeController.dispose();
    _mainDnsController.dispose();
    _viceDnsController.dispose();
    _mtuController.dispose();
    _relayIp1Controller.dispose();
    _relayIp2Controller.dispose();
    _domainSuffixController.dispose();
    _ipv6StartController.dispose();
    _ipv6EndController.dispose();
    _ipv6MainDnsController.dispose();
    _ipv6ViceDnsController.dispose();
    _limitSizeController.dispose();
    _startDateController.dispose();
    _warnPercentageController.dispose();
    _nationLimitController.dispose();
    _nationWarnController.dispose();
    _intlLimitController.dispose();
    _intlWarnController.dispose();
    _flowNoticeNumberController.dispose();
    _flowNoticeTextController.dispose();
    _nationNoticeNumberController.dispose();
    _nationNoticeTextController.dispose();
    _intlNoticeNumberController.dispose();
    _intlNoticeTextController.dispose();
    for (final controller in _bbControllers.values) {
      controller.dispose();
    }
    for (final controller in _mwControllers.values) {
      controller.dispose();
    }
    for (final controller in _wlControllers.values) {
      controller.dispose();
    }
    for (final controller in _nmControllers.values) {
      controller.dispose();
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

  Set<String> _decodePorts(String hex, List<String> names) {
    final result = <String>{};
    final value = int.tryParse(hex, radix: 16) ?? 0;
    for (var i = 0; i < names.length; i++) {
      if (names[i].isEmpty) {
        continue;
      }
      if (((value >> i) & 1) == 1) {
        result.add(names[i]);
      }
    }
    return result;
  }

  String _encodePorts(Set<String> selected, List<String> names) {
    var value = 0;
    for (var i = 0; i < names.length; i++) {
      if (names[i].isNotEmpty && selected.contains(names[i])) {
        value |= (1 << i);
      }
    }
    return value.toRadixString(16);
  }

  List<Map<String, dynamic>> _copyMaps(List<dynamic> items) {
    final result = <Map<String, dynamic>>[];
    for (final item in items) {
      if (item is Map) {
        result.add(Map<String, dynamic>.from(item));
      }
    }
    return result;
  }

  String _expireWithH(dynamic value) {
    final text = _rawStr(value);
    if (text.isEmpty) {
      return text;
    }
    final digits = int.tryParse(text);
    if (digits != null) {
      return '${digits}h';
    }
    return text;
  }

  String _normalizeMac(String value) {
    final pairs = RegExp(r'[0-9a-fA-F]{2}').allMatches(value).map((m) {
      return m.group(0)!;
    }).toList();
    if (pairs.length != 6) {
      return '';
    }
    return pairs.join(':').toUpperCase();
  }

  List<Map<String, dynamic>> _parseMultiEntries(Map<String, dynamic> raw) {
    final result = <Map<String, dynamic>>[];
    for (var t = 1; t <= 16; t++) {
      final lanIp = _rawStr(raw['lanIp$t']);
      if (lanIp.isEmpty) {
        continue;
      }
      result.add(<String, dynamic>{
        'lanIp': lanIp,
        'netMask': _rawStr(raw['netMask$t']),
        'dhcpServer': _isOn(raw['dhcpServer$t']),
        'mainDns': _rawStr(raw['mainDns$t']),
        'viceDns': _rawStr(raw['viceDns$t']),
        'ipBegin': _rawStr(raw['ipBegin$t']),
        'ipEnd': _rawStr(raw['ipEnd$t']),
        'expireTime': _rawStr(raw['expireTime$t']),
        'ipv6_mode': _rawStr(raw['ipv6_mode$t']),
        'ipv6_startIp': _rawStr(raw['ipv6_startIp$t']),
        'ipv6_endIp': _rawStr(raw['ipv6_endIp$t']),
        'ipv6_main_dns': _rawStr(raw['ipv6_main_dns$t']),
        'ipv6_vice_dns': _rawStr(raw['ipv6_vice_dns$t']),
        'bindPort': _decodePorts(_rawStr(raw['bindPort$t']), _dhcpPortNames),
      });
    }
    return result;
  }

  List<Map<String, dynamic>> _parseVlanEntries(Map<String, dynamic> raw) {
    final result = <Map<String, dynamic>>[];
    for (var i = 0; i < 16; i++) {
      final vlanId = _rawStr(raw['vlanId$i']);
      if (vlanId.isEmpty) {
        continue;
      }
      result.add(<String, dynamic>{
        'vlanId': vlanId,
        'vlanIp': _rawStr(raw['vlanIp$i']),
        'vlanNetMask': _rawStr(raw['vlanNetMask$i']),
        'vlanDhcpServer': _isOn(raw['vlanDhcpServer$i']),
        'vlanMainDns': _rawStr(raw['vlanMainDns$i']),
        'vlanViceDns': _rawStr(raw['vlanViceDns$i']),
        'vlanIpBegin': _rawStr(raw['vlanIpBegin$i']),
        'vlanIpEnd': _rawStr(raw['vlanIpEnd$i']),
        'vlanExpireTime': _rawStr(raw['vlanExpireTime$i']),
        'ipv6_mode': _rawStr(raw['ipv6_mode$i']),
        'ipv6_startIp': _rawStr(raw['ipv6_startIp$i']),
        'ipv6_endIp': _rawStr(raw['ipv6_endIp$i']),
        'ipv6_main_dns': _rawStr(raw['ipv6_main_dns$i']),
        'ipv6_vice_dns': _rawStr(raw['ipv6_vice_dns$i']),
        'vlanbindPort': _decodePorts(
          _rawStr(raw['vlanbindPort$i']),
          _vlanPortNames,
        ),
      });
    }
    return result;
  }

  void _seedFromState(NetworkState state) {
    if (_seeded || state.loading) {
      return;
    }
    final dhcp = state.dhcp;
    _lanIpController.text = _rawStr(dhcp['lanIp']);
    _netMaskController.text = _rawStr(dhcp['netMask']);
    _ipBeginController.text = _rawStr(dhcp['ipBegin']);
    _ipEndController.text = _rawStr(dhcp['ipEnd']);
    _expireTimeController.text = _rawStr(dhcp['expireTime']);
    _mainDnsController.text = _rawStr(dhcp['main_dns']);
    _viceDnsController.text = _rawStr(dhcp['vice_dns']);
    _mtuController.text = _rawStr(dhcp['mtu']);
    _relayIp1Controller.text = _rawStr(dhcp['relay_server_ip1']);
    _relayIp2Controller.text = _rawStr(dhcp['relay_server_ip2']);
    _domainSuffixController.text = _rawStr(dhcp['dns_domain_suffix']);
    _ipv6StartController.text = _rawStr(dhcp['ipv6_startIp']);
    _ipv6EndController.text = _rawStr(dhcp['ipv6_endIp']);
    _ipv6MainDnsController.text = _rawStr(dhcp['ipv6_main_dns']);
    _ipv6ViceDnsController.text = _rawStr(dhcp['ipv6_vice_dns']);
    _dhcpEnabled = _isOn(dhcp['dhcpServer']);
    _relayEnabled = _isOn(dhcp['relay_sw']);
    final mode = _rawStr(dhcp['ipv6_mode']);
    _ipv6Mode = (mode == '1' || mode == '2') ? mode : '0';
    _dhcpPorts = _decodePorts(_rawStr(dhcp['bindPort0']), _dhcpPortNames);
    _reserve = _copyMaps(state.staticLease);
    _bindings = _copyMaps(state.ipMacBinding);
    _multiEntries = _parseMultiEntries(state.multiDhcp);
    _vlanEntries = _parseVlanEntries(state.vlan);
    _routes = _copyMaps(state.routeTable);
    final networkSet = state.networkSet;
    _autoDial = _isOn(networkSet['dialMode']);
    _flightMode = _isOn(networkSet['flightMode']);
    _lteCA = _isOn(networkSet['lteCA']);
    _nrCA = _isOn(networkSet['nrCA']);
    final traffic = state.trafficLimit;
    _limitSwitch = _isOn(traffic['limitSwitch']);
    _flowSmsSwitch = _isOn(traffic['flow_sms_notice_sw']);
    _natFlowSmsSwitch = _isOn(traffic['national_flow_sms_notice_sw']);
    _intlFlowSmsSwitch = _isOn(traffic['international_flow_sms_notice_sw']);
    final unit = _rawStr(traffic['flow_limit_unit']);
    _flowUnit = (unit == '1' || unit == '2') ? unit : '0';
    _limitSizeController.text = _rawStr(traffic['limitSize']);
    _startDateController.text = _rawStr(traffic['startDate']);
    _warnPercentageController.text = _rawStr(traffic['warn_percentage']);
    _nationLimitController.text = _rawStr(traffic['nation_limit_size']);
    _nationWarnController.text = _rawStr(traffic['nation_warn_percentage']);
    _intlLimitController.text = _rawStr(traffic['internation_limit_size']);
    _intlWarnController.text = _rawStr(traffic['internation_warn_percentage']);
    _flowNoticeNumberController.text = _rawStr(traffic['flow_notice_number']);
    _flowNoticeTextController.text = _rawStr(traffic['flow_notice_text']);
    _nationNoticeNumberController.text = _rawStr(
      traffic['nation_flow_notice_number'],
    );
    _nationNoticeTextController.text = _rawStr(
      traffic['nation_flow_notice_text'],
    );
    _intlNoticeNumberController.text = _rawStr(
      traffic['internation_flow_notice_number'],
    );
    _intlNoticeTextController.text = _rawStr(
      traffic['internation_flow_notice_text'],
    );
    _bbNatEnable = _isOn(state.broadband['NatEnable']);
    _bbDhcpSw = _isOn(state.broadband['dhcpSw']);
    _seedGenControllers(_bbControllers, state.broadband, _broadbandFields);
    _seedMultiWan(state.multiWan);
    _seedGenControllers(_wlControllers, state.wanLinkDetect, _wanLinkFields);
    _wlSwitch = _isOn(state.wanLinkDetect['wanLinkDetectSwitch']);
    _wlDns4Sw = _isOn(state.wanLinkDetect['dnsv4_server_sw']);
    _wlDns6Sw = _isOn(state.wanLinkDetect['dnsv6_server_sw']);
    final mode277 = _rawStr(state.netModeSwitch['networkMode']);
    _netMode277 = <String>['1', '2', '3', '4', '5', '7'].contains(mode277)
        ? mode277
        : '1';
    _ipPassSwitch = _isOn(state.netModeSwitch['ipPassSwitch']);
    _wanLinkDetectSwitch277 = _isOn(state.netModeSwitch['wanLinkDetectSwitch']);
    _seedGenControllers(_nmControllers, state.netModeSwitch, _netModeFields);
    _seeded = true;
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _ipv6ModeDropdown(String value, ValueChanged<String> onChanged) {
    final t = AppLocalizations.of(context)!;
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: t.ipv6Mode,
        border: const OutlineInputBorder(),
      ),
      items: <DropdownMenuItem<String>>[
        DropdownMenuItem<String>(value: '0', child: Text(t.statelessIpv6)),
        DropdownMenuItem<String>(value: '1', child: Text(t.statefulIpv6)),
        DropdownMenuItem<String>(value: '2', child: Text(t.slaacIpv6)),
      ],
      onChanged: (selected) {
        if (selected == null) {
          return;
        }
        onChanged(selected);
      },
    );
  }

  Widget _portsEditor(
    List<String> available,
    Set<String> selected,
    void Function(Set<String>) onChanged,
  ) {
    if (available.isEmpty) {
      return const SizedBox.shrink();
    }
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final port in available)
          FilterChip(
            label: Text(port),
            selected: selected.contains(port),
            onSelected: (value) {
              final next = Set<String>.from(selected);
              if (value) {
                next.add(port);
              } else {
                next.remove(port);
              }
              onChanged(next);
            },
          ),
      ],
    );
  }

  Future<_DialogResult?> _showFormDialog(
    BuildContext context, {
    required String title,
    required List<_DialogField> fields,
    Map<String, String> initial = const <String, String>{},
    List<_DialogSwitch> switches = const <_DialogSwitch>[],
    List<String> availablePorts = const <String>[],
    Set<String> initialPorts = const <String>{},
  }) async {
    final t = AppLocalizations.of(context)!;
    final controllers = <String, TextEditingController>{};
    for (final field in fields) {
      controllers[field.key] = TextEditingController(
        text: initial[field.key] ?? '',
      );
    }
    final switchValues = <String, bool>{};
    for (final item in switches) {
      switchValues[item.key] = item.initial;
    }
    var selectedPorts = Set<String>.from(initialPorts);
    var ipv6ModeValue = initial['ipv6_mode'] ?? '0';
    if (ipv6ModeValue != '1' && ipv6ModeValue != '2') {
      ipv6ModeValue = '0';
    }

    final result = await showDialog<_DialogResult>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(title),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final field in fields) ...[
                      if (field.key == 'ipv6_mode')
                        _ipv6ModeDropdown(ipv6ModeValue, (value) {
                          setDialogState(() {
                            ipv6ModeValue = value;
                          });
                        })
                      else
                        _textField(controllers[field.key]!, field.label),
                      const SizedBox(height: 12),
                    ],
                    for (final item in switches)
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(item.label),
                        value: switchValues[item.key] ?? false,
                        onChanged: (value) {
                          setDialogState(() {
                            switchValues[item.key] = value;
                          });
                        },
                      ),
                    if (availablePorts.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        t.boundPorts,
                        style: Theme.of(dialogContext).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      _portsEditor(availablePorts, selectedPorts, (next) {
                        setDialogState(() {
                          selectedPorts = next;
                        });
                      }),
                    ],
                  ],
                ),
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
                    final values = <String, String>{};
                    for (final entry in controllers.entries) {
                      values[entry.key] = entry.value.text.trim();
                    }
                    values['ipv6_mode'] = ipv6ModeValue;
                    dialogContext.navigatorPop(
                      _DialogResult(
                        values: values,
                        switches: switchValues,
                        ports: selectedPorts,
                      ),
                    );
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );

    for (final controller in controllers.values) {
      controller.dispose();
    }
    return result;
  }

  void _applyDhcp(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.dhcp);
    data['dhcpServer'] = _dhcpEnabled ? '1' : '0';
    data['lanIp'] = _lanIpController.text.trim();
    data['netMask'] = _netMaskController.text.trim();
    data['ipBegin'] = _ipBeginController.text.trim();
    data['ipEnd'] = _ipEndController.text.trim();
    data['expireTime'] = _expireWithH(_expireTimeController.text);
    data['main_dns'] = _mainDnsController.text.trim();
    data['vice_dns'] = _viceDnsController.text.trim();
    data['mtu'] = _mtuController.text.trim();
    data['relay_sw'] = _relayEnabled ? '1' : '0';
    data['relay_server_ip1'] = _relayIp1Controller.text.trim();
    data['relay_server_ip2'] = _relayIp2Controller.text.trim();
    data['dns_domain_suffix'] = _domainSuffixController.text.trim();
    data['ipv6_mode'] = _ipv6Mode;
    data['ipv6_startIp'] = _ipv6StartController.text.trim();
    data['ipv6_endIp'] = _ipv6EndController.text.trim();
    data['ipv6_main_dns'] = _ipv6MainDnsController.text.trim();
    data['ipv6_vice_dns'] = _ipv6ViceDnsController.text.trim();
    data['bindPort0'] = _encodePorts(_dhcpPorts, _dhcpPortNames);
    context.read<NetworkBloc>().add(DhcpApplied(data));
  }

  void _applyMulti(BuildContext context, NetworkState state) {
    final t = AppLocalizations.of(context)!;
    final data = <String, dynamic>{};
    final lanMark = _rawStr(state.multiDhcp['lanMark']);
    data['lanMark'] = lanMark.isEmpty ? '1' : lanMark;
    final support = state.multiDhcp['supprtList'];
    if (support != null) {
      data['supprtList'] = support;
    }
    var index = 1;
    for (final entry in _multiEntries) {
      data['lanIp$index'] = _rawStr(entry['lanIp']);
      data['netMask$index'] = _rawStr(entry['netMask']);
      data['dhcpServer$index'] = entry['dhcpServer'] == true ? 1 : 0;
      data['mainDns$index'] = _rawStr(entry['mainDns']);
      data['viceDns$index'] = _rawStr(entry['viceDns']);
      data['ipBegin$index'] = _rawStr(entry['ipBegin']);
      data['ipEnd$index'] = _rawStr(entry['ipEnd']);
      data['expireTime$index'] = _expireWithH(entry['expireTime']);
      data['ipv6_mode$index'] = _rawStr(entry['ipv6_mode']).isEmpty
          ? '0'
          : _rawStr(entry['ipv6_mode']);
      data['ipv6_startIp$index'] = _rawStr(entry['ipv6_startIp']);
      data['ipv6_endIp$index'] = _rawStr(entry['ipv6_endIp']);
      data['ipv6_main_dns$index'] = _rawStr(entry['ipv6_main_dns']);
      data['ipv6_vice_dns$index'] = _rawStr(entry['ipv6_vice_dns']);
      data['bindPort$index'] = _encodePorts(
        (entry['bindPort'] as Set<String>?) ?? <String>{},
        _dhcpPortNames,
      );
      index++;
    }
    if (_multiEntries.isEmpty) {
      context.showError(message: t.noData);
      return;
    }
    context.read<NetworkBloc>().add(MultiDhcpApplied(data));
  }

  void _applyVlan(BuildContext context, NetworkState state) {
    final t = AppLocalizations.of(context)!;
    final data = <String, dynamic>{};
    final lanMark = _rawStr(state.vlan['lanMark']);
    data['lanMark'] = lanMark.isEmpty ? '1' : lanMark;
    final support = state.vlan['supprtList'];
    if (support != null) {
      data['supprtList'] = support;
    }
    var index = 0;
    for (final entry in _vlanEntries) {
      data['vlanId$index'] = _rawStr(entry['vlanId']);
      data['vlanIp$index'] = _rawStr(entry['vlanIp']);
      data['vlanNetMask$index'] = _rawStr(entry['vlanNetMask']);
      data['vlanDhcpServer$index'] = entry['vlanDhcpServer'] == true ? 1 : 0;
      data['vlanMainDns$index'] = _rawStr(entry['vlanMainDns']);
      data['vlanViceDns$index'] = _rawStr(entry['vlanViceDns']);
      data['vlanIpBegin$index'] = _rawStr(entry['vlanIpBegin']);
      data['vlanIpEnd$index'] = _rawStr(entry['vlanIpEnd']);
      data['vlanExpireTime$index'] = _expireWithH(entry['vlanExpireTime']);
      data['ipv6_mode$index'] = _rawStr(entry['ipv6_mode']).isEmpty
          ? '0'
          : _rawStr(entry['ipv6_mode']);
      data['ipv6_startIp$index'] = _rawStr(entry['ipv6_startIp']);
      data['ipv6_endIp$index'] = _rawStr(entry['ipv6_endIp']);
      data['ipv6_main_dns$index'] = _rawStr(entry['ipv6_main_dns']);
      data['ipv6_vice_dns$index'] = _rawStr(entry['ipv6_vice_dns']);
      data['vlanbindPort$index'] = _encodePorts(
        (entry['vlanbindPort'] as Set<String>?) ?? <String>{},
        _vlanPortNames,
      );
      index++;
    }
    if (_vlanEntries.isEmpty) {
      context.showError(message: t.noData);
      return;
    }
    context.read<NetworkBloc>().add(VlanApplied(data));
  }

  Future<void> _editLease(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    Map<String, dynamic>? current;
    if (index != null) {
      current = _reserve[index];
    }
    final result = await _showFormDialog(
      context,
      title: index == null ? t.addLease : t.edit,
      fields: <_DialogField>[
        _DialogField('ip', t.ipAddress),
        _DialogField('mac', t.macAddress),
      ],
      initial: <String, String>{
        'ip': _rawStr(current?['ip']),
        'mac': _rawStr(current?['mac']),
      },
    );
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final ip = result.values['ip'] ?? '';
    final mac = _normalizeMac(result.values['mac'] ?? '');
    if (ip.isEmpty) {
      context.showError(message: t.requiredField);
      return;
    }
    if (mac.isEmpty) {
      context.showError(message: t.invalidMac);
      return;
    }
    setState(() {
      if (index == null) {
        _reserve.add(<String, dynamic>{'ip': ip, 'mac': mac});
        _bindings.add(<String, dynamic>{
          'remark': 'IP Reservation',
          'ip': ip,
          'enableRule': true,
          'ippro': 'IPV4',
          'mac': mac,
          'flag': '1',
        });
      } else {
        final oldIp = _rawStr(current?['ip']);
        final oldMac = _rawStr(current?['mac']);
        _reserve[index] = <String, dynamic>{'ip': ip, 'mac': mac};
        var replaced = false;
        for (var i = 0; i < _bindings.length; i++) {
          if (_rawStr(_bindings[i]['ip']) == oldIp &&
              _rawStr(_bindings[i]['mac']).toLowerCase() ==
                  oldMac.toLowerCase()) {
            _bindings[i]['ip'] = ip;
            _bindings[i]['mac'] = mac;
            replaced = true;
            break;
          }
        }
        if (!replaced) {
          _bindings.add(<String, dynamic>{
            'remark': 'IP Reservation',
            'ip': ip,
            'enableRule': true,
            'ippro': 'IPV4',
            'mac': mac,
            'flag': '1',
          });
        }
      }
    });
  }

  Future<void> _editRoute(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    Map<String, dynamic>? current;
    if (index != null) {
      current = _routes[index];
    }
    final result = await _showFormDialog(
      context,
      title: index == null ? t.addRoute : t.edit,
      fields: <_DialogField>[
        _DialogField('ip', t.destination),
        _DialogField('netmask', t.subnetMask),
        _DialogField('gateway', t.gateway),
        _DialogField('ifName', 'Interface'),
      ],
      initial: <String, String>{
        'ip': _rawStr(current?['ip']),
        'netmask': _rawStr(current?['netmask']),
        'gateway': _rawStr(current?['gateway']),
        'ifName': _rawStr(current?['ifName']).isEmpty
            ? 'WAN'
            : _rawStr(current?['ifName']),
      },
      switches: <_DialogSwitch>[
        _DialogSwitch('valid', t.enabled, _isOn(current?['valid'])),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = <String, dynamic>{
      'ip': result.values['ip'] ?? '',
      'netmask': result.values['netmask'] ?? '',
      'gateway': result.values['gateway'] ?? '',
      'ifName': (result.values['ifName'] ?? '').isEmpty
          ? 'WAN'
          : result.values['ifName'],
      'valid': result.switches['valid'] == true ? '1' : '0',
    };
    setState(() {
      if (index == null) {
        _routes.add(entry);
      } else {
        _routes[index] = entry;
      }
    });
  }

  Future<void> _editMulti(
    BuildContext context,
    int? index,
    NetworkState state,
  ) async {
    final t = AppLocalizations.of(context)!;
    Map<String, dynamic>? current;
    if (index != null) {
      current = _multiEntries[index];
    }
    final result = await _showFormDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_DialogField>[
        _DialogField('lanIp', t.lanIp),
        _DialogField('netMask', t.subnetMask),
        _DialogField('ipBegin', t.ipBegin),
        _DialogField('ipEnd', t.ipEnd),
        _DialogField('expireTime', t.leaseTime),
        _DialogField('mainDns', t.primaryDns),
        _DialogField('viceDns', t.secondaryDns),
        _DialogField('ipv6_mode', t.ipv6Mode),
        _DialogField('ipv6_startIp', 'IPv6 Start'),
        _DialogField('ipv6_endIp', 'IPv6 End'),
        _DialogField('ipv6_main_dns', 'IPv6 DNS 1'),
        _DialogField('ipv6_vice_dns', 'IPv6 DNS 2'),
      ],
      initial: <String, String>{
        'lanIp': _rawStr(current?['lanIp']),
        'netMask': _rawStr(current?['netMask']),
        'ipBegin': _rawStr(current?['ipBegin']),
        'ipEnd': _rawStr(current?['ipEnd']),
        'expireTime': _rawStr(current?['expireTime']).isEmpty
            ? '24h'
            : _rawStr(current?['expireTime']),
        'mainDns': _rawStr(current?['mainDns']),
        'viceDns': _rawStr(current?['viceDns']),
        'ipv6_mode': _rawStr(current?['ipv6_mode']),
        'ipv6_startIp': _rawStr(current?['ipv6_startIp']),
        'ipv6_endIp': _rawStr(current?['ipv6_endIp']),
        'ipv6_main_dns': _rawStr(current?['ipv6_main_dns']),
        'ipv6_vice_dns': _rawStr(current?['ipv6_vice_dns']),
      },
      switches: <_DialogSwitch>[
        _DialogSwitch(
          'dhcpServer',
          t.dhcpServer,
          current?['dhcpServer'] == true,
        ),
      ],
      availablePorts: _decodePorts(
        _rawStr(state.multiDhcp['supprtList']),
        _dhcpPortNames,
      ).toList(),
      initialPorts: (current?['bindPort'] as Set<String>?) ?? <String>{},
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = <String, dynamic>{
      'lanIp': result.values['lanIp'] ?? '',
      'netMask': result.values['netMask'] ?? '',
      'dhcpServer': result.switches['dhcpServer'] ?? false,
      'mainDns': result.values['mainDns'] ?? '',
      'viceDns': result.values['viceDns'] ?? '',
      'ipBegin': result.values['ipBegin'] ?? '',
      'ipEnd': result.values['ipEnd'] ?? '',
      'expireTime': result.values['expireTime'] ?? '',
      'ipv6_mode': result.values['ipv6_mode'] ?? '0',
      'ipv6_startIp': result.values['ipv6_startIp'] ?? '',
      'ipv6_endIp': result.values['ipv6_endIp'] ?? '',
      'ipv6_main_dns': result.values['ipv6_main_dns'] ?? '',
      'ipv6_vice_dns': result.values['ipv6_vice_dns'] ?? '',
      'bindPort': result.ports,
    };
    setState(() {
      if (index == null) {
        _multiEntries.add(entry);
      } else {
        _multiEntries[index] = entry;
      }
    });
  }

  Future<void> _editVlan(
    BuildContext context,
    int? index,
    NetworkState state,
  ) async {
    final t = AppLocalizations.of(context)!;
    Map<String, dynamic>? current;
    if (index != null) {
      current = _vlanEntries[index];
    }
    final result = await _showFormDialog(
      context,
      title: index == null ? t.add : t.edit,
      fields: <_DialogField>[
        _DialogField('vlanId', t.vlanId),
        _DialogField('vlanIp', t.lanIp),
        _DialogField('vlanNetMask', t.subnetMask),
        _DialogField('vlanIpBegin', t.ipBegin),
        _DialogField('vlanIpEnd', t.ipEnd),
        _DialogField('vlanExpireTime', t.leaseTime),
        _DialogField('vlanMainDns', t.primaryDns),
        _DialogField('vlanViceDns', t.secondaryDns),
        _DialogField('ipv6_mode', t.ipv6Mode),
        _DialogField('ipv6_startIp', 'IPv6 Start'),
        _DialogField('ipv6_endIp', 'IPv6 End'),
        _DialogField('ipv6_main_dns', 'IPv6 DNS 1'),
        _DialogField('ipv6_vice_dns', 'IPv6 DNS 2'),
      ],
      initial: <String, String>{
        'vlanId': _rawStr(current?['vlanId']),
        'vlanIp': _rawStr(current?['vlanIp']),
        'vlanNetMask': _rawStr(current?['vlanNetMask']),
        'vlanIpBegin': _rawStr(current?['vlanIpBegin']),
        'vlanIpEnd': _rawStr(current?['vlanIpEnd']),
        'vlanExpireTime': _rawStr(current?['vlanExpireTime']).isEmpty
            ? '24h'
            : _rawStr(current?['vlanExpireTime']),
        'vlanMainDns': _rawStr(current?['vlanMainDns']),
        'vlanViceDns': _rawStr(current?['vlanViceDns']),
        'ipv6_mode': _rawStr(current?['ipv6_mode']),
        'ipv6_startIp': _rawStr(current?['ipv6_startIp']),
        'ipv6_endIp': _rawStr(current?['ipv6_endIp']),
        'ipv6_main_dns': _rawStr(current?['ipv6_main_dns']),
        'ipv6_vice_dns': _rawStr(current?['ipv6_vice_dns']),
      },
      switches: <_DialogSwitch>[
        _DialogSwitch(
          'vlanDhcpServer',
          t.dhcpServer,
          current?['vlanDhcpServer'] == true,
        ),
      ],
      availablePorts: _decodePorts(
        _rawStr(state.vlan['supprtList']),
        _vlanPortNames,
      ).toList(),
      initialPorts: (current?['vlanbindPort'] as Set<String>?) ?? <String>{},
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = <String, dynamic>{
      'vlanId': result.values['vlanId'] ?? '',
      'vlanIp': result.values['vlanIp'] ?? '',
      'vlanNetMask': result.values['vlanNetMask'] ?? '',
      'vlanDhcpServer': result.switches['vlanDhcpServer'] ?? false,
      'vlanMainDns': result.values['vlanMainDns'] ?? '',
      'vlanViceDns': result.values['vlanViceDns'] ?? '',
      'vlanIpBegin': result.values['vlanIpBegin'] ?? '',
      'vlanIpEnd': result.values['vlanIpEnd'] ?? '',
      'vlanExpireTime': result.values['vlanExpireTime'] ?? '',
      'ipv6_mode': result.values['ipv6_mode'] ?? '0',
      'ipv6_startIp': result.values['ipv6_startIp'] ?? '',
      'ipv6_endIp': result.values['ipv6_endIp'] ?? '',
      'ipv6_main_dns': result.values['ipv6_main_dns'] ?? '',
      'ipv6_vice_dns': result.values['ipv6_vice_dns'] ?? '',
      'vlanbindPort': result.ports,
    };
    setState(() {
      if (index == null) {
        _vlanEntries.add(entry);
      } else {
        _vlanEntries[index] = entry;
      }
    });
  }

  void _seedGenControllers(
    Map<String, TextEditingController> target,
    Map<String, dynamic> raw,
    List<String> fields,
  ) {
    for (final controller in target.values) {
      controller.dispose();
    }
    target.clear();
    for (final field in fields) {
      target[field] = TextEditingController(text: _rawStr(raw[field]));
    }
  }

  void _seedMultiWan(Map<String, dynamic> raw) {
    for (final controller in _mwControllers.values) {
      controller.dispose();
    }
    _mwControllers.clear();
    _mwSwitches.clear();
    _mwFields = <String>[];
    final keys = raw.keys.toList()..sort();
    for (final key in keys) {
      if (key == 'success' || key == 'cmd' || key == 'message') {
        continue;
      }
      _mwFields.add(key);
      if (key.contains('_sw_')) {
        _mwSwitches[key] = _isOn(raw[key]);
      } else {
        _mwControllers[key] = TextEditingController(text: _rawStr(raw[key]));
      }
    }
  }

  Widget _genericConfigSection(
    BuildContext context, {
    required String title,
    required Map<String, TextEditingController> controllers,
    required List<String> fields,
    required Map<String, bool> switches,
    required void Function(String, bool) onSwitch,
    required VoidCallback onApply,
    required bool busy,
    Widget? header,
  }) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      subtitle: t.currentSettings,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) ...[header, const SizedBox(height: 12)],
          for (final field in fields) ...[
            if (switches.containsKey(field))
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(field),
                value: switches[field] ?? false,
                onChanged: busy
                    ? null
                    : (value) {
                        onSwitch(field, value);
                      },
              )
            else
              TextField(
                controller: controllers[field],
                enabled: !busy,
                obscureText: field.toLowerCase().contains('passwd'),
                decoration: InputDecoration(
                  labelText: field,
                  border: const OutlineInputBorder(),
                ),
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

  void _applyMobileNetwork(BuildContext context) {
    context.read<NetworkBloc>().add(
      MobileNetworkApplied(
        dialMode: _autoDial ? '1' : '0',
        flightMode: _flightMode ? '1' : '0',
        lteCA: _lteCA ? '1' : '0',
        nrCA: _nrCA ? '1' : '0',
      ),
    );
  }

  void _applyTraffic(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.trafficLimit);
    data['limitSwitch'] = _limitSwitch ? '1' : '0';
    data['limitSize'] = _limitSizeController.text.trim();
    data['flow_limit_unit'] = _flowUnit;
    data['startDate'] = _startDateController.text.trim();
    data['warn_percentage'] = _warnPercentageController.text.trim();
    data['nation_limit_size'] = _nationLimitController.text.trim();
    data['nation_warn_percentage'] = _nationWarnController.text.trim();
    data['internation_limit_size'] = _intlLimitController.text.trim();
    data['internation_warn_percentage'] = _intlWarnController.text.trim();
    data['flow_notice_number'] = _flowNoticeNumberController.text.trim();
    data['flow_notice_text'] = _flowNoticeTextController.text.trim();
    data['nation_flow_notice_number'] = _nationNoticeNumberController.text
        .trim();
    data['nation_flow_notice_text'] = _nationNoticeTextController.text.trim();
    data['internation_flow_notice_number'] = _intlNoticeNumberController.text
        .trim();
    data['internation_flow_notice_text'] = _intlNoticeTextController.text
        .trim();
    data['flow_sms_notice_sw'] = _flowSmsSwitch ? '1' : '0';
    data['national_flow_sms_notice_sw'] = _natFlowSmsSwitch ? '1' : '0';
    data['international_flow_sms_notice_sw'] = _intlFlowSmsSwitch ? '1' : '0';
    context.read<NetworkBloc>().add(TrafficLimitApplied(data));
  }

  Future<void> _showTrafficReset(
    BuildContext context,
    NetworkState state,
  ) async {
    final t = AppLocalizations.of(context)!;
    final controller = TextEditingController();
    var unit = '1';
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(t.resetFlow),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _textField(controller, t.usedFlow),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: unit,
                    decoration: InputDecoration(
                      labelText: t.limitSize,
                      border: const OutlineInputBorder(),
                    ),
                    items: const <DropdownMenuItem<String>>[
                      DropdownMenuItem<String>(value: '1', child: Text('MB')),
                      DropdownMenuItem<String>(value: '2', child: Text('GB')),
                    ],
                    onChanged: (value) {
                      if (value == null) {
                        return;
                      }
                      setDialogState(() {
                        unit = value;
                      });
                    },
                  ),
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
                    dialogContext.navigatorPop(
                      '${controller.text.trim()}|$unit',
                    );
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
    if (result == null || !mounted || !context.mounted) {
      return;
    }
    final parts = result.split('|');
    final value = double.tryParse(parts.isEmpty ? '' : parts[0].trim());
    if (value == null) {
      context.showError(message: t.requiredField);
      return;
    }
    final isGb = parts.length > 1 && parts[1] == '2';
    final used = (value * (isGb ? 1048576 : 1024)).toString();
    final data = _withoutMeta(state.trafficLimit);
    data['usedFlow'] = used;
    context.read<NetworkBloc>().add(TrafficResetApplied(data));
  }

  void _applyBroadband(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.broadband);
    for (final entry in _bbControllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    data['NatEnable'] = _bbNatEnable ? '1' : '0';
    data['dhcpSw'] = _bbDhcpSw ? '1' : '0';
    context.read<NetworkBloc>().add(BroadbandApplied(data));
  }

  void _applyMultiWan(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.multiWan);
    for (final entry in _mwControllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    for (final entry in _mwSwitches.entries) {
      data[entry.key] = entry.value ? '1' : '0';
    }
    context.read<NetworkBloc>().add(MultiWanApplied(data));
  }

  void _applyWanLink(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.wanLinkDetect);
    for (final entry in _wlControllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    data['wanLinkDetectSwitch'] = _wlSwitch ? '1' : '0';
    data['dnsv4_server_sw'] = _wlDns4Sw ? '1' : '0';
    data['dnsv6_server_sw'] = _wlDns6Sw ? '1' : '0';
    context.read<NetworkBloc>().add(WanLinkDetectApplied(data));
  }

  void _applyNetMode(BuildContext context, NetworkState state) {
    final data = _withoutMeta(state.netModeSwitch);
    for (final entry in _nmControllers.entries) {
      data[entry.key] = entry.value.text.trim();
    }
    data['networkMode'] = _netMode277;
    data['ipPassSwitch'] = _ipPassSwitch ? '1' : '0';
    data['wanLinkDetectSwitch'] = _wanLinkDetectSwitch277 ? '1' : '0';
    context.read<NetworkBloc>().add(NetModeSwitchApplied(data));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<NetworkBloc, NetworkState>(
      listener: (context, state) {
        if (state.successMessage == 'connect') {
          context.showSnackBar(message: '${t.connect}: OK');
        } else if (state.successMessage == 'disconnect') {
          context.showSnackBar(message: '${t.disconnect}: OK');
        } else if (state.successMessage == 'dhcp_updated') {
          context.showSnackBar(message: t.dhcpUpdated);
          _seeded = false;
        } else if (state.successMessage == 'multi_dhcp_updated') {
          context.showSnackBar(message: t.multiDhcpUpdated);
          _seeded = false;
        } else if (state.successMessage == 'vlan_updated') {
          context.showSnackBar(message: t.vlanUpdated);
          _seeded = false;
        } else if (state.successMessage == 'routes_updated') {
          context.showSnackBar(message: t.routesUpdated);
          _seeded = false;
        } else if (state.successMessage == 'lease_updated') {
          context.showSnackBar(message: t.leaseUpdated);
          _seeded = false;
        } else if (state.successMessage == 'mobile_network_updated') {
          context.showSnackBar(message: t.mobileNetworkUpdated);
          _seeded = false;
        } else if (state.successMessage == 'traffic_updated') {
          context.showSnackBar(message: t.trafficUpdated);
          _seeded = false;
        } else if (state.successMessage == 'traffic_reset') {
          context.showSnackBar(message: t.trafficResetDone);
          _seeded = false;
        } else if (state.successMessage == 'broadband_updated') {
          context.showSnackBar(message: t.broadbandUpdated);
          _seeded = false;
        } else if (state.successMessage == 'multiwan_updated') {
          context.showSnackBar(message: t.multiWanUpdated);
          _seeded = false;
        } else if (state.successMessage == 'netmode_updated') {
          context.showSnackBar(message: t.netModeUpdated);
          _seeded = false;
        } else if (state.successMessage == 'wanlink_updated') {
          context.showSnackBar(message: t.wanLinkUpdated);
          _seeded = false;
        }
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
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
        final availableDhcpPorts = _decodePorts(
          _rawStr(state.dhcp['supportList']),
          _dhcpPortNames,
        ).toList();

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<NetworkBloc>().add(const NetworkRefreshed());
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.networkControl,
                subtitle: t.actions,
                child: Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<NetworkBloc>().add(
                                const NetworkConnectRequested(),
                              );
                            },
                      icon: const Icon(Icons.link),
                      label: Text(t.connect),
                    ),
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<NetworkBloc>().add(
                                const NetworkDisconnectRequested(),
                              );
                            },
                      icon: const Icon(Icons.link_off),
                      label: Text(t.disconnect),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.wanInfo,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.wanInfo,
                      data: state.wan,
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: t.ipAddress,
                      value: _txt(state.wan['wan_ip']),
                    ),
                    InfoRow(
                      label: t.gateway,
                      value: _txt(state.wan['wan_gateway']),
                    ),
                    InfoRow(label: t.dns, value: _txt(state.wan['wan_dns1'])),
                    InfoRow(
                      label: t.subnetMask,
                      value: _txt(state.wan['wan_netmask']),
                    ),
                    InfoRow(
                      label: t.status,
                      value: _txt(state.wan['wan_status']),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.lanInfo,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.lanInfo,
                      data: state.lan,
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: t.ipAddress,
                      value: _txt(state.lan['lan_ip']),
                    ),
                    InfoRow(
                      label: t.subnetMask,
                      value: _txt(state.lan['lan_netmask']),
                    ),
                    InfoRow(
                      label: t.macAddress,
                      value: _txt(state.lan['lan_mac']),
                    ),
                    InfoRow(
                      label: 'DHCP',
                      value: _txt(state.lan['lan_dhcp_enable']),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.lteStatus,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.lteStatus,
                      data: state.lte,
                    );
                  },
                ),
                child: state.lte.isEmpty
                    ? Text(t.noData)
                    : Column(
                        children: state.lte.entries.take(12).map((e) {
                          return InfoRow(label: e.key, value: _txt(e.value));
                        }).toList(),
                      ),
              ),
              SectionCard(
                title: t.dhcpServer,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.dhcpServer,
                      data: state.dhcp,
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.dhcpServer),
                      value: _dhcpEnabled,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _dhcpEnabled = value;
                              });
                            },
                    ),
                    _textField(_lanIpController, t.lanIp, enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(
                      _netMaskController,
                      t.subnetMask,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(_ipBeginController, t.ipBegin, enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(_ipEndController, t.ipEnd, enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(
                      _expireTimeController,
                      t.leaseTime,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _mainDnsController,
                      t.primaryDns,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _viceDnsController,
                      t.secondaryDns,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(_mtuController, t.mtu, enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(
                      _domainSuffixController,
                      t.domainSuffix,
                      enabled: !busy,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.relayServer),
                      value: _relayEnabled,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _relayEnabled = value;
                              });
                            },
                    ),
                    _textField(_relayIp1Controller, t.relayIp1, enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(_relayIp2Controller, t.relayIp2, enabled: !busy),
                    const SizedBox(height: 12),
                    _ipv6ModeDropdown(_ipv6Mode, (value) {
                      setState(() {
                        _ipv6Mode = value;
                      });
                    }),
                    const SizedBox(height: 12),
                    _textField(
                      _ipv6StartController,
                      'IPv6 Start',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(_ipv6EndController, 'IPv6 End', enabled: !busy),
                    const SizedBox(height: 12),
                    _textField(
                      _ipv6MainDnsController,
                      'IPv6 DNS 1',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _ipv6ViceDnsController,
                      'IPv6 DNS 2',
                      enabled: !busy,
                    ),
                    if (availableDhcpPorts.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        t.boundPorts,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      _portsEditor(availableDhcpPorts, _dhcpPorts, (next) {
                        setState(() {
                          _dhcpPorts = next;
                        });
                      }),
                    ],
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _applyDhcp(context, state);
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.staticLease,
                trailing: TextButton.icon(
                  onPressed: busy
                      ? null
                      : () {
                          _editLease(context, null);
                        },
                  icon: const Icon(Icons.add),
                  label: Text(t.addLease),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_reserve.isEmpty)
                      Text(t.noData)
                    else
                      for (var i = 0; i < _reserve.length; i++)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.push_pin_outlined),
                          title: Text(_txt(_reserve[i]['ip'])),
                          subtitle: Text(_txt(_reserve[i]['mac'])),
                          trailing: Wrap(
                            spacing: 4,
                            children: [
                              IconButton(
                                tooltip: t.edit,
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: busy
                                    ? null
                                    : () {
                                        _editLease(context, i);
                                      },
                              ),
                              IconButton(
                                tooltip: t.delete,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: busy
                                    ? null
                                    : () {
                                        setState(() {
                                          _reserve.removeAt(i);
                                        });
                                      },
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<NetworkBloc>().add(
                                LeaseApplied(
                                  reserveDatas: List<dynamic>.from(_reserve),
                                  bindingDatas: List<dynamic>.from(_bindings),
                                ),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.multiDhcp,
                trailing: TextButton.icon(
                  onPressed: busy
                      ? null
                      : () {
                          _editMulti(context, null, state);
                        },
                  icon: const Icon(Icons.add),
                  label: Text(t.add),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_multiEntries.isEmpty)
                      Text(t.noData)
                    else
                      for (var i = 0; i < _multiEntries.length; i++)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.lan_outlined),
                          title: Text(_txt(_multiEntries[i]['lanIp'])),
                          subtitle: Text(
                            '${_txt(_multiEntries[i]['ipBegin'])} - ${_txt(_multiEntries[i]['ipEnd'])}',
                          ),
                          trailing: Wrap(
                            spacing: 4,
                            children: [
                              IconButton(
                                tooltip: t.edit,
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: busy
                                    ? null
                                    : () {
                                        _editMulti(context, i, state);
                                      },
                              ),
                              IconButton(
                                tooltip: t.delete,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: busy
                                    ? null
                                    : () {
                                        setState(() {
                                          _multiEntries.removeAt(i);
                                        });
                                      },
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _applyMulti(context, state);
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.vlanSettings,
                trailing: TextButton.icon(
                  onPressed: busy
                      ? null
                      : () {
                          _editVlan(context, null, state);
                        },
                  icon: const Icon(Icons.add),
                  label: Text(t.add),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_vlanEntries.isEmpty)
                      Text(t.noData)
                    else
                      for (var i = 0; i < _vlanEntries.length; i++)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.hub_outlined),
                          title: Text(
                            'VLAN ${_txt(_vlanEntries[i]['vlanId'])}',
                          ),
                          subtitle: Text(
                            '${_txt(_vlanEntries[i]['vlanIp'])} - ${_txt(_vlanEntries[i]['vlanIpBegin'])} - ${_txt(_vlanEntries[i]['vlanIpEnd'])}',
                          ),
                          trailing: Wrap(
                            spacing: 4,
                            children: [
                              IconButton(
                                tooltip: t.edit,
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: busy
                                    ? null
                                    : () {
                                        _editVlan(context, i, state);
                                      },
                              ),
                              IconButton(
                                tooltip: t.delete,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: busy
                                    ? null
                                    : () {
                                        setState(() {
                                          _vlanEntries.removeAt(i);
                                        });
                                      },
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _applyVlan(context, state);
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.staticRoutes,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.code),
                      onPressed: () {
                        UiHelpers.showJsonDialog(
                          context,
                          title: t.staticRoutes,
                          data: <String, dynamic>{'datas': state.routeTable},
                        );
                      },
                    ),
                    TextButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _editRoute(context, null);
                            },
                      icon: const Icon(Icons.add),
                      label: Text(t.addRoute),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_routes.isEmpty)
                      Text(t.noData)
                    else
                      for (var i = 0; i < _routes.length; i++)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(
                            _isOn(_routes[i]['valid'])
                                ? Icons.check_circle_outline
                                : Icons.cancel_outlined,
                          ),
                          title: Text(
                            '${_txt(_routes[i]['ip'])} / ${_txt(_routes[i]['netmask'])}',
                          ),
                          subtitle: Text(
                            '${t.gateway}: ${_txt(_routes[i]['gateway'])} - ${_txt(_routes[i]['ifName'])}',
                          ),
                          trailing: Wrap(
                            spacing: 4,
                            children: [
                              IconButton(
                                tooltip: t.edit,
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: busy
                                    ? null
                                    : () {
                                        _editRoute(context, i);
                                      },
                              ),
                              IconButton(
                                tooltip: t.delete,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: busy
                                    ? null
                                    : () {
                                        setState(() {
                                          _routes.removeAt(i);
                                        });
                                      },
                              ),
                            ],
                          ),
                        ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              context.read<NetworkBloc>().add(
                                RouteTableApplied(List<dynamic>.from(_routes)),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.mobileNetworkSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: 'networkMode',
                      value: _txt(state.networkSet['networkMode']),
                    ),
                    InfoRow(
                      label: 'deviceMode',
                      value: _txt(state.networkSet['deviceMode']),
                    ),
                    InfoRow(
                      label: 'mode5g',
                      value: _txt(state.networkSet['mode5g']),
                    ),
                    InfoRow(
                      label: t.roaming,
                      value: _isOn(state.networkSet['roamingEnable'])
                          ? t.on
                          : t.off,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.autoDial),
                      value: _autoDial,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _autoDial = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.flightMode),
                      value: _flightMode,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _flightMode = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.lteCarrierAggregation),
                      value: _lteCA,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _lteCA = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.nrCarrierAggregation),
                      value: _nrCA,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _nrCA = value;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _applyMobileNetwork(context);
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.trafficLimit,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.trafficLimit,
                      data: state.trafficLimit,
                    );
                  },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: t.monthDownloadFlow,
                      value: _txt(state.trafficLimit['mon_download_flow']),
                    ),
                    InfoRow(
                      label: t.monthUploadFlow,
                      value: _txt(state.trafficLimit['ul_mon_flow']),
                    ),
                    InfoRow(
                      label: t.usedFlow,
                      value: _txt(state.trafficLimit['dl_mon_flow']),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.trafficLimit),
                      value: _limitSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _limitSwitch = value;
                              });
                            },
                    ),
                    _textField(
                      _limitSizeController,
                      t.limitSize,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _flowUnit,
                      decoration: InputDecoration(
                        labelText: t.limitSize,
                        border: const OutlineInputBorder(),
                      ),
                      items: const <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(value: '0', child: Text('MB')),
                        DropdownMenuItem<String>(value: '1', child: Text('GB')),
                        DropdownMenuItem<String>(value: '2', child: Text('TB')),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _flowUnit = value;
                              });
                            },
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _startDateController,
                      'startDate',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _warnPercentageController,
                      t.warnPercentage,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _nationLimitController,
                      'nation_limit_size',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _nationWarnController,
                      'nation_warn_percentage',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _intlLimitController,
                      'internation_limit_size',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _intlWarnController,
                      'internation_warn_percentage',
                      enabled: !busy,
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('flow_sms_notice_sw'),
                      value: _flowSmsSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _flowSmsSwitch = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('national_flow_sms_notice_sw'),
                      value: _natFlowSmsSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _natFlowSmsSwitch = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('international_flow_sms_notice_sw'),
                      value: _intlFlowSmsSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _intlFlowSmsSwitch = value;
                              });
                            },
                    ),
                    _textField(
                      _flowNoticeNumberController,
                      'flow_notice_number',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _flowNoticeTextController,
                      'flow_notice_text',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _nationNoticeNumberController,
                      'nation_flow_notice_number',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _nationNoticeTextController,
                      'nation_flow_notice_text',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _intlNoticeNumberController,
                      'internation_flow_notice_number',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    _textField(
                      _intlNoticeTextController,
                      'internation_flow_notice_text',
                      enabled: !busy,
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _showTrafficReset(context, state);
                            },
                      icon: const Icon(Icons.restart_alt),
                      label: Text(t.resetFlow),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _applyTraffic(context, state);
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              _genericConfigSection(
                context,
                title: t.broadbandWan,
                controllers: _bbControllers,
                fields: _broadbandFields,
                switches: <String, bool>{
                  'NatEnable': _bbNatEnable,
                  'dhcpSw': _bbDhcpSw,
                },
                onSwitch: (key, value) {
                  setState(() {
                    if (key == 'NatEnable') {
                      _bbNatEnable = value;
                    } else {
                      _bbDhcpSw = value;
                    }
                  });
                },
                onApply: () {
                  _applyBroadband(context, state);
                },
                busy: busy,
                header: Column(
                  children: [
                    InfoRow(
                      label: 'dhcpAutoGateway',
                      value: _txt(state.broadband['dhcpAutoGateway']),
                    ),
                    InfoRow(
                      label: 'dhcpAutoNetmask',
                      value: _txt(state.broadband['dhcpAutoNetmask']),
                    ),
                    InfoRow(
                      label: 'dhcpAutoDns1',
                      value: _txt(state.broadband['dhcpAutoDns1']),
                    ),
                    InfoRow(
                      label: 'dhcpAutoDns2',
                      value: _txt(state.broadband['dhcpAutoDns2']),
                    ),
                  ],
                ),
              ),
              _genericConfigSection(
                context,
                title: t.multiWanSettings,
                controllers: _mwControllers,
                fields: _mwFields,
                switches: _mwSwitches,
                onSwitch: (key, value) {
                  setState(() {
                    _mwSwitches[key] = value;
                  });
                },
                onApply: () {
                  _applyMultiWan(context, state);
                },
                busy: busy,
              ),
              SectionCard(
                title: t.wanPriority,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _netMode277,
                      decoration: InputDecoration(
                        labelText: t.wanPriority,
                        border: const OutlineInputBorder(),
                      ),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: '1',
                          child: Text(t.mobileMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '2',
                          child: Text(t.wiredMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '3',
                          child: Text(t.wlan2gMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '4',
                          child: Text(t.wlan5gMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '5',
                          child: Text(t.multiWanMode),
                        ),
                        DropdownMenuItem<String>(
                          value: '7',
                          child: Text(t.mobileBridgeMode),
                        ),
                      ],
                      onChanged: busy
                          ? null
                          : (value) {
                              if (value == null) {
                                return;
                              }
                              setState(() {
                                _netMode277 = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('ipPassSwitch'),
                      value: _ipPassSwitch,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _ipPassSwitch = value;
                              });
                            },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('wanLinkDetectSwitch'),
                      value: _wanLinkDetectSwitch277,
                      onChanged: busy
                          ? null
                          : (value) {
                              setState(() {
                                _wanLinkDetectSwitch277 = value;
                              });
                            },
                    ),
                    for (final field in _netModeFields) ...[
                      _textField(_nmControllers[field]!, field, enabled: !busy),
                      const SizedBox(height: 12),
                    ],
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              _applyNetMode(context, state);
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              _genericConfigSection(
                context,
                title: t.wanLinkDetect,
                controllers: _wlControllers,
                fields: _wanLinkFields,
                switches: <String, bool>{
                  'wanLinkDetectSwitch': _wlSwitch,
                  'dnsv4_server_sw': _wlDns4Sw,
                  'dnsv6_server_sw': _wlDns6Sw,
                },
                onSwitch: (key, value) {
                  setState(() {
                    if (key == 'wanLinkDetectSwitch') {
                      _wlSwitch = value;
                    } else if (key == 'dnsv4_server_sw') {
                      _wlDns4Sw = value;
                    } else {
                      _wlDns6Sw = value;
                    }
                  });
                },
                onApply: () {
                  _applyWanLink(context, state);
                },
                busy: busy,
              ),
            ],
          ),
        );
      },
    );
  }
}
