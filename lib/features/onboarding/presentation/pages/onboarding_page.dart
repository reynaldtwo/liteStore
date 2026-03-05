import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubiqta/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:nubiqta/features/onboarding/presentation/widgets/onboarding_view_parts.dart';
import 'package:nubiqta/features/settings/presentation/cubit/locale_cubit.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the OnboardingPage type.
class OnboardingPage extends StatefulWidget {
  /// Creates a OnboardingPage.
  const OnboardingPage({required this.onCompleted, super.key});

  /// Function.
  final Future<void> Function() onCompleted;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const _totalSteps = 3;

  final _pageController = PageController();
  late final OnboardingCubit _onboardingCubit;

  @override
  void initState() {
    super.initState();
    _onboardingCubit = OnboardingCubit();
  }

  @override
  void dispose() {
    _pageController.dispose();
    unawaited(_onboardingCubit.close());
    super.dispose();
  }

  Future<void> _syncPage(int pageIndex) async {
    await _pageController.animateToPage(
      pageIndex,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeInOutCubic,
    );
  }

  Future<void> _complete() async {
    if (_onboardingCubit.state.saving) return;

    _onboardingCubit.setSaving(saving: true);
    final selectedLocaleCode = _onboardingCubit.state.selectedLocaleCode;

    try {
      if (selectedLocaleCode != null) {
        await context.read<LocaleCubit>().setLocaleCode(selectedLocaleCode);
      }
      await widget.onCompleted();
    } finally {
      if (mounted) {
        _onboardingCubit.setSaving(saving: false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _onboardingCubit,
      child: BlocConsumer<OnboardingCubit, OnboardingState>(
        listenWhen: (previous, current) =>
            previous.pageIndex != current.pageIndex,
        listener: (context, state) {
          unawaited(_syncPage(state.pageIndex));
        },
        builder: (context, state) {
          final l10n = context.l10n;
          final pageIndex = state.pageIndex;
          final isFirstPage = pageIndex == 0;
          final isLastPage = pageIndex == _totalSteps - 1;
          final nextEnabled = !isFirstPage || state.selectedLocaleCode != null;

          return Scaffold(
            appBar: AppBar(
              actions: [
                TextButton(
                  onPressed: state.saving ? null : _complete,
                  child: Text(l10n.onboardingSkip),
                ),
              ],
            ),
            body: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                    child: OnboardingProgress(
                      currentStep: pageIndex,
                      totalSteps: _totalSteps,
                    ),
                  ),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        OnboardingLanguageStep(
                          selectedLocaleCode: state.selectedLocaleCode,
                          onSelected: (value) {
                            context.read<OnboardingCubit>().setSelectedLocale(
                              value,
                            );
                          },
                        ),
                        OnboardingInfoStep(
                          title: l10n.onboardingOfflineTitle,
                          description: l10n.onboardingOfflineBody,
                          svgAsset: 'assets/onboarding/offline.svg',
                        ),
                        OnboardingInfoStep(
                          title: l10n.onboardingInventoryTitle,
                          description: l10n.onboardingInventoryBody,
                          svgAsset: 'assets/onboarding/inventory.svg',
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: isFirstPage || state.saving
                                ? null
                                : () {
                                    context
                                        .read<OnboardingCubit>()
                                        .previousPage();
                                  },
                            icon: const Icon(Icons.arrow_back),
                            label: Text(l10n.onboardingBack),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: !nextEnabled || state.saving
                                ? null
                                : () {
                                    if (isLastPage) {
                                      unawaited(_complete());
                                      return;
                                    }
                                    context.read<OnboardingCubit>().nextPage(
                                      _totalSteps - 1,
                                    );
                                  },
                            child: Text(
                              isLastPage
                                  ? l10n.onboardingFinish
                                  : l10n.onboardingNext,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
