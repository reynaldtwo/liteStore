import 'package:flutter/material.dart';

/// Displays a reusable empty state card with optional action.
class AppEmptyStateCard extends StatelessWidget {
  /// Creates an [AppEmptyStateCard].
  const AppEmptyStateCard({
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onActionTap,
    super.key,
  });

  /// Empty state icon.
  final IconData icon;

  /// Empty state message.
  final String message;

  /// Optional action label.
  final String? actionLabel;

  /// Optional action callback.
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final label = actionLabel;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9), // slate-100
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFE2E8F0),
                  width: 2,
                ), // slate-200
              ),
              child: Icon(
                icon,
                size: 48,
                color: const Color(0xFF94A3B8),
              ), // slate-400
            ),
            const SizedBox(height: 24),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: const Color(0xFF64748B), // slate-500
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
            if (label != null && onActionTap != null) ...[
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: onActionTap,
                icon: const Icon(Icons.add),
                label: Text(label),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
