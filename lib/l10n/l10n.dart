import 'package:flutter/widgets.dart';
import 'package:nubiqta/l10n/gen/app_localizations.dart';

export 'package:nubiqta/l10n/gen/app_localizations.dart';

/// Adds helper APIs for AppLocalizationsX.
extension AppLocalizationsX on BuildContext {
  /// Returns l10n.
  AppLocalizations get l10n => AppLocalizations.of(this);
}
