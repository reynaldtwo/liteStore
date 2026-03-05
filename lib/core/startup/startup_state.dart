part of 'startup_cubit.dart';

/// Represents StartupStatus values.
enum StartupStatus {
  /// loading.
  loading,

  /// needs Onboarding.
  needsOnboarding,

  /// ready.
  ready,
}

/// Defines the StartupState type.
class StartupState extends Equatable {
  /// Creates a StartupState.
  const StartupState({required this.status});

  /// Stores status.
  final StartupStatus status;

  @override
  List<Object?> get props => [status];
}
