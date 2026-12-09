import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';
import 'package:zlt_x28/views/login/login_page.dart';

void main() {
  testWidgets('renders login page', (WidgetTester tester) async {
    final dir = Directory.systemTemp.createTempSync('zlt_widget_test_');
    await tester.runAsync(() async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      Hive.init(dir.path);
      await Hive.openBox<dynamic>('app_session');
    });

    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: LoginPage(),
      ),
    );

    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(find.text('Router Login'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);

    await tester.runAsync(() async {
      await Hive.close();
    });
    dir.deleteSync(recursive: true);
  });
}
