import 'package:nubiqta/features/settings/domain/entities/app_settings.dart';

/// Defines the ISettingsRepository type.
abstract class ISettingsRepository {
  /// Get Settings.
  Future<AppSettings> getSettings();

  /// Set Locale Code.
  Future<void> setLocaleCode(String localeCode);

  /// Set Onboarding Completed.
  Future<void> setOnboardingCompleted({required bool completed});
}
