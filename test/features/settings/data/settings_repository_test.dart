import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/features/settings/data/repositories/settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SettingsRepository repository;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repository = SettingsRepository();
  });

  test('returns default settings on first run', () async {
    final settings = await repository.getSettings();

    expect(settings.localeCode, 'es');
    expect(settings.onboardingCompleted, isFalse);
  });

  test('persists locale and onboarding flags', () async {
    await repository.setLocaleCode('en');
    await repository.setOnboardingCompleted(completed: true);

    final settings = await repository.getSettings();

    expect(settings.localeCode, 'en');
    expect(settings.onboardingCompleted, isTrue);
  });
}
