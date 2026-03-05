import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'onboarding_state.dart';

/// Defines the OnboardingCubit type.
class OnboardingCubit extends Cubit<OnboardingState> {
  /// Creates a OnboardingCubit.
  OnboardingCubit() : super(const OnboardingState());

  /// Set Selected Locale.
  void setSelectedLocale(String localeCode) {
    emit(state.copyWith(selectedLocaleCode: localeCode));
  }

  /// Set Page Index.
  void setPageIndex(int index) {
    emit(state.copyWith(pageIndex: index));
  }

  /// Next Page.
  void nextPage(int maxPageIndex) {
    if (state.pageIndex >= maxPageIndex) return;
    emit(state.copyWith(pageIndex: state.pageIndex + 1));
  }

  /// Previous Page.
  void previousPage() {
    if (state.pageIndex == 0) return;
    emit(state.copyWith(pageIndex: state.pageIndex - 1));
  }

  /// Set Saving.
  void setSaving({required bool saving}) {
    emit(state.copyWith(saving: saving));
  }
}
