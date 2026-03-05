import 'package:flutter/material.dart';
import 'package:nubiqta/core/ui/atoms/app_metric_chip.dart';
import 'package:nubiqta/core/ui/atoms/app_status_chip.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/presentation/widgets/product_image_thumbnail.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the ProductTile type.
class ProductTile extends StatelessWidget {
  /// Creates a ProductTile.
  const ProductTile({
    required this.product,
    required this.onTap,
    required this.onDelete,
    required this.onIncrease,
    required this.onDecrease,
    super.key,
  });

  /// Stores product.
  final Product product;

  /// Stores on Tap.
  final VoidCallback onTap;

  /// Stores on Delete.
  final VoidCallback onDelete;

  /// Stores on Increase.
  final VoidCallback onIncrease;

  /// Stores on Decrease.
  final VoidCallback onDecrease;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12, left: 16, right: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductImageThumbnail(path: product.imagePath),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            height: 1.2,
                          ),
                        ),
                        if (product.isNegativeStock || product.isLowStock)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: AppStatusChip(
                              text: product.isNegativeStock
                                  ? l10n.stockNegativeLabel
                                  : l10n.stockLowLabel,
                              icon: product.isNegativeStock
                                  ? Icons.error_outline
                                  : Icons.warning_amber_outlined,
                              tone: AppStatusChipTone.error,
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    tooltip: l10n.productDelete,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Theme.of(
                      context,
                    ).colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
                ),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    AppMetricChip(
                      icon: Icons.layers_outlined,
                      label: l10n.productQuantityPrefix,
                      value: _displayValue(product.quantity),
                    ),
                    AppMetricChip(
                      icon: Icons.payments_outlined,
                      label: l10n.productCostPrefix,
                      value: _displayValue(product.costPrice),
                    ),
                    AppMetricChip(
                      icon: Icons.sell_outlined,
                      label: l10n.productSalePrefix,
                      value: _displayValue(product.salePrice),
                    ),
                    if (product.minimumStock != null)
                      AppMetricChip(
                        icon: Icons.flag_outlined,
                        label: l10n.productMinimumPrefix,
                        value: _displayValue(product.minimumStock!),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Tooltip(
                      message: l10n.stockDecrease,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF64748B), // slate-500
                        ),
                        onPressed: onDecrease,
                        icon: const Icon(Icons.remove),
                        label: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(l10n.stockDecrease),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Tooltip(
                      message: l10n.stockIncrease,
                      child: FilledButton.icon(
                        onPressed: onIncrease,
                        icon: const Icon(Icons.add),
                        label: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(l10n.stockIncrease),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _displayValue(double value) {
    final fixed = value.toStringAsFixed(3);
    return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
