import 'package:flutter/material.dart';

/// Displays a reusable section card used across forms and dashboards.
class AppSectionCard extends StatelessWidget {
  /// Creates an [AppSectionCard].
  const AppSectionCard({
    required this.child,
    this.title,
    this.padding = const EdgeInsets.all(24),
    super.key,
  });

  /// Optional title displayed above the child content.
  final String? title;

  /// Content of the section.
  final Widget child;

  /// Internal padding for section content.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final titleText = title;

    return Card(
      child: Padding(
        padding: padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (titleText != null) ...[
              Text(
                titleText,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0F172A), // Slate 900
                ),
              ),
              const SizedBox(height: 16),
            ],
            child,
          ],
        ),
      ),
    );
  }
}
