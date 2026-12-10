import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/sms/bloc/sms_bloc.dart';
import 'package:zlt_x28/views/sms/screens/sms_list_helpers.dart';
import 'package:zlt_x28/widgets/common/info_widgets.dart';
import 'package:zlt_x28/widgets/common/ui_helpers.dart';

class SmsInboxScreen extends StatelessWidget {
  const SmsInboxScreen({super.key});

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
        if (state.successMessage == 'sms_read_all') {
          context.showSnackBar(message: t.smsMarkedRead);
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
              SectionCard(
                title: t.smsInboxInfo,
                trailing: IconButton(
                  onPressed: () {
                    UiHelpers.showJsonDialog(
                      context,
                      title: t.smsInboxInfo,
                      data: state.smsInfo.toJson(),
                    );
                  },
                  icon: const Icon(Icons.code),
                ),
                child: Column(
                  children: [
                    InfoRow(
                      label: t.smsUnread,
                      value: smsTxt(state.smsInfo.localUnread),
                    ),
                    InfoRow(
                      label: t.inboxUnreadNum,
                      value: smsTxt(state.smsInfo.smsUnreadNums),
                    ),
                    InfoRow(
                      label: t.inboxCount,
                      value: smsTxt(state.smsInfo.smsDevUnreadNum),
                    ),
                    InfoRow(
                      label: t.outboxCount,
                      value: smsTxt(state.smsInfo.smsDevOutboxNum),
                    ),
                    InfoRow(
                      label: t.draftsCount,
                      value: smsTxt(state.smsInfo.smsDevDraftsNum),
                    ),
                  ],
                ),
              ),
              SmsMessagesCard(
                title: t.smsInbox,
                entries: state.inbox,
                isInbox: true,
                bannerText: state.receiveFull ? t.smsInboxFull : null,
              ),
            ],
          ),
        );
      },
    );
  }
}
