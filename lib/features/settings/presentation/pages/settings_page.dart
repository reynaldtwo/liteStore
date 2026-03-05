import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/core/feedback/ui_feedback.dart';
import 'package:nubiqta/core/ui/atoms/app_section_card.dart';
import 'package:nubiqta/features/profile/presentation/pages/profile_page.dart';
import 'package:nubiqta/features/settings/presentation/cubit/locale_cubit.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the SettingsPage type.
class SettingsPage extends StatefulWidget {
  /// Creates a SettingsPage.
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _changingLanguage = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
        children: [
          const _SettingsBrandCard(),
          const SizedBox(height: 10),
          AppSectionCard(
            title: l10n.settingsLanguageTitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.settingsLanguageSubtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF64748B), // slate-500
                  ),
                ),
                const SizedBox(height: 16),
                BlocBuilder<LocaleCubit, LocaleState>(
                  builder: (context, state) {
                    return SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<String>(
                        showSelectedIcon: false,
                        segments: [
                          ButtonSegment<String>(
                            value: 'es',
                            label: Text(l10n.languageSpanish),
                          ),
                          ButtonSegment<String>(
                            value: 'en',
                            label: Text(l10n.languageEnglish),
                          ),
                        ],
                        selected: {state.locale.languageCode},
                        onSelectionChanged: _changingLanguage
                            ? null
                            : (selection) {
                                final value = selection.first;
                                unawaited(_changeLanguage(value));
                              },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 8,
              ),
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Color(0xFFF1F5F9), // slate-100
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_outline,
                  color: Color(0xFF0F172A),
                ), // slate-900
              ),
              title: Text(
                l10n.settingsProfileTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                l10n.settingsProfileSubtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF64748B), // slate-500
                ),
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: Color(0xFF94A3B8),
              ), // slate-400
              onTap: () {
                unawaited(
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const ProfilePage(),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _changeLanguage(String localeCode) async {
    setState(() => _changingLanguage = true);

    try {
      await context.read<LocaleCubit>().setLocaleCode(localeCode);

      if (!mounted) return;
      showAppSnackBar(
        context,
        message: context.l10n.feedbackLanguageChanged,
      );
      await context.read<IHapticService>().selection();
    } on Exception {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: context.l10n.errorGeneric,
        style: AppFeedbackStyle.error,
      );
      await context.read<IHapticService>().error();
    } finally {
      if (mounted) {
        setState(() => _changingLanguage = false);
      }
    }
  }
}

class _SettingsBrandCard extends StatelessWidget {
  const _SettingsBrandCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC), // slate-50
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2E8F0)), // slate-200
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A).withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/logo.png',
                width: 64,
                height: 64,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.settingsBrandTitle,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.settingsBrandSubtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF64748B), // slate-500
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
