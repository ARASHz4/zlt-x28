import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/wifi_clients.dart';
import 'package:zlt_x28/utils/base64_text.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class WifiStatusScreen extends StatelessWidget {
  const WifiStatusScreen({super.key});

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
    final text = _rawStr(value).toLowerCase();
    return text == '1' || text == 'true' || text == 'on';
  }

  String _onOff(AppLocalizations t, dynamic value) {
    return _isOn(value) ? t.on : t.off;
  }

  String _authLabel(AppLocalizations t, String code) {
    if (code == '0') {
      return t.authOpen;
    }
    if (code == '1') {
      return t.authWpaPsk;
    }
    if (code == '2') {
      return t.authWpa2Psk;
    }
    if (code == '3') {
      return t.authWpaWpa2Mixed;
    }
    if (code == '4') {
      return t.authWpa3Sae;
    }
    if (code == '5') {
      return t.authWpa23Mixed;
    }
    if (code == '6') {
      return t.authWep;
    }
    return code;
  }

  String _bandWidthLabel(AppLocalizations t, String code, bool is5g) {
    if (is5g) {
      if (code == '3') {
        return t.bandWidth80;
      }
      if (code == '4') {
        return t.bandWidth160;
      }
    } else if (code == '2') {
      return t.bandWidth2040;
    }
    if (code == '1') {
      return t.bandWidth40;
    }
    if (code == '0') {
      return t.bandWidth20;
    }
    return _txt(code);
  }

  String _channelText(String? channel, String? actualChannel) {
    final raw = _rawStr(channel);
    if (raw == 'auto') {
      final actual = _rawStr(actualChannel);
      return actual.isEmpty ? 'Auto' : 'Auto ($actual)';
    }
    return _txt(raw);
  }

  String _workModeLabel(WifiState state, String? code, bool is5g) {
    final para = state.wlanPara;
    if (para != null) {
      final options = is5g ? para.workMode5g : para.workMode2g;
      for (final option in options) {
        if (option.value == _rawStr(code)) {
          return option.name;
        }
      }
    }
    return _txt(code);
  }

  Widget _bandCard(
    BuildContext context,
    WifiState state, {
    required String title,
    required bool is5g,
  }) {
    final t = AppLocalizations.of(context)!;
    final String? ssid;
    final String? wifiOpen;
    final String? broadcast;
    final String? auth;
    final String? workMode;
    final String? bandWidth;
    final String? channelText;
    final String? linkStatus;
    final String? reconnect;
    final Map<String, dynamic> jsonData;
    final List<ConnectedClient> clients;
    if (is5g) {
      final main = state.wifi5gMain;
      ssid = Base64Text.decode(main.ssid);
      wifiOpen = main.wifiOpen;
      broadcast = main.broadcast;
      auth = main.authenticationType;
      workMode = main.wifiWorkMode;
      bandWidth = main.bandWidth;
      channelText = _channelText(main.channel, main.wifi5Channel);
      linkStatus = main.clientLinkStatus;
      reconnect = main.reconnectCount;
      jsonData = main.toJson();
      clients = state.clients5g;
    } else {
      final main = state.wireless;
      ssid = Base64Text.decode(main.ssid);
      wifiOpen = main.wifiOpen;
      broadcast = main.broadcast;
      auth = main.authenticationType;
      workMode = main.wifiWorkMode;
      bandWidth = main.bandWidth;
      channelText = _channelText(main.channel, main.wifi24Channel);
      linkStatus = main.clientLinkStatus;
      reconnect = main.reconnectCount;
      jsonData = main.toJson();
      clients = state.clients24;
    }
    return SectionCard(
      title: title,
      trailing: IconButton(
        icon: const Icon(Icons.code),
        onPressed: () {
          UiHelpers.showJsonDialog(context, title: title, data: jsonData);
        },
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          InfoRow(
            label: t.workMode,
            value: _workModeLabel(state, workMode, is5g),
          ),
          InfoRow(label: t.enabled, value: _onOff(t, wifiOpen)),
          InfoRow(label: t.broadcastLabel, value: _onOff(t, broadcast)),
          InfoRow(label: t.ssid, value: _txt(ssid)),
          InfoRow(label: t.channel, value: channelText),
          InfoRow(
            label: t.bandWidth,
            value: _bandWidthLabel(t, _rawStr(bandWidth), is5g),
          ),
          InfoRow(
            label: t.authenticationType,
            value: _authLabel(t, _rawStr(auth)),
          ),
          if (_rawStr(
                is5g ? state.wifi5gMain.wifiMode : state.wireless.wifiMode,
              ) ==
              '1') ...<Widget>[
            InfoRow(label: t.clientLinkStatus, value: _txt(linkStatus)),
            InfoRow(label: t.reconnectCount, value: _txt(reconnect)),
          ],
          const SizedBox(height: 12),
          Text(
            t.additionalSsids,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          if (is5g)
            for (var i = 0; i < state.wifi5gSlots.length; i++)
              InfoRow(
                label: '${t.ssid} ${i + 2}',
                value: _txt(Base64Text.decode(state.wifi5gSlots[i].ssid)),
              )
          else
            for (var i = 0; i < state.wifi24Slots.length; i++)
              InfoRow(
                label: '${t.ssid} ${i + 2}',
                value: _txt(Base64Text.decode(state.wifi24Slots[i].ssid)),
              ),
          const SizedBox(height: 12),
          Text(
            t.connectedClients,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          if (clients.isEmpty)
            Text(t.noData)
          else
            for (final client in clients)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                leading: const Icon(Icons.devices_outlined),
                title: Text(_txt(client.user ?? client.mac)),
                subtitle: Text(
                  '${_txt(client.ip)} • ${_txt(client.ssid)} • '
                  'RSSI ${_txt(client.rssi)} • TX ${_txt(client.txrate)} • RX ${_txt(client.rxrate)}',
                ),
              ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<WifiBloc, WifiState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<WifiBloc>().add(const WifiRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              _bandCard(context, state, title: t.wifi24g, is5g: false),
              _bandCard(context, state, title: t.wifi5g, is5g: true),
            ],
          ),
        );
      },
    );
  }
}
