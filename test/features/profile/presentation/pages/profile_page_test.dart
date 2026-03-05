import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/features/profile/domain/entities/user_profile.dart';
import 'package:nubiqta/features/profile/domain/repositories/i_profile_repository.dart';
import 'package:nubiqta/features/profile/presentation/pages/profile_page.dart';
import 'package:nubiqta/l10n/l10n.dart';

class _FakeProfileRepository implements IProfileRepository {
  UserProfile _profile = UserProfile.empty;

  @override
  Future<UserProfile> getProfile() async {
    return _profile;
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    _profile = profile;
  }
}

class _FakeHapticService implements IHapticService {
  int successCount = 0;

  @override
  Future<void> error() async {}

  @override
  Future<void> selection() async {}

  @override
  Future<void> success() async {
    successCount++;
  }

  @override
  Future<void> warning() async {}
}

void main() {
  testWidgets('shows success feedback when profile is saved', (tester) async {
    final profileRepository = _FakeProfileRepository();
    final hapticService = _FakeHapticService();

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<IProfileRepository>.value(
            value: profileRepository,
          ),
          RepositoryProvider<IHapticService>.value(value: hapticService),
        ],
        child: const MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ProfilePage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Ana');
    await tester.tap(find.widgetWithText(FilledButton, 'Save profile'));
    await tester.pumpAndSettle();

    expect(find.text('Profile saved successfully.'), findsOneWidget);
    expect(hapticService.successCount, 1);
  });
}
