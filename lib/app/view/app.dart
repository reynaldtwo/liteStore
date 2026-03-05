import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nubiqta/core/di/injection.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/core/startup/startup_cubit.dart';
import 'package:nubiqta/features/home/presentation/pages/home_shell_page.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:nubiqta/features/profile/domain/repositories/i_profile_repository.dart';
import 'package:nubiqta/features/reports/domain/repositories/i_reports_repository.dart';
import 'package:nubiqta/features/settings/domain/repositories/i_settings_repository.dart';
import 'package:nubiqta/features/settings/presentation/cubit/locale_cubit.dart';
import 'package:nubiqta/l10n/l10n.dart';

const _nubiqtaSeedColor = Color(0xFF4F46E5); // Modern Indigo 600

/// Defines the App type.
class App extends StatelessWidget {
  /// Creates a App.
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final injection = Injection();

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ISettingsRepository>.value(
          value: injection.settingsRepository,
        ),
        RepositoryProvider<IProfileRepository>.value(
          value: injection.profileRepository,
        ),
        RepositoryProvider<IInventoryRepository>.value(
          value: injection.inventoryRepository,
        ),
        RepositoryProvider<IReportsRepository>.value(
          value: injection.reportsRepository,
        ),
        RepositoryProvider<IHapticService>.value(
          value: injection.hapticService,
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) {
              final cubit = LocaleCubit(
                settingsRepository: context.read<ISettingsRepository>(),
              );
              unawaited(cubit.load());
              return cubit;
            },
          ),
          BlocProvider(
            create: (context) {
              final cubit = StartupCubit(
                settingsRepository: context.read<ISettingsRepository>(),
              );
              unawaited(cubit.initialize());
              return cubit;
            },
          ),
        ],
        child: BlocBuilder<LocaleCubit, LocaleState>(
          builder: (context, localeState) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: _buildTheme(),
              locale: localeState.locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: const _AppHome(),
            );
          },
        ),
      ),
    );
  }
}

ThemeData _buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorSchemeSeed: _nubiqtaSeedColor,
    brightness: Brightness.light,
  );

  final colorScheme = base.colorScheme;
  final textTheme = GoogleFonts.plusJakartaSansTextTheme(base.textTheme);

  return base.copyWith(
    textTheme: textTheme,
    scaffoldBackgroundColor: const Color(0xFFF8FAFC), // slate-50
    appBarTheme: base.appBarTheme.copyWith(
      centerTitle: false,
      scrolledUnderElevation: 0,
      backgroundColor: const Color(0xFFF8FAFC),
      foregroundColor: colorScheme.onSurface,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      ),
    ),
    navigationBarTheme: base.navigationBarTheme.copyWith(
      elevation: 0,
      backgroundColor: Colors.white,
      indicatorShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      indicatorColor: colorScheme.primaryContainer.withValues(alpha: 0.5),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return textTheme.labelMedium?.copyWith(
          fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
          color: selected ? colorScheme.primary : const Color(0xFF64748B),
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final selected = states.contains(WidgetState.selected);
        return IconThemeData(
          color: selected ? colorScheme.primary : const Color(0xFF64748B),
        );
      }),
    ),
    cardTheme: base.cardTheme.copyWith(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: Color(0xFFE2E8F0)), // slate-200
      ),
    ),
    floatingActionButtonTheme: base.floatingActionButtonTheme.copyWith(
      elevation: 4,
      focusElevation: 4,
      hoverElevation: 8,
      highlightElevation: 2,
      backgroundColor: _nubiqtaSeedColor,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    listTileTheme: base.listTileTheme.copyWith(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      iconColor: colorScheme.onSurfaceVariant,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    ),
    inputDecorationTheme: base.inputDecorationTheme.copyWith(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _nubiqtaSeedColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorScheme.error),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      labelStyle: textTheme.bodyLarge?.copyWith(
        color: colorScheme.onSurfaceVariant,
      ),
      hintStyle: textTheme.bodyLarge?.copyWith(
        color: const Color(0xFF94A3B8),
      ), // slate-400
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: _nubiqtaSeedColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        elevation: 0,
        backgroundColor: _nubiqtaSeedColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: colorScheme.onSurface,
        side: const BorderSide(color: Color(0xFFE2E8F0)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
    ),
    snackBarTheme: base.snackBarTheme.copyWith(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      backgroundColor: const Color(0xFF0F172A), // slate-900
      contentTextStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
      dismissDirection: DismissDirection.horizontal,
      showCloseIcon: true,
      closeIconColor: Colors.white70,
    ),
    chipTheme: base.chipTheme.copyWith(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      side: const BorderSide(color: Color(0xFFE2E8F0)),
      backgroundColor: Colors.white,
      labelStyle: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w500),
    ),
    dividerTheme: base.dividerTheme.copyWith(
      color: const Color(0xFFF1F5F9), // slate-100
      thickness: 1,
      space: 1,
    ),
  );
}

class _AppHome extends StatelessWidget {
  const _AppHome();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StartupCubit, StartupState>(
      builder: (context, state) {
        switch (state.status) {
          case StartupStatus.loading:
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          case StartupStatus.needsOnboarding:
            return OnboardingPage(
              onCompleted: () {
                return context.read<StartupCubit>().completeOnboarding();
              },
            );
          case StartupStatus.ready:
            return const HomeShellPage();
        }
      },
    );
  }
}
