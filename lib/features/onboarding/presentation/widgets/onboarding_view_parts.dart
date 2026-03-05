import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Displays the onboarding progress bars for each step.
class OnboardingProgress extends StatelessWidget {
  /// Creates an [OnboardingProgress].
  const OnboardingProgress({
    required this.currentStep,
    required this.totalSteps,
    super.key,
  });

  /// Zero-based index of the current step.
  final int currentStep;

  /// Total number of onboarding steps.
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: List.generate(
        totalSteps,
        (index) {
          final selected = index <= currentStep;
          return Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: EdgeInsets.only(right: index == totalSteps - 1 ? 0 : 8),
              height: 6,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(999),
                color: selected
                    ? colorScheme.primary
                    : colorScheme.surfaceContainerHighest,
              ),
            ),
          );
        },
      ),
    );
  }
}

/// First step of onboarding where the user selects app locale.
class OnboardingLanguageStep extends StatelessWidget {
  /// Creates an [OnboardingLanguageStep].
  const OnboardingLanguageStep({
    required this.selectedLocaleCode,
    required this.onSelected,
    super.key,
  });

  /// Selected locale code (`es` or `en`).
  final String? selectedLocaleCode;

  /// Callback called when a locale option is selected.
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return OnboardingStepCard(
      svgAsset: 'assets/onboarding/language.svg',
      title: l10n.onboardingWelcomeTitle,
      description: l10n.onboardingWelcomeBody,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.onboardingLanguageLabel,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 12),
          _LanguageOption(
            title: l10n.languageSpanish,
            selected: selectedLocaleCode == 'es',
            onTap: () => onSelected('es'),
          ),
          const SizedBox(height: 8),
          _LanguageOption(
            title: l10n.languageEnglish,
            selected: selectedLocaleCode == 'en',
            onTap: () => onSelected('en'),
          ),
        ],
      ),
    );
  }
}

/// Reusable informational step used in onboarding flow.
class OnboardingInfoStep extends StatelessWidget {
  /// Creates an [OnboardingInfoStep].
  const OnboardingInfoStep({
    required this.title,
    required this.description,
    required this.svgAsset,
    super.key,
  });

  /// Step title.
  final String title;

  /// Step description.
  final String description;

  /// Step SVG asset.
  final String svgAsset;

  @override
  Widget build(BuildContext context) {
    return OnboardingStepCard(
      svgAsset: svgAsset,
      title: title,
      description: description,
    );
  }
}

/// Reusable card used by onboarding steps.
class OnboardingStepCard extends StatelessWidget {
  /// Creates an [OnboardingStepCard].
  const OnboardingStepCard({
    required this.svgAsset,
    required this.title,
    required this.description,
    this.child,
    super.key,
  });

  /// SVG asset path for the step.
  final String svgAsset;

  /// Step title.
  final String title;

  /// Step description.
  final String description;

  /// Optional extra content.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child:
                        SvgPicture.asset(
                              svgAsset,
                              height: 180,
                            )
                            .animate(onPlay: (c) => c.repeat(reverse: true))
                            .moveY(
                              begin: -8,
                              end: 8,
                              duration: 2.seconds,
                              curve: Curves.easeInOut,
                            )
                            .scale(
                              begin: const Offset(0.96, 0.96),
                              end: const Offset(1.04, 1.04),
                              duration: 2.seconds,
                              curve: Curves.easeInOut,
                            ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                    )
                    .animate()
                    .fade(duration: 500.ms, delay: 100.ms)
                    .slideY(
                      begin: 0.2,
                      end: 0,
                      duration: 500.ms,
                      curve: Curves.easeOutQuad,
                    ),
                const SizedBox(height: 12),
                Text(
                      description,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    )
                    .animate()
                    .fade(duration: 500.ms, delay: 200.ms)
                    .slideY(
                      begin: 0.2,
                      end: 0,
                      duration: 500.ms,
                      curve: Curves.easeOutQuad,
                    ),
                if (child != null) ...[
                  const SizedBox(height: 20),
                  child!
                      .animate()
                      .fade(duration: 500.ms, delay: 300.ms)
                      .slideY(
                        begin: 0.2,
                        end: 0,
                        duration: 500.ms,
                        curve: Curves.easeOutQuad,
                      ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      color: selected
          ? colorScheme.secondaryContainer
          : colorScheme.surfaceContainerLow,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off_outlined,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
