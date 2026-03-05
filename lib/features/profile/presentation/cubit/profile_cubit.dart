import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubiqta/features/profile/domain/entities/user_profile.dart';
import 'package:nubiqta/features/profile/domain/repositories/i_profile_repository.dart';

part 'profile_state.dart';

/// Defines the ProfileCubit type.
class ProfileCubit extends Cubit<ProfileState> {
  /// Creates a ProfileCubit.
  ProfileCubit({required IProfileRepository profileRepository})
    : _profileRepository = profileRepository,
      super(const ProfileState());

  final IProfileRepository _profileRepository;
  static const _maxPersonNameLength = 80;
  static const _maxBusinessNameLength = 120;

  /// Load.
  Future<void> load() async {
    emit(state.copyWith(status: ProfileStatus.loading, clearError: true));

    try {
      final profile = await _profileRepository.getProfile();
      emit(state.copyWith(status: ProfileStatus.ready, profile: profile));
    } on Exception {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorCode: 'profile_load_failed',
        ),
      );
    }
  }

  /// Save.
  Future<void> save({
    required String personName,
    required String businessName,
  }) async {
    final trimmedName = personName.trim();
    final trimmedBusinessName = businessName.trim();

    if (trimmedName.isEmpty) {
      emit(state.copyWith(errorCode: 'profile_name_required'));
      return;
    }
    if (trimmedName.length > _maxPersonNameLength) {
      emit(state.copyWith(errorCode: 'profile_name_too_long'));
      return;
    }
    if (trimmedBusinessName.length > _maxBusinessNameLength) {
      emit(state.copyWith(errorCode: 'profile_business_name_too_long'));
      return;
    }

    emit(state.copyWith(status: ProfileStatus.saving, clearError: true));

    final profile = UserProfile(
      personName: trimmedName,
      businessName: trimmedBusinessName.isEmpty ? null : trimmedBusinessName,
    );

    try {
      await _profileRepository.saveProfile(profile);
      emit(
        state.copyWith(
          status: ProfileStatus.ready,
          profile: profile,
          successTick: state.successTick + 1,
        ),
      );
    } on Exception {
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorCode: 'profile_save_failed',
        ),
      );
    }
  }

  /// Clear Error.
  void clearError() {
    emit(state.copyWith(clearError: true));
  }
}
