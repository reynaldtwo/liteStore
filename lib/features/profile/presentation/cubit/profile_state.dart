part of 'profile_cubit.dart';

/// Represents ProfileStatus values.
enum ProfileStatus {
  /// initial.
  initial,

  /// loading.
  loading,

  /// ready.
  ready,

  /// saving.
  saving,

  /// failure.
  failure,
}

/// Defines the ProfileState type.
class ProfileState extends Equatable {
  /// Creates a ProfileState.
  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile = UserProfile.empty,
    this.errorCode,
    this.successTick = 0,
  });

  /// Stores status.
  final ProfileStatus status;

  /// Stores profile.
  final UserProfile profile;

  /// Stores error Code.
  final String? errorCode;

  /// Stores success Tick.
  final int successTick;

  /// Copy With.
  ProfileState copyWith({
    ProfileStatus? status,
    UserProfile? profile,
    String? errorCode,
    int? successTick,
    bool clearError = false,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      errorCode: clearError ? null : (errorCode ?? this.errorCode),
      successTick: successTick ?? this.successTick,
    );
  }

  @override
  List<Object?> get props => [status, profile, errorCode, successTick];
}
