part of 'onboarding_cubit.dart';

/// Defines the OnboardingState type.
class OnboardingState extends Equatable {
  /// Creates a OnboardingState.
  const OnboardingState({
    this.pageIndex = 0,
    this.selectedLocaleCode,
    this.saving = false,
  });

  /// Stores page Index.
  final int pageIndex;

  /// Stores selected Locale Code.
  final String? selectedLocaleCode;

  /// Stores saving.
  final bool saving;

  /// Copy With.
  OnboardingState copyWith({
    int? pageIndex,
    String? selectedLocaleCode,
    bool? saving,
  }) {
    return OnboardingState(
      pageIndex: pageIndex ?? this.pageIndex,
      selectedLocaleCode: selectedLocaleCode ?? this.selectedLocaleCode,
      saving: saving ?? this.saving,
    );
  }

  @override
  List<Object?> get props => [pageIndex, selectedLocaleCode, saving];
}
