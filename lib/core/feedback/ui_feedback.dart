import 'package:flutter/material.dart';

/// Represents AppFeedbackStyle values.
enum AppFeedbackStyle {
  /// info.
  info,

  /// success.
  success,

  /// warning.
  warning,

  /// error.
  error,
}

/// Show App Snack Bar.
void showAppSnackBar(
  BuildContext context, {
  required String message,
  AppFeedbackStyle style = AppFeedbackStyle.info,
}) {
  final messenger = ScaffoldMessenger.of(context);

  final colorScheme = Theme.of(context).colorScheme;
  final (backgroundColor, foregroundColor) = switch (style) {
    AppFeedbackStyle.info => (
      colorScheme.inverseSurface,
      colorScheme.onInverseSurface,
    ),
    AppFeedbackStyle.success => (
      colorScheme.primaryContainer,
      colorScheme.onPrimaryContainer,
    ),
    AppFeedbackStyle.warning => (
      colorScheme.secondaryContainer,
      colorScheme.onSecondaryContainer,
    ),
    AppFeedbackStyle.error => (
      colorScheme.errorContainer,
      colorScheme.onErrorContainer,
    ),
  };
  final icon = switch (style) {
    AppFeedbackStyle.info => Icons.info_outline,
    AppFeedbackStyle.success => Icons.check_circle_outline,
    AppFeedbackStyle.warning => Icons.warning_amber_outlined,
    AppFeedbackStyle.error => Icons.error_outline,
  };

  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: foregroundColor, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: foregroundColor),
              ),
            ),
          ],
        ),
        backgroundColor: backgroundColor,
        duration: const Duration(milliseconds: 2200),
        closeIconColor: foregroundColor,
      ),
    );
}
