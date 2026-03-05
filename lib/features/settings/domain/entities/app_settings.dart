import 'package:equatable/equatable.dart';

/// Defines the AppSettings type.
class AppSettings extends Equatable {
  /// Creates a AppSettings.
  const AppSettings({
    required this.localeCode,
    required this.onboardingCompleted,
  });

  /// App Settings.
  static const defaults = AppSettings(
    localeCode: 'es',
    onboardingCompleted: false,
  );

  /// Stores locale Code.
  final String localeCode;

  /// Stores onboarding Completed.
  final bool onboardingCompleted;

  /// Copy With.
  AppSettings copyWith({
    String? localeCode,
    bool? onboardingCompleted,
  }) {
    return AppSettings(
      localeCode: localeCode ?? this.localeCode,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    );
  }

  @override
  List<Object?> get props => [localeCode, onboardingCompleted];
}
