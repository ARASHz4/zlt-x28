import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/models/sms_list.dart';
import 'package:zlt_x28/views/sms/screens/sms_list_helpers.dart';

void main() {
  testWidgets('sms message dialog opens without errors', (
    WidgetTester tester,
  ) async {
    final entry = SmsEntry(
      index: '7',
      flag: '0',
      phoneNumber: '+989120000000',
      date: '2026/12/09',
      time: '10:20:30',
      text: 'Hello from modem',
    );
    var replied = false;
    var forwarded = false;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) {
              return Center(
                child: ElevatedButton(
                  onPressed: () async {
                    await WidgetsBinding.instance.endOfFrame;
                    if (!context.mounted) {
                      return;
                    }
                    await showDialog<void>(
                      context: context,
                      builder: (dialogContext) {
                        return SmsMessageDialog(
                          entry: entry,
                          isInbox: true,
                          sendFull: false,
                          onReply: () {
                            replied = true;
                          },
                          onEdit: () {},
                          onForward: () {
                            forwarded = true;
                          },
                        );
                      },
                    );
                  },
                  child: const Text('open'),
                ),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Hello from modem'), findsOneWidget);
    expect(find.text('+989120000000'), findsWidgets);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Reply'));
    await tester.pumpAndSettle();
    expect(replied, isTrue);
    expect(forwarded, isFalse);
    expect(tester.takeException(), isNull);
  });
}
