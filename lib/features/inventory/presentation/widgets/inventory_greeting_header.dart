import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the InventoryGreetingHeader type.
class InventoryGreetingHeader extends StatelessWidget {
  /// Creates a InventoryGreetingHeader.
  const InventoryGreetingHeader({required this.personNameFuture, super.key});

  /// Stores person Name Future.
  final Future<String?> personNameFuture;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: personNameFuture,
      builder: (context, snapshot) {
        final l10n = context.l10n;
        final locale = Localizations.localeOf(context);
        final name = snapshot.data?.trim();
        final greeting = _baseGreeting(l10n, DateTime.now());
        final dateLabel = DateFormat.yMMMMEEEEd(locale.toLanguageTag()).format(
          DateTime.now(),
        );

        final message = (name == null || name.isEmpty)
            ? l10n.greetingNoName(greeting)
            : l10n.greetingWithName(greeting, name);

        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF0F172A),
                  Color(0xFF1E293B),
                ], // slate-900 to slate-800
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F172A).withValues(alpha: 0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                      ),
                    ),
                    child: const Icon(
                      Icons.wb_sunny_outlined,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          message,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.5,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          dateLabel,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: const Color(0xFF94A3B8), // slate-400
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _baseGreeting(AppLocalizations l10n, DateTime now) {
    final hour = now.hour;

    if (hour < 12) return l10n.greetingMorning;
    if (hour < 18) return l10n.greetingAfternoon;
    return l10n.greetingEvening;
  }
}
