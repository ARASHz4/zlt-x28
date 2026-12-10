import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/radio/bloc/radio_bloc.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class RadioSignalScreen extends StatelessWidget {
  const RadioSignalScreen({super.key});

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

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<RadioBloc, RadioState>(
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
            context.read<RadioBloc>().add(const RadioRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SectionCard(
                title: t.radioSignal,
                subtitle: t.radioSignalSubtitle,
                trailing: IconButton(
                  icon: const Icon(Icons.code),
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.radioSignal,
                      data: state.signal.toJson(),
                    );
                  },
                ),
                child: Column(
                  children: [
                    InfoRow(label: 'PLMN', value: _txt(state.signal.plmn)),
                    InfoRow(
                      label: t.networkType,
                      value: _txt(state.signal.networkTypeStr),
                    ),
                    InfoRow(
                      label: 'Band',
                      value: _txt(state.signal.currentband),
                    ),
                    InfoRow(
                      label: '5G Band',
                      value: _txt(state.signal.currentband5g),
                    ),
                    InfoRow(label: 'PCI', value: _txt(state.signal.pci)),
                    InfoRow(label: 'EARFCN', value: _txt(state.signal.freq)),
                    InfoRow(label: 'RSRP', value: _txt(state.signal.rsrp)),
                    InfoRow(label: 'RSRQ', value: _txt(state.signal.rsrq)),
                    InfoRow(label: 'SINR', value: _txt(state.signal.sinr)),
                    InfoRow(label: 'CQI', value: _txt(state.signal.cqi)),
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
