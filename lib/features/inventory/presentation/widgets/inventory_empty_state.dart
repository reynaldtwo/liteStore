import 'package:flutter/material.dart';
import 'package:nubiqta/core/ui/atoms/app_empty_state_card.dart';

/// Empty state wrapper tailored for inventory screen list body.
class InventoryEmptyState extends StatelessWidget {
  /// Creates an [InventoryEmptyState].
  const InventoryEmptyState({
    required this.icon,
    required this.message,
    required this.actionLabel,
    required this.onActionTap,
    super.key,
  });

  /// Icon shown in state.
  final IconData icon;

  /// Message shown in state.
  final String message;

  /// CTA label.
  final String actionLabel;

  /// CTA callback.
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(28, 40, 28, 24),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        AppEmptyStateCard(
          icon: icon,
          message: message,
          actionLabel: actionLabel,
          onActionTap: onActionTap,
        ),
      ],
    );
  }
}
