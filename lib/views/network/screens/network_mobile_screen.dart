import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/network/bloc/network_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class NetworkMobileScreen extends StatefulWidget {
  const NetworkMobileScreen({super.key});

  @override
  State<NetworkMobileScreen> createState() {
    return _NetworkMobileScreenState();
  }
}

class _NetworkMobileScreenState extends State<NetworkMobileScreen> {
  bool _autoDial = false;
  bool _flightMode = false;
  bool _lteCA = false;
  bool _nrCA = false;
  bool _seeded = false;

  @override
  void dispose() {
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

  void _seedFromState(NetworkState state) {
    if (_seeded || state.loading) {
      return;
    }
    final networkSet = state.networkSet;
    _autoDial = _isOn(networkSet.dialMode);
    _flightMode = _isOn(networkSet.flightMode);
    _lteCA = _isOn(networkSet.lteCA);
    _nrCA = _isOn(networkSet.nrCA);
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
        if (state.successMessage == 'mobile_network_updated') {
          context.showSnackBar(message: t.mobileNetworkUpdated);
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
                title: t.mobileNetworkSettings,
                subtitle: t.currentSettings,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InfoRow(
                      label: 'networkMode',
                      value: _txt(state.networkSet.networkMode),
                    ),
                    InfoRow(
                      label: 'deviceMode',
                      value: _txt(state.networkSet.deviceMode),
                    ),
                    InfoRow(
                      label: 'mode5g',
                      value: _txt(state.networkSet.mode5g),
                    ),
                    InfoRow(
                      label: t.roaming,
                      value: _isOn(state.networkSet.roamingEnable)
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
            ],
          ),
        );
      },
    );
  }
}
