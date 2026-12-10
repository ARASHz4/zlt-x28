import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/views/sms/screens/sms_list_helpers.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';

class SmsOutboxScreen extends StatelessWidget {
  const SmsOutboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return BlocConsumer<SmsBloc, SmsState>(
      listener: (context, state) {
        if (state.errorMessage != null && !state.loading) {
          context.showError(message: state.errorMessage!);
        }
        if (state.successMessage == 'sms_deleted') {
          context.showSnackBar(message: t.smsDeleted);
        }
      },
      builder: (context, state) {
        if (state.loading) {
          return LoadingBlock(label: t.loading);
        }

        return RefreshIndicator(
          onRefresh: () async {
            context.read<SmsBloc>().add(const SmsRefreshed());
          },
          child: ListView(
            addAutomaticKeepAlives: false,
            padding: const EdgeInsets.all(16),
            children: [
              SmsMessagesCard(
                title: t.smsOutbox,
                entries: state.outbox,
                isInbox: false,
                bannerText: state.sendFull ? t.smsOutboxFull : null,
              ),
            ],
          ),
        );
      },
    );
  }
}
