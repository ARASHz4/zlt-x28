import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';
import 'package:zlt_x28/models/route_table.dart';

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

class NetworkRoutesScreen extends StatefulWidget {
  const NetworkRoutesScreen({super.key});

  @override
  State<NetworkRoutesScreen> createState() {
    return _NetworkRoutesScreenState();
  }
}

class _NetworkRoutesScreenState extends State<NetworkRoutesScreen> {
  List<RouteEntry> _routes = <RouteEntry>[];
  final TextEditingController _arpTimeController = TextEditingController();
  bool _seeded = false;

  @override
  void dispose() {
    _arpTimeController.dispose();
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

  Widget _ipv6ModeDropdown(String value, ValueChanged<String> onChanged) {
    final t = AppLocalizations.of(context)!;
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(labelText: t.ipv6Mode),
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
    var ifNameValue = initial['ifName'] ?? 'WAN';
    const ifNameOptions = <String>['WAN', 'LAN', 'PPP', 'GRE'];
    if (!ifNameOptions.contains(ifNameValue)) {
      ifNameOptions.insert(0, ifNameValue);
    }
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
                      else if (field.key == 'ifName')
                        DropdownButtonFormField<String>(
                          key: ValueKey<String>(ifNameValue),
                          initialValue: ifNameValue,
                          decoration: InputDecoration(labelText: field.label),
                          items: ifNameOptions.map((option) {
                            return DropdownMenuItem<String>(
                              value: option,
                              child: Text(option),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value == null) {
                              return;
                            }
                            setDialogState(() {
                              ifNameValue = value;
                            });
                          },
                        )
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
                    values['ifName'] = ifNameValue;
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

  Future<void> _editRoute(BuildContext context, int? index) async {
    final t = AppLocalizations.of(context)!;
    RouteEntry? current;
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
        'ip': _rawStr(current?.ip),
        'netmask': _rawStr(current?.netmask),
        'gateway': _rawStr(current?.gateway),
        'ifName': _rawStr(current?.ifName).isEmpty
            ? 'WAN'
            : _rawStr(current?.ifName),
      },
      switches: <_DialogSwitch>[
        _DialogSwitch('valid', t.enabled, _isOn(current?.valid)),
      ],
    );
    if (result == null || !mounted) {
      return;
    }
    final entry = RouteEntry(
      ip: result.values['ip'] ?? '',
      netmask: result.values['netmask'] ?? '',
      gateway: result.values['gateway'] ?? '',
      ifName: (result.values['ifName'] ?? '').isEmpty
          ? 'WAN'
          : result.values['ifName'],
      valid: result.switches['valid'] ?? false,
    );
    setState(() {
      if (index == null) {
        _routes.add(entry);
      } else {
        _routes[index] = entry;
      }
    });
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

  void _seedFromState(NetworkState state) {
    if (_seeded || state.loading) {
      return;
    }
    _routes = List<RouteEntry>.from(state.routeTable);
    _arpTimeController.text = _rawStr(state.arpAging.arpTime);
    _seeded = true;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<NetworkBloc, NetworkState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'routes_updated') {
          context.showSnackBar(message: t.routesUpdated);
          _seeded = false;
        }
        if (state.successMessage == 'arp_aging_updated') {
          context.showSnackBar(message: t.arpAgingUpdated);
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

        return RefreshIndicator(
          onRefresh: () async {
            _seeded = false;
            context.read<NetworkBloc>().add(const NetworkRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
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
                          data: <String, dynamic>{
                            'datas': state.routeTable.map((entry) {
                              return entry.toJson();
                            }).toList(),
                          },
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
                            _isOn(_routes[i].valid)
                                ? Icons.check_circle_outline
                                : Icons.cancel_outlined,
                          ),
                          title: Text(
                            '${_txt(_routes[i].ip)} / ${_txt(_routes[i].netmask)}',
                          ),
                          subtitle: Text(
                            '${t.gateway}: ${_txt(_routes[i].gateway)} - ${_txt(_routes[i].ifName)}',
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
                                RouteTableApplied(_routes),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: t.arpAgingTime,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _textField(
                      _arpTimeController,
                      t.arpAgingTime,
                      enabled: !busy,
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: busy
                          ? null
                          : () {
                              final value = int.tryParse(
                                _arpTimeController.text.trim(),
                              );
                              if (value == null || value < 5 || value > 86400) {
                                context.showError(
                                  message: t.arpTimeInvalid,
                                  isWarning: true,
                                );
                                return;
                              }
                              context.read<NetworkBloc>().add(
                                ArpAgingApplied(value.toString()),
                              );
                            },
                      icon: const Icon(Icons.save_outlined),
                      label: Text(busy ? t.loading : t.applySettings),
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
