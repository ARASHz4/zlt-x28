import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:zlt_x28/extensions.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';

class UiHelpers {
  const UiHelpers._();

  static String prettyJson(Map<String, dynamic> data) {
    return const JsonEncoder.withIndent('  ').convert(data);
  }

  static Future<bool?> showConfirmDialog(
    BuildContext context, {
    required String message,
    String? title,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        final t = AppLocalizations.of(dialogContext)!;
        return AlertDialog(
          title: Text(title ?? t.confirm),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop(false);
              },
              child: Text(t.cancel),
            ),
            FilledButton(
              onPressed: () {
                dialogContext.navigatorPop(true);
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
    return result;
  }

  static Future<void> showJsonDialog(
    BuildContext context, {
    required String title,
    required Map<String, dynamic> data,
  }) async {
    final pretty = prettyJson(data);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final t = AppLocalizations.of(dialogContext)!;
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(child: SelectableText(pretty)),
          actions: [
            TextButton(
              onPressed: () {
                dialogContext.navigatorPop();
              },
              child: Text(t.confirm),
            ),
          ],
        );
      },
    );
  }
}
