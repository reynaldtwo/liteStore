import 'package:flutter/material.dart';

/// Search field used in inventory list filtering.
class InventorySearchField extends StatelessWidget {
  /// Creates an [InventorySearchField].
  const InventorySearchField({
    required this.controller,
    required this.hintText,
    required this.onChanged,
    required this.onClear,
    super.key,
  });

  /// Search controller.
  final TextEditingController controller;

  /// Hint text for input.
  final String hintText;

  /// Triggered when text changes.
  final ValueChanged<String> onChanged;

  /// Triggered when clear button is tapped.
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hintText,
              prefixIcon: const Icon(
                Icons.search,
                color: Color(0xFF94A3B8),
              ), // slate-400
              suffixIcon: value.text.isEmpty
                  ? null
                  : IconButton(
                      onPressed: onClear,
                      icon: const Icon(Icons.close, color: Color(0xFF94A3B8)),
                    ),
            ),
          ),
        );
      },
    );
  }
}
