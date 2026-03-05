import 'dart:io';

import 'package:flutter/material.dart';
import 'package:nubiqta/core/ui/atoms/app_section_card.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Renders the visual layout for the product form page.
class ProductFormView extends StatelessWidget {
  /// Creates a [ProductFormView].
  const ProductFormView({
    required this.title,
    required this.showDeleteAction,
    required this.deleteTooltip,
    required this.formKey,
    required this.nameController,
    required this.quantityController,
    required this.minimumStockController,
    required this.costPriceController,
    required this.salePriceController,
    required this.imagePath,
    required this.saving,
    required this.nameValidator,
    required this.quantityValidator,
    required this.minimumStockValidator,
    required this.costPriceValidator,
    required this.salePriceValidator,
    required this.onCameraTap,
    required this.onGalleryTap,
    required this.onRemoveImageTap,
    required this.onSaveTap,
    required this.onDeleteTap,
    super.key,
  });

  /// App bar title.
  final String title;

  /// Whether delete action is visible.
  final bool showDeleteAction;

  /// Delete button tooltip.
  final String deleteTooltip;

  /// Form key to validate and save fields.
  final GlobalKey<FormState> formKey;

  /// Product name controller.
  final TextEditingController nameController;

  /// Product quantity controller.
  final TextEditingController quantityController;

  /// Product minimum stock controller.
  final TextEditingController minimumStockController;

  /// Product cost price controller.
  final TextEditingController costPriceController;

  /// Product sale price controller.
  final TextEditingController salePriceController;

  /// Selected image path for preview.
  final String? imagePath;

  /// Indicates whether save/delete operations are running.
  final bool saving;

  /// Name field validator.
  final String? Function(String?) nameValidator;

  /// Quantity field validator.
  final String? Function(String?) quantityValidator;

  /// Minimum stock field validator.
  final String? Function(String?) minimumStockValidator;

  /// Cost field validator.
  final String? Function(String?) costPriceValidator;

  /// Sale field validator.
  final String? Function(String?) salePriceValidator;

  /// Callback for camera image selection.
  final VoidCallback? onCameraTap;

  /// Callback for gallery image selection.
  final VoidCallback? onGalleryTap;

  /// Callback to remove selected image.
  final VoidCallback? onRemoveImageTap;

  /// Callback for save action.
  final VoidCallback onSaveTap;

  /// Callback for delete action.
  final VoidCallback? onDeleteTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          if (showDeleteAction)
            IconButton(
              onPressed: onDeleteTap,
              icon: const Icon(Icons.delete_outline),
              tooltip: deleteTooltip,
            ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 100),
            children: [
              AppSectionCard(
                title: l10n.productSectionBasics,
                child: Column(
                  children: [
                    TextFormField(
                      controller: nameController,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: l10n.productNameLabel,
                      ),
                      validator: nameValidator,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: quantityController,
                      textInputAction: TextInputAction.next,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.productQuantityLabel,
                      ),
                      validator: quantityValidator,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              AppSectionCard(
                title: l10n.productSectionPricing,
                child: Column(
                  children: [
                    TextFormField(
                      controller: costPriceController,
                      textInputAction: TextInputAction.next,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.productCostPriceLabel,
                      ),
                      validator: costPriceValidator,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: salePriceController,
                      textInputAction: TextInputAction.next,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.productSalePriceLabel,
                      ),
                      validator: salePriceValidator,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: minimumStockController,
                      textInputAction: TextInputAction.done,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        labelText: l10n.productMinimumStockLabel,
                      ),
                      validator: minimumStockValidator,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              AppSectionCard(
                title: l10n.productSectionImage,
                child: ProductImageSection(
                  imagePath: imagePath,
                  onCameraTap: onCameraTap,
                  onGalleryTap: onGalleryTap,
                  onRemoveTap: onRemoveImageTap,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: FilledButton(
          key: const Key('productFormSaveButton'),
          onPressed: saving ? null : onSaveTap,
          child: saving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(context.l10n.actionSave),
        ),
      ),
    );
  }
}

/// Image section for camera/gallery selection and preview.
class ProductImageSection extends StatelessWidget {
  /// Creates a [ProductImageSection].
  const ProductImageSection({
    required this.imagePath,
    required this.onCameraTap,
    required this.onGalleryTap,
    required this.onRemoveTap,
    super.key,
  });

  /// Selected image path.
  final String? imagePath;

  /// Camera callback.
  final VoidCallback? onCameraTap;

  /// Gallery callback.
  final VoidCallback? onGalleryTap;

  /// Remove callback.
  final VoidCallback? onRemoveTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ImagePreview(imagePath: imagePath),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: onCameraTap,
              icon: const Icon(Icons.photo_camera_outlined),
              label: Text(l10n.productImageCamera),
            ),
            OutlinedButton.icon(
              onPressed: onGalleryTap,
              icon: const Icon(Icons.photo_library_outlined),
              label: Text(l10n.productImageGallery),
            ),
            if (imagePath != null && imagePath!.isNotEmpty)
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFDC2626), // red-600
                  side: const BorderSide(color: Color(0xFFFECACA)), // red-200
                ),
                onPressed: onRemoveTap,
                icon: const Icon(Icons.delete_outline),
                label: Text(l10n.productImageRemove),
              ),
          ],
        ),
      ],
    );
  }
}

class _ImagePreview extends StatelessWidget {
  const _ImagePreview({required this.imagePath});

  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final path = imagePath;

    if (path == null || path.isEmpty) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC), // slate-50
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)), // slate-200
        ),
        child: SizedBox(
          height: 180,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.image_outlined,
                size: 48,
                color: Color(0xFF94A3B8),
              ), // slate-400
              const SizedBox(height: 12),
              Text(
                l10n.productImageEmpty,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF64748B), // slate-500
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 200,
        width: double.infinity,
        child: Image.file(
          File(path),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
              child: Center(
                child: Text(l10n.productImageEmpty),
              ),
            );
          },
        ),
      ),
    );
  }
}
