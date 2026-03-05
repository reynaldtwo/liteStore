import 'dart:io';

import 'package:flutter/material.dart';

/// Displays a thumbnail preview for a product image.
class ProductImageThumbnail extends StatelessWidget {
  /// Creates a [ProductImageThumbnail].
  const ProductImageThumbnail({required this.path, super.key});

  /// Local path to image file.
  final String? path;

  @override
  Widget build(BuildContext context) {
    final imagePath = path;
    if (imagePath == null || imagePath.isEmpty) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9), // slate-100
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)), // slate-200
        ),
        child: const SizedBox(
          width: 64,
          height: 64,
          child: Icon(
            Icons.inventory_2_outlined,
            color: Color(0xFF94A3B8),
          ), // slate-400
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: 62,
        height: 62,
        child: Image.file(
          File(imagePath),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return ColoredBox(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              child: const Center(
                child: Icon(Icons.broken_image_outlined),
              ),
            );
          },
        ),
      ),
    );
  }
}
