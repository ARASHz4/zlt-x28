import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/network_signal.dart';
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

  String _pair(String? first, String? second, {String unit = ''}) {
    final a = _txt(first);
    final b = _txt(second);
    final left = a == '-' ? '-' : '$a$unit';
    final right = b == '-' ? '-' : '$b$unit';
    return '$left / $right';
  }

  String _formatDialTime(String? value) {
    final seconds = int.tryParse((value ?? '').trim());
    if (seconds == null) {
      return '-';
    }
    final days = seconds ~/ 86400;
    final rest = seconds % 86400;
    final hours = rest ~/ 3600;
    final minutes = (rest % 3600) ~/ 60;
    final secs = rest % 60;
    String two(int v) {
      return v.toString().padLeft(2, '0');
    }

    if (days > 0) {
      return '${days}day,$hours:${two(minutes)}:${two(secs)}';
    }
    return '$hours:${two(minutes)}:${two(secs)}';
  }

  Widget _row(String label, String value) {
    return InfoRow(label: label, value: value);
  }

  List<Widget> _lteRows(NetworkSignal s) {
    return <Widget>[
      _row('RSRP (dBm)', _pair(s.rsrp, s.rsrp5g, unit: '')),
      _row('RSSI (dBm)', _pair(s.rssi, s.rssi5g)),
      _row('RSRQ (dB)', _pair(s.rsrq, s.rsrq5g)),
      _row('SINR (dB)', _pair(s.sinr, s.sinr5g)),
      _row('PCI', _pair(s.pci, s.pci5g)),
      _row('EARFCN', _pair(s.freq, s.freq5g)),
      _row('ENODEBID', _pair(s.enodebid, s.enodebid5g)),
      _row('CELL_ID', _pair(s.cellId, s.cellId5g)),
      _row('CQI', _pair(s.cqi, s.cqi5g)),
      _row('DL MCS', _pair(s.dlMcs, s.dlMcs5g)),
      _row('UL MCS', _pair(s.ulMcs, s.ulMcs5g)),
      _row('Bandwidth', _pair(s.bandwidth, s.bandwidth5g)),
      _row('Band', _pair(s.currentband, s.currentband5g)),
      _row('ECGI', _txt(s.ecgi)),
      _row('NCGI', _txt(s.ncgi)),
      _row('Max UL QAM', _pair(s.maxUlQam, s.maxUlQam5g)),
      _row('Max DL QAM', _pair(s.maxDlQam, s.maxDlQam5g)),
      _row('Rank', _pair(s.rank4g, s.rank5g)),
      _row('TAC', _pair(s.tac4g, s.tac5g)),
    ];
  }

  List<Widget> _wcdmaRows(NetworkSignal s) {
    return <Widget>[
      _row('RSCP', _txt(s.rscp)),
      _row('RSSI (dBm)', _txt(s.rssi3g)),
      _row('EcNo (dB)', _txt(s.ecio)),
      _row('CELL_ID', _txt(s.cellId3g)),
      _row('UARFCN', _txt(s.uarfcn)),
      _row('PSC', _txt(s.psc)),
      _row('Band', _txt(s.currentband3g)),
      _row('Bandwidth', _txt(s.bandwidth3g)),
    ];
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
        final s = state.signal;
        final is3g = _txt(s.networkTypeStr).contains('3G');
        final level = _txt(s.signalLvl);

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
                      data: s.toJson(),
                    );
                  },
                ),
                child: Column(
                  children: [
                    _row('PLMN', _txt(s.plmn)),
                    _row(t.networkType, _txt(s.networkTypeStr)),
                    _row(t.signalLevel, level == '-' ? '-' : '$level / 5'),
                    _row('Operator', _txt(s.networkOperator)),
                    if (is3g) ..._wcdmaRows(s) else ..._lteRows(s),
                    _row('Dial Time', _formatDialTime(s.dialTime)),
                    _row('Flow DL', _txt(s.flowDl)),
                    _row('Flow UL', _txt(s.flowUl)),
                    _row('Monthly Flow', _txt(s.monTotalFlow)),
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
