import 'package:flutter/material.dart';
import 'package:zlt_x28/l10n/app_localizations.dart';

extension BuildContextExtension on BuildContext {
  void showError({String? title, required String message, bool isWarning = false}) {
    final theme = Theme.of(this);
    final l10n = AppLocalizations.of(this);
    final resolvedTitle = title ?? (isWarning ? (l10n?.warning ?? 'Warning') : (l10n?.errorTitle ?? 'Error'));
    final backgroundColor = isWarning ? theme.colorScheme.tertiaryContainer : theme.colorScheme.errorContainer;
    final foregroundColor = isWarning ? theme.colorScheme.onTertiaryContainer : theme.colorScheme.onErrorContainer;

    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: backgroundColor,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            resolvedTitle,
            style: theme.textTheme.titleSmall?.copyWith(
              color: foregroundColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(color: foregroundColor),
          ),
        ],
      ),
    );

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  void showSnackBar({required String message}) {
    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(message),
        ),
      );
  }

  void dismissKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<T?> navigatorPush<T>({required Widget screen, bool fullscreenDialog = false}) async {
    return Navigator.of(this).push<T>(
      MaterialPageRoute<T>(
        fullscreenDialog: fullscreenDialog,
        builder: (context) {
          return screen;
        },
      ),
    );
  }

  Future<T?> navigatorPushReplacement<T, TO>({required Widget screen, bool fullscreenDialog = false}) async {
    return Navigator.of(this).pushReplacement<T, TO>(
      MaterialPageRoute<T>(
        fullscreenDialog: fullscreenDialog,
        builder: (context) {
          return screen;
        },
      ),
    );
  }

  Future<T?> navigatorPushAndRemoveUntil<T>({required Widget screen, bool fullscreenDialog = false}) async {
    return Navigator.of(this).pushAndRemoveUntil<T>(
      MaterialPageRoute<T>(
        fullscreenDialog: fullscreenDialog,
        builder: (context) {
          return screen;
        },
      ),
      (route) {
        return false;
      },
    );
  }

  void navigatorPop<T extends Object?>([T? result]) {
    Navigator.of(this).pop(result);
  }
}
