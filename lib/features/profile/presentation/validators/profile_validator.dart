import 'package:flutter/widgets.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the ProfileValidator type.
class ProfileValidator {
  /// Stores max Person Name Length.
  static const int maxPersonNameLength = 80;

  /// Stores max Business Name Length.
  static const int maxBusinessNameLength = 120;

  /// Validate Person Name.
  static String? validatePersonName(BuildContext context, String? value) {
    final l10n = context.l10n;
    final text = value?.trim() ?? '';

    if (text.isEmpty) return l10n.profileNameRequired;
    if (text.length > maxPersonNameLength) {
      return l10n.errorProfileNameTooLong;
    }

    return null;
  }

  /// Validate Business Name.
  static String? validateBusinessName(BuildContext context, String? value) {
    final l10n = context.l10n;
    final text = value?.trim() ?? '';

    if (text.isEmpty) return null;
    if (text.length > maxBusinessNameLength) {
      return l10n.errorProfileBusinessNameTooLong;
    }

    return null;
  }
}
