import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubiqta/features/settings/domain/repositories/i_settings_repository.dart';

/// Defines the LocaleState type.
class LocaleState extends Equatable {
  /// Creates a LocaleState.
  const LocaleState({required this.locale});

  /// Stores locale.
  final Locale locale;

  @override
  List<Object?> get props => [locale];
}

/// Defines the LocaleCubit type.
class LocaleCubit extends Cubit<LocaleState> {
  /// Creates a LocaleCubit.
  LocaleCubit({required ISettingsRepository settingsRepository})
    : _settingsRepository = settingsRepository,
      super(const LocaleState(locale: Locale('es')));

  final ISettingsRepository _settingsRepository;

  /// Load.
  Future<void> load() async {
    final settings = await _settingsRepository.getSettings();
    emit(LocaleState(locale: Locale(settings.localeCode)));
  }

  /// Set Locale Code.
  Future<void> setLocaleCode(String localeCode) async {
    await _settingsRepository.setLocaleCode(localeCode);
    emit(LocaleState(locale: Locale(localeCode)));
  }
}
