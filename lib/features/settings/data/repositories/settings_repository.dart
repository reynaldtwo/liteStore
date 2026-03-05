import 'package:nubiqta/features/settings/domain/entities/app_settings.dart';
import 'package:nubiqta/features/settings/domain/repositories/i_settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Defines the SettingsRepository type.
class SettingsRepository implements ISettingsRepository {
  static const _localeCodeKey = 'pref_locale_code';
  static const _onboardingCompletedKey = 'pref_onboarding_completed';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  @override
  Future<AppSettings> getSettings() async {
    final prefs = await _prefs;
    return AppSettings(
      localeCode:
          prefs.getString(_localeCodeKey) ?? AppSettings.defaults.localeCode,
      onboardingCompleted:
          prefs.getBool(_onboardingCompletedKey) ??
          AppSettings.defaults.onboardingCompleted,
    );
  }

  @override
  Future<void> setLocaleCode(String localeCode) async {
    if (localeCode != 'es' && localeCode != 'en') {
      throw ArgumentError.value(localeCode, 'localeCode');
    }

    final prefs = await _prefs;
    await prefs.setString(_localeCodeKey, localeCode);
  }

  @override
  Future<void> setOnboardingCompleted({required bool completed}) async {
    final prefs = await _prefs;
    await prefs.setBool(_onboardingCompletedKey, completed);
  }
}
