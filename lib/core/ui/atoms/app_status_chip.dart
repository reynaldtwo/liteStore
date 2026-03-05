import 'package:flutter/material.dart';

/// Semantic tone used by [AppStatusChip].
enum AppStatusChipTone {
  /// Informational chip tone.
  info,

  /// Error chip tone.
  error,
}

/// Displays a semantic status chip for warnings/errors.
class AppStatusChip extends StatelessWidget {
  /// Creates an [AppStatusChip].
  const AppStatusChip({
    required this.text,
    required this.icon,
    this.tone = AppStatusChipTone.info,
    super.key,
  });

  /// Text displayed inside the chip.
  final String text;

  /// Leading icon.
  final IconData icon;

  /// Visual tone of the chip.
  final AppStatusChipTone tone;

  @override
  Widget build(BuildContext context) {
    final (backgroundColor, foregroundColor, borderColor) = switch (tone) {
      AppStatusChipTone.info => (
        const Color(0xFFEFF6FF), // blue-50
        const Color(0xFF2563EB), // blue-600
        const Color(0xFFBFDBFE), // blue-200
      ),
      AppStatusChipTone.error => (
        const Color(0xFFFEF2F2), // red-50
        const Color(0xFFDC2626), // red-600
        const Color(0xFFFECACA), // red-200
      ),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: foregroundColor),
            const SizedBox(width: 6),
            Text(
              text,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: foregroundColor,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
