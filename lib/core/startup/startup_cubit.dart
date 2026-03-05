import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubiqta/features/settings/domain/repositories/i_settings_repository.dart';

part 'startup_state.dart';

/// Defines the StartupCubit type.
class StartupCubit extends Cubit<StartupState> {
  /// Creates a StartupCubit.
  StartupCubit({required ISettingsRepository settingsRepository})
    : _settingsRepository = settingsRepository,
      super(const StartupState(status: StartupStatus.loading));

  final ISettingsRepository _settingsRepository;

  /// Initialize.
  Future<void> initialize() async {
    emit(const StartupState(status: StartupStatus.loading));

    final settings = await _settingsRepository.getSettings();
    if (settings.onboardingCompleted) {
      emit(const StartupState(status: StartupStatus.ready));
      return;
    }

    emit(const StartupState(status: StartupStatus.needsOnboarding));
  }

  /// Complete Onboarding.
  Future<void> completeOnboarding() async {
    await _settingsRepository.setOnboardingCompleted(completed: true);
    emit(const StartupState(status: StartupStatus.ready));
  }
}
