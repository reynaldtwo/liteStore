import 'package:flutter/material.dart';

/// Displays a compact metric chip with icon and label/value pair.
class AppMetricChip extends StatelessWidget {
  /// Creates an [AppMetricChip].
  const AppMetricChip({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
  });

  /// Leading icon.
  final IconData icon;

  /// Metric label.
  final String label;

  /// Metric value.
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final primary = colorScheme.primary;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC), // slate-50
        border: Border.all(color: const Color(0xFFE2E8F0)), // slate-200
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: primary),
            const SizedBox(width: 6),
            Text(
              '$label: ',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: const Color(0xFF64748B), // slate-500
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              value,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: const Color(0xFF0F172A), // slate-900
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
