import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/firewall/bloc/firewall_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/models/ddos.dart';
import 'package:zlt_x28/models/simple_access.dart';
import 'package:zlt_x28/models/parent_url_entry.dart';
import 'package:zlt_x28/models/parent_time_entry.dart';
import 'package:zlt_x28/models/parent_speed_entry.dart';

class FirewallProtectionScreen extends StatefulWidget {
  const FirewallProtectionScreen({super.key});

  @override
  State<FirewallProtectionScreen> createState() {
    return _FirewallProtectionScreenState();
  }
}

class _FirewallProtectionScreenState extends State<FirewallProtectionScreen> {
  bool _ddosOn = false;
  bool _parentOn = false;
  bool _defaultAccept = true;
  bool _urlDefaultAccept = true;
  final Map<String, bool> _saSwitches = <String, bool>{};
  final Map<String, TextEditingController> _saControllers =
      <String, TextEditingController>{};

  static const List<String> _saSwitchKeys = <String>[
    'enable_icmp_from_lan_sw',
    'enable_icmp_from_wan_sw',
    'enable_web_login_from_lan_sw',
    'enable_web_login_from_wan_sw',
  ];

  static const List<String> _saIpPrefixes = <String>[
    'lan_ip_for_icmp',
    'wan_ip_for_icmp',
    'lan_ip_for_web_login',
    'wan_ip_for_web_login',
  ];
  List<ParentUrlEntry> _parentalUrl = <ParentUrlEntry>[];
  List<ParentTimeEntry> _parentalTime = <ParentTimeEntry>[];
  List<ParentSpeedEntry> _parentalSpeed = <ParentSpeedEntry>[];
  bool _seeded = false;

  @override
  void dispose() {
    for (final controller in _saControllers.values) {
      controller.dispose();
    }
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

  Widget _textField(
    TextEditingController controller,
    String label, {
    bool enabled = true,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(labelText: label),
    );
  }

  Widget _applyButton(bool busy, VoidCallback onPressed) {
    final t = AppLocalizations.of(context)!;
    return FilledButton.icon(
      onPressed: busy ? null : onPressed,
      icon: const Icon(Icons.save_outlined),
      label: Text(busy ? t.loading : t.applySettings),
    );
  }

  void _seedSaIps(String prefix, List<String> values) {
    for (var i = 0; i < 5; i++) {
      final key = '${prefix}_$i';
      final value = i < values.length ? values[i] : '';
      _saControllers[key] = TextEditingController(text: _rawStr(value));
    }
  }

  Future<bool> _confirmDelete(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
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
    return confirm ?? false;
  }

  Future<String?> _pickDevices(
    BuildContext context, {
    required bool returnIp,
  }) async {
    final t = AppLocalizations.of(context)!;
    final state = context.read<FirewallBloc>().state;
    final selected = <String>{};
    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(t.selectDevice),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    if (state.dhcpClients.isEmpty)
                      Text(t.noData)
                    else
                      for (final device in state.dhcpClients)
                        CheckboxListTile(
                          contentPadding: EdgeInsets.zero,
                          dense: true,
                          value: selected.contains(
                            returnIp ? device.ip : device.mac,
                          ),
                          title: Text(
                            _rawStr(device.ip) == state.localIp &&
                                    state.localIp.isNotEmpty
                                ? '${_rawStr(device.hostname)} (${t.thisDevice})'
                                : _txt(device.hostname),
                          ),
                          subtitle: Text(
                            '${_rawStr(device.ip)} • ${_rawStr(device.mac)}',
                          ),
                          onChanged: (value) {
                            setDialogState(() {
                              final key = _rawStr(
                                returnIp ? device.ip : device.mac,
                              );
                              if (value ?? false) {
                                selected.add(key);
                              } else {
                                selected.remove(key);
                              }
                            });
                          },
                        ),
                  ],
                ),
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
                    dialogContext.navigatorPop(selected.join(','));
                  },
                  child: Text(t.confirm),
                ),
              ],
            );
          },
        );
      },
    );
    if (result == null || result.isEmpty) {
      return null;
    }
    return result;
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

  Future<void> _editParentUrl(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    ParentUrlEntry? current;
    if (index != null) {
      current = _parentalUrl[index];
    }
    final macController = TextEditingController(text: _rawStr(current?.mac));
    final urlController = TextEditingController(text: _rawStr(current?.url));
    var enabled = current?.enableRule ?? true;
    String? errorText;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(index == null ? t.add : t.edit),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: TextField(
                            controller: macController,
                            decoration: InputDecoration(
                              labelText: t.macAddress,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: t.selectDevice,
                          icon: const Icon(Icons.devices_outlined),
                          onPressed: () async {
                            final picked = await _pickDevices(
                              context2,
                              returnIp: false,
                            );
                            if (picked != null) {
                              setDialogState(() {
                                macController.text = picked;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: urlController,
                      decoration: InputDecoration(labelText: 'URL'),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.enabled),
                      value: enabled,
                      onChanged: (value) {
                        setDialogState(() {
                          enabled = value;
                        });
                      },
                    ),
                    if (errorText != null)
                      Text(
                        errorText!,
                        style: TextStyle(
                          color: Theme.of(context2).colorScheme.error,
                        ),
                      ),
                  ],
                ),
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
                    final macs = macController.text
                        .split(',')
                        .map((part) {
                          return part.trim();
                        })
                        .where((part) {
                          return part.isNotEmpty;
                        })
                        .toList();
                    final url = urlController.text.trim();
                    if (macs.isEmpty || url.isEmpty) {
                      setDialogState(() {
                        errorText = t.requiredField;
                      });
                      return;
                    }
                    final entries = macs.map((mac) {
                      return ParentUrlEntry(
                        mac: mac,
                        url: url,
                        enableRule: enabled,
                        enableLink: false,
                        ippro: 'IPV4V6',
                      );
                    }).toList();
                    setState(() {
                      if (index != null) {
                        _parentalUrl.removeAt(index);
                        _parentalUrl.insertAll(index, entries);
                      } else {
                        _parentalUrl.addAll(entries);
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
    macController.dispose();
    urlController.dispose();
  }

  Future<void> _editParentTime(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    ParentTimeEntry? current;
    if (index != null) {
      current = _parentalTime[index];
    }
    final macController = TextEditingController(text: _rawStr(current?.mac));
    var startTime = _rawStr(current?.startTime).isEmpty
        ? '00:00'
        : _rawStr(current?.startTime);
    var endTime = _rawStr(current?.endTime).isEmpty
        ? '23:59'
        : _rawStr(current?.endTime);
    final selectedDays = <String>{};
    for (final day in _rawStr(current?.scheduleDays).split(',')) {
      final trimmed = day.trim();
      if (trimmed.isNotEmpty) {
        selectedDays.add(trimmed);
      }
    }
    var enabled = current?.enableRule ?? true;
    String? errorText;

    TimeOfDay parseTime(String value) {
      final parts = value.split(':');
      final hour = parts.isNotEmpty ? int.tryParse(parts[0]) ?? 0 : 0;
      final minute = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
      return TimeOfDay(hour: hour, minute: minute);
    }

    String formatTime(TimeOfDay time) {
      final hour = time.hour.toString().padLeft(2, '0');
      final minute = time.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    }

    String dayLabel(String value) {
      if (value == '1') {
        return t.weekdayMon;
      }
      if (value == '2') {
        return t.weekdayTue;
      }
      if (value == '3') {
        return t.weekdayWed;
      }
      if (value == '4') {
        return t.weekdayThu;
      }
      if (value == '5') {
        return t.weekdayFri;
      }
      if (value == '6') {
        return t.weekdaySat;
      }
      return t.weekdaySun;
    }

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(index == null ? t.add : t.edit),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: TextField(
                            controller: macController,
                            decoration: InputDecoration(
                              labelText: t.macAddress,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: t.selectDevice,
                          icon: const Icon(Icons.devices_outlined),
                          onPressed: () async {
                            final picked = await _pickDevices(
                              context2,
                              returnIp: false,
                            );
                            if (picked != null) {
                              setDialogState(() {
                                macController.text = picked;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.schedule_outlined),
                      title: Text(t.startTimeLabel),
                      subtitle: Text(startTime),
                      trailing: const Icon(Icons.arrow_drop_down),
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: context2,
                          initialTime: parseTime(startTime),
                        );
                        if (picked != null) {
                          setDialogState(() {
                            startTime = formatTime(picked);
                          });
                        }
                      },
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.schedule_outlined),
                      title: Text(t.endTimeLabel),
                      subtitle: Text(endTime),
                      trailing: const Icon(Icons.arrow_drop_down),
                      onTap: () async {
                        final picked = await showTimePicker(
                          context: context2,
                          initialTime: parseTime(endTime),
                        );
                        if (picked != null) {
                          setDialogState(() {
                            endTime = formatTime(picked);
                          });
                        }
                      },
                    ),
                    Text(
                      t.scheduleDays,
                      style: Theme.of(context2).textTheme.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: <Widget>[
                        for (final day in <String>[
                          '1',
                          '2',
                          '3',
                          '4',
                          '5',
                          '6',
                          '0',
                        ])
                          FilterChip(
                            label: Text(dayLabel(day)),
                            selected: selectedDays.contains(day),
                            onSelected: (value) {
                              setDialogState(() {
                                if (value) {
                                  selectedDays.add(day);
                                } else {
                                  selectedDays.remove(day);
                                }
                              });
                            },
                          ),
                      ],
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.enabled),
                      value: enabled,
                      onChanged: (value) {
                        setDialogState(() {
                          enabled = value;
                        });
                      },
                    ),
                    if (errorText != null)
                      Text(
                        errorText!,
                        style: TextStyle(
                          color: Theme.of(context2).colorScheme.error,
                        ),
                      ),
                  ],
                ),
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
                    final macs = macController.text
                        .split(',')
                        .map((part) {
                          return part.trim();
                        })
                        .where((part) {
                          return part.isNotEmpty;
                        })
                        .toList();
                    if (macs.isEmpty || selectedDays.isEmpty) {
                      setDialogState(() {
                        errorText = t.requiredField;
                      });
                      return;
                    }
                    final orderedDays = <String>[
                      for (final day in <String>[
                        '1',
                        '2',
                        '3',
                        '4',
                        '5',
                        '6',
                        '0',
                      ])
                        if (selectedDays.contains(day)) day,
                    ];
                    final entries = macs.map((mac) {
                      return ParentTimeEntry(
                        mac: mac,
                        startTime: startTime,
                        endTime: endTime,
                        scheduleDays: orderedDays.join(','),
                        enableRule: enabled,
                      );
                    }).toList();
                    setState(() {
                      if (index != null) {
                        _parentalTime.removeAt(index);
                        _parentalTime.insertAll(index, entries);
                      } else {
                        _parentalTime.addAll(entries);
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
    macController.dispose();
  }

  Future<void> _editParentSpeed(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    ParentSpeedEntry? current;
    if (index != null) {
      current = _parentalSpeed[index];
    }
    final ipController = TextEditingController(text: _rawStr(current?.ip));
    final speedController = TextEditingController(
      text: _rawStr(current?.maxSpeed),
    );
    var ippro = _rawStr(current?.ippro).isEmpty
        ? 'IPV4'
        : _rawStr(current?.ippro);
    var enabled = current?.enableRule ?? true;
    String? errorText;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context2, setDialogState) {
            return AlertDialog(
              title: Text(index == null ? t.add : t.edit),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: TextField(
                            controller: ipController,
                            decoration: InputDecoration(labelText: t.ipAddress),
                          ),
                        ),
                        IconButton(
                          tooltip: t.selectDevice,
                          icon: const Icon(Icons.devices_outlined),
                          onPressed: () async {
                            final picked = await _pickDevices(
                              context2,
                              returnIp: true,
                            );
                            if (picked != null) {
                              setDialogState(() {
                                ipController.text = picked;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: speedController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: t.maxSpeedLabel),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: ippro,
                      decoration: InputDecoration(labelText: 'ippro'),
                      items: <DropdownMenuItem<String>>[
                        DropdownMenuItem<String>(
                          value: 'IPV4',
                          child: Text('IPV4'),
                        ),
                        DropdownMenuItem<String>(
                          value: 'IPV6',
                          child: Text('IPV6'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        setDialogState(() {
                          ippro = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(t.enabled),
                      value: enabled,
                      onChanged: (value) {
                        setDialogState(() {
                          enabled = value;
                        });
                      },
                    ),
                    if (errorText != null)
                      Text(
                        errorText!,
                        style: TextStyle(
                          color: Theme.of(context2).colorScheme.error,
                        ),
                      ),
                  ],
                ),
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
                    final ips = ipController.text
                        .split(',')
                        .map((part) {
                          return part.trim();
                        })
                        .where((part) {
                          return part.isNotEmpty;
                        })
                        .toList();
                    final speed = speedController.text.trim();
                    final speedValue = int.tryParse(speed) ?? 0;
                    if (ips.isEmpty || speedValue <= 0) {
                      setDialogState(() {
                        errorText = t.invalidNumber;
                      });
                      return;
                    }
                    final entries = ips.map((ip) {
                      return ParentSpeedEntry(
                        ip: ip,
                        maxSpeed: speed,
                        ippro: ippro,
                        enableRule: enabled,
                      );
                    }).toList();
                    setState(() {
                      if (index != null) {
                        _parentalSpeed.removeAt(index);
                        _parentalSpeed.insertAll(index, entries);
                      } else {
                        _parentalSpeed.addAll(entries);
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
    ipController.dispose();
    speedController.dispose();
  }

  void _seedFromState(FirewallState state) {
    if (_seeded || state.loading) {
      return;
    }
    _ddosOn = _isOn(state.ddos.ddosSwich);
    _parentOn = _isOn(state.parentControl.enable);
    _defaultAccept =
        state.defaultFilter.isEmpty ||
        state.defaultFilter.first.acceptAll == true;
    _urlDefaultAccept =
        state.urlDefaultFilter.isEmpty ||
        state.urlDefaultFilter.first.acceptAll == true;
    for (final controller in _saControllers.values) {
      controller.dispose();
    }
    _saControllers.clear();
    _saSwitches.clear();
    final sa = state.simpleAccess;
    _saSwitches['enable_icmp_from_lan_sw'] = _isOn(sa.enableIcmpFromLanSw);
    _saSwitches['enable_icmp_from_wan_sw'] = _isOn(sa.enableIcmpFromWanSw);
    _saSwitches['enable_web_login_from_lan_sw'] = _isOn(
      sa.enableWebLoginFromLanSw,
    );
    _saSwitches['enable_web_login_from_wan_sw'] = _isOn(
      sa.enableWebLoginFromWanSw,
    );
    _seedSaIps('lan_ip_for_icmp', sa.lanIpForIcmp);
    _seedSaIps('wan_ip_for_icmp', sa.wanIpForIcmp);
    _seedSaIps('lan_ip_for_web_login', sa.lanIpForWebLogin);
    _seedSaIps('wan_ip_for_web_login', sa.wanIpForWebLogin);
    _parentalUrl = List<ParentUrlEntry>.from(state.parentalUrl);
    _parentalTime = List<ParentTimeEntry>.from(state.parentalTime);
    _parentalSpeed = List<ParentSpeedEntry>.from(state.parentalSpeed);
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<FirewallBloc, FirewallState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'saved') {
          context.showSnackBar(message: t.saved);
        }
        if (!state.loading) {
          _seedFromState(state);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }
        _seedFromState(state);
        final busy = state.actionLoading;

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<FirewallBloc>().add(const FirewallRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.ddosProtection,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile('ddosSwich', _ddosOn, busy, (value) {
                      setState(() {
                        _ddosOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DdosApplied(Ddos(ddosSwich: _ddosOn ? '1' : '0')),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.simpleAccess,
                subtitle: t.currentSettings,
                trailing: IconButton(
                  tooltip: t.clearAllRules,
                  icon: const Icon(Icons.delete_sweep_outlined),
                  onPressed: busy
                      ? null
                      : () async {
                          final confirmed = await _confirmDelete(context);
                          if (!confirmed || !context.mounted) {
                            return;
                          }
                          setState(() {
                            for (final key in _saSwitchKeys) {
                              _saSwitches[key] = false;
                            }
                            for (final controller in _saControllers.values) {
                              controller.clear();
                            }
                          });
                          context.read<FirewallBloc>().add(
                            SimpleAccessApplied(
                              SimpleAccess(
                                enableIcmpFromLanSw: '0',
                                enableIcmpFromWanSw: '0',
                                enableWebLoginFromLanSw: '0',
                                enableWebLoginFromWanSw: '0',
                                lanIpForIcmp: List<String>.filled(5, ''),
                                wanIpForIcmp: List<String>.filled(5, ''),
                                lanIpForWebLogin: List<String>.filled(5, ''),
                                wanIpForWebLogin: List<String>.filled(5, ''),
                              ),
                            ),
                          );
                        },
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final key in _saSwitchKeys)
                      _switchTile(key, _saSwitches[key] ?? false, busy, (
                        value,
                      ) {
                        setState(() {
                          _saSwitches[key] = value;
                        });
                      }),
                    for (final prefix in _saIpPrefixes)
                      for (var i = 0; i < 5; i++) ...[
                        _textField(
                          _saControllers['${prefix}_$i']!,
                          '${prefix}_$i',
                          enabled: !busy,
                        ),
                        const SizedBox(height: 12),
                      ],
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        SimpleAccessApplied(
                          SimpleAccess(
                            enableIcmpFromLanSw:
                                _saSwitches['enable_icmp_from_lan_sw'] == true
                                ? '1'
                                : '0',
                            enableIcmpFromWanSw:
                                _saSwitches['enable_icmp_from_wan_sw'] == true
                                ? '1'
                                : '0',
                            enableWebLoginFromLanSw:
                                _saSwitches['enable_web_login_from_lan_sw'] ==
                                    true
                                ? '1'
                                : '0',
                            enableWebLoginFromWanSw:
                                _saSwitches['enable_web_login_from_wan_sw'] ==
                                    true
                                ? '1'
                                : '0',
                            lanIpForIcmp: <String>[
                              for (var i = 0; i < 5; i++)
                                _saControllers['lan_ip_for_icmp_$i']!.text
                                    .trim(),
                            ],
                            wanIpForIcmp: <String>[
                              for (var i = 0; i < 5; i++)
                                _saControllers['wan_ip_for_icmp_$i']!.text
                                    .trim(),
                            ],
                            lanIpForWebLogin: <String>[
                              for (var i = 0; i < 5; i++)
                                _saControllers['lan_ip_for_web_login_$i']!.text
                                    .trim(),
                            ],
                            wanIpForWebLogin: <String>[
                              for (var i = 0; i < 5; i++)
                                _saControllers['wan_ip_for_web_login_$i']!.text
                                    .trim(),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              SectionCard(
                title: t.parentControl,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _switchTile(t.parentControl, _parentOn, busy, (value) {
                      setState(() {
                        _parentOn = value;
                      });
                    }),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        ParentApplied(_parentOn),
                      );
                    }),
                  ],
                ),
              ),
              if (_parentOn) ...<Widget>[
                SectionCard(
                  title: t.parentalUrl,
                  trailing: TextButton.icon(
                    onPressed: busy
                        ? null
                        : () {
                            _editParentUrl(context, null);
                          },
                    icon: const Icon(Icons.add),
                    label: Text(t.add),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      if (_parentalUrl.isEmpty)
                        Text(t.noData)
                      else
                        for (var i = 0; i < _parentalUrl.length; i++)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            title: Text(_txt(_parentalUrl[i].mac)),
                            subtitle: Text(_txt(_parentalUrl[i].url)),
                            trailing: Wrap(
                              spacing: 4,
                              children: <Widget>[
                                IconButton(
                                  tooltip: t.edit,
                                  icon: const Icon(Icons.edit_outlined),
                                  onPressed: busy
                                      ? null
                                      : () {
                                          _editParentUrl(context, i);
                                        },
                                ),
                                IconButton(
                                  tooltip: t.delete,
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: busy
                                      ? null
                                      : () async {
                                          final confirmed =
                                              await _confirmDelete(context);
                                          if (confirmed && context.mounted) {
                                            setState(() {
                                              _parentalUrl.removeAt(i);
                                            });
                                          }
                                        },
                                ),
                              ],
                            ),
                          ),
                      const SizedBox(height: 12),
                      _applyButton(busy, () {
                        context.read<FirewallBloc>().add(
                          ParentalUrlApplied(_parentalUrl),
                        );
                      }),
                    ],
                  ),
                ),
                SectionCard(
                  title: t.parentalTime,
                  trailing: TextButton.icon(
                    onPressed: busy
                        ? null
                        : () {
                            _editParentTime(context, null);
                          },
                    icon: const Icon(Icons.add),
                    label: Text(t.add),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      if (_parentalTime.isEmpty)
                        Text(t.noData)
                      else
                        for (var i = 0; i < _parentalTime.length; i++)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            title: Text(_txt(_parentalTime[i].mac)),
                            subtitle: Text(
                              '${_txt(_parentalTime[i].startTime)} - ${_txt(_parentalTime[i].endTime)} • ${_txt(_parentalTime[i].scheduleDays)}',
                            ),
                            trailing: Wrap(
                              spacing: 4,
                              children: <Widget>[
                                IconButton(
                                  tooltip: t.edit,
                                  icon: const Icon(Icons.edit_outlined),
                                  onPressed: busy
                                      ? null
                                      : () {
                                          _editParentTime(context, i);
                                        },
                                ),
                                IconButton(
                                  tooltip: t.delete,
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: busy
                                      ? null
                                      : () async {
                                          final confirmed =
                                              await _confirmDelete(context);
                                          if (confirmed && context.mounted) {
                                            setState(() {
                                              _parentalTime.removeAt(i);
                                            });
                                          }
                                        },
                                ),
                              ],
                            ),
                          ),
                      const SizedBox(height: 12),
                      _applyButton(busy, () {
                        context.read<FirewallBloc>().add(
                          ParentalTimeApplied(_parentalTime),
                        );
                      }),
                    ],
                  ),
                ),
                SectionCard(
                  title: t.parentalSpeed,
                  trailing: TextButton.icon(
                    onPressed: busy
                        ? null
                        : () {
                            _editParentSpeed(context, null);
                          },
                    icon: const Icon(Icons.add),
                    label: Text(t.add),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      if (_parentalSpeed.isEmpty)
                        Text(t.noData)
                      else
                        for (var i = 0; i < _parentalSpeed.length; i++)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            dense: true,
                            title: Text(_txt(_parentalSpeed[i].ip)),
                            subtitle: Text(
                              '${_txt(_parentalSpeed[i].maxSpeed)} KB/s • ${_txt(_parentalSpeed[i].ippro)}',
                            ),
                            trailing: Wrap(
                              spacing: 4,
                              children: <Widget>[
                                IconButton(
                                  tooltip: t.edit,
                                  icon: const Icon(Icons.edit_outlined),
                                  onPressed: busy
                                      ? null
                                      : () {
                                          _editParentSpeed(context, i);
                                        },
                                ),
                                IconButton(
                                  tooltip: t.delete,
                                  icon: const Icon(Icons.delete_outline),
                                  onPressed: busy
                                      ? null
                                      : () async {
                                          final confirmed =
                                              await _confirmDelete(context);
                                          if (confirmed && context.mounted) {
                                            setState(() {
                                              _parentalSpeed.removeAt(i);
                                            });
                                          }
                                        },
                                ),
                              ],
                            ),
                          ),
                      const SizedBox(height: 12),
                      _applyButton(busy, () {
                        context.read<FirewallBloc>().add(
                          ParentalSpeedApplied(_parentalSpeed),
                        );
                      }),
                    ],
                  ),
                ),
              ],
              SectionCard(
                title: t.defaultPolicy,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RadioGroup<bool>(
                      groupValue: _defaultAccept,
                      onChanged: (value) {
                        if (busy || value == null) {
                          return;
                        }
                        setState(() {
                          _defaultAccept = value;
                        });
                      },
                      child: Column(
                        children: [
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: true,
                            title: Text(t.acceptAllLabel),
                          ),
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: false,
                            title: Text(t.denyAllLabel),
                          ),
                        ],
                      ),
                    ),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DefaultPolicyApplied(
                          acceptAll: _defaultAccept,
                          isUrl: false,
                        ),
                      );
                    }),
                    const SizedBox(height: 16),
                    const Divider(height: 1),
                    const SizedBox(height: 8),
                    RadioGroup<bool>(
                      groupValue: _urlDefaultAccept,
                      onChanged: (value) {
                        if (busy || value == null) {
                          return;
                        }
                        setState(() {
                          _urlDefaultAccept = value;
                        });
                      },
                      child: Column(
                        children: [
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: true,
                            title: Text('URL: ${t.acceptAllLabel}'),
                          ),
                          RadioListTile<bool>(
                            contentPadding: EdgeInsets.zero,
                            value: false,
                            title: Text('URL: ${t.denyAllLabel}'),
                          ),
                        ],
                      ),
                    ),
                    _applyButton(busy, () {
                      context.read<FirewallBloc>().add(
                        DefaultPolicyApplied(
                          acceptAll: _urlDefaultAccept,
                          isUrl: true,
                        ),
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
