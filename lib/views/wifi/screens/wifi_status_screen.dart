import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/wifi/bloc/wifi_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';
import 'package:zlt_x28/models/wifi_info.dart';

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

  Widget _wifiStatusCard(BuildContext context, String title, WifiInfo data) {
    final t = AppLocalizations.of(context)!;
    return SectionCard(
      title: title,
      trailing: IconButton(
        icon: const Icon(Icons.code),
        onPressed: () {
          UiHelpers.showJsonDialog(context, title: title, data: data.toJson());
        },
      ),
      child: Column(
        children: [
          InfoRow(label: t.ssid, value: _txt(data.wifiSsid)),
          InfoRow(label: t.enabled, value: _txt(data.wifiEnable)),
          InfoRow(label: t.channel, value: _txt(data.wifiChannel)),
          InfoRow(label: t.mode, value: _txt(data.wifiMode)),
          InfoRow(label: 'Security', value: _txt(data.wifiWpa)),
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
            children: [
              _wifiStatusCard(context, t.wifi24g, state.wifi24),
              _wifiStatusCard(context, t.wifi5g, state.wifi5),
            ],
          ),
        );
      },
    );
  }
}
