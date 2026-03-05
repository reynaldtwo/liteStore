import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:nubiqta/features/settings/domain/entities/app_settings.dart';
import 'package:nubiqta/features/settings/domain/repositories/i_settings_repository.dart';
import 'package:nubiqta/features/settings/presentation/cubit/locale_cubit.dart';
import 'package:nubiqta/l10n/l10n.dart';

class _FakeSettingsRepository implements ISettingsRepository {
  String _localeCode = 'es';
  bool _onboardingCompleted = false;

  @override
  Future<AppSettings> getSettings() async {
    return AppSettings(
      localeCode: _localeCode,
      onboardingCompleted: _onboardingCompleted,
    );
  }

  @override
  Future<void> setLocaleCode(String localeCode) async {
    _localeCode = localeCode;
  }

  @override
  Future<void> setOnboardingCompleted({required bool completed}) async {
    _onboardingCompleted = completed;
  }
}

void main() {
  testWidgets('requires language before next on first page', (
    tester,
  ) async {
    final settingsRepository = _FakeSettingsRepository();

    await tester.pumpWidget(
      RepositoryProvider<ISettingsRepository>.value(
        value: settingsRepository,
        child: BlocProvider(
          create: (_) => LocaleCubit(settingsRepository: settingsRepository),
          child: MaterialApp(
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: OnboardingPage(
              onCompleted: () async {},
            ),
          ),
        ),
      ),
    );

    final nextButtonFinder = find.widgetWithText(FilledButton, 'Next');
    final initialButton = tester.widget<FilledButton>(nextButtonFinder);
    expect(initialButton.onPressed, isNull);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    final enabledButton = tester.widget<FilledButton>(nextButtonFinder);
    expect(enabledButton.onPressed, isNotNull);

    await tester.tap(nextButtonFinder);
    await tester.pumpAndSettle();

    expect(find.text('Works offline'), findsOneWidget);
  });
}
