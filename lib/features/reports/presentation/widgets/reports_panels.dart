import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nubiqta/core/ui/atoms/app_metric_chip.dart';
import 'package:nubiqta/core/ui/atoms/app_section_card.dart';
import 'package:nubiqta/core/ui/atoms/app_status_chip.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Renders aggregated metrics for the current report scope.
class ReportsSummaryPanel extends StatelessWidget {
  /// Creates a [ReportsSummaryPanel].
  const ReportsSummaryPanel({required this.products, super.key});

  /// Products currently included in the report view.
  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final totalQuantity = products.fold<double>(
      0,
      (sum, item) => sum + item.quantity,
    );
    final totalCost = products.fold<double>(
      0,
      (sum, item) => sum + item.costPrice,
    );
    final totalSale = products.fold<double>(
      0,
      (sum, item) => sum + item.salePrice,
    );

    return AppSectionCard(
      title: l10n.reportsSummaryTitle,
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          AppMetricChip(
            icon: Icons.inventory_2_outlined,
            label: l10n.reportsTotalProductsLabel,
            value: products.length.toString(),
          ),
          AppMetricChip(
            icon: Icons.layers_outlined,
            label: l10n.reportsTotalQuantityLabel,
            value: _displayValue(totalQuantity),
          ),
          AppMetricChip(
            icon: Icons.payments_outlined,
            label: l10n.reportsTotalCostLabel,
            value: _displayValue(totalCost),
          ),
          AppMetricChip(
            icon: Icons.sell_outlined,
            label: l10n.reportsTotalSaleLabel,
            value: _displayValue(totalSale),
          ),
        ],
      ),
    );
  }

  String _displayValue(double value) {
    final fixed = value.toStringAsFixed(3);
    return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
  }
}

/// Renders a compact panel with the latest saved reports.
class ReportsSavedHistoryPanel extends StatelessWidget {
  /// Creates a [ReportsSavedHistoryPanel].
  const ReportsSavedHistoryPanel({
    required this.savedReports,
    required this.onReportTap,
    this.onReportExport,
    super.key,
  });

  /// Saved report records ordered by date desc.
  final List<ReportRecord> savedReports;

  /// Callback to open a selected report.
  final ValueChanged<ReportRecord> onReportTap;

  /// Optional callback to export a selected report to PDF.
  final ValueChanged<ReportRecord>? onReportExport;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final formatter = DateFormat.yMd(locale.toLanguageTag()).add_jm();

    return AppSectionCard(
      title: l10n.reportsSavedHistoryTitle,
      child: savedReports.isEmpty
          ? Text(l10n.reportsSavedHistoryEmpty)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.reportsSavedOpenHint),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: savedReports
                      .take(8)
                      .map(
                        (report) => InputChip(
                          avatar: const Icon(
                            Icons.visibility_outlined,
                            size: 16,
                          ),
                          label: Text(
                            '${formatter.format(report.generatedAt)}'
                            ' · ${report.totalProducts}',
                          ),
                          onPressed: () => onReportTap(report),
                          onDeleted: onReportExport == null
                              ? null
                              : () => onReportExport?.call(report),
                          deleteIcon: const Icon(
                            Icons.picture_as_pdf_outlined,
                            size: 16,
                          ),
                          deleteButtonTooltipMessage:
                              context.l10n.reportsExportTooltip,
                        ),
                      )
                      .toList(growable: false),
                ),
              ],
            ),
    );
  }
}

/// Renders a read-only hint panel for the reports list.
class ReportReadOnlyBanner extends StatelessWidget {
  /// Creates a [ReportReadOnlyBanner].
  const ReportReadOnlyBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF), // blue-50
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBFDBFE)), // blue-200
      ),
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFDBEAFE)), // blue-100
              ),
              child: const Icon(
                Icons.lock_outline,
                color: Color(0xFF2563EB),
                size: 20,
              ), // blue-600
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                context.l10n.reportsReadOnlyHint,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF1E3A8A), // blue-900
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Renders a single product card inside the reports page.
class ReportProductCard extends StatelessWidget {
  /// Creates a [ReportProductCard].
  const ReportProductCard({
    required this.product,
    required this.onDelete,
    super.key,
  });

  /// Product rendered in read-only report mode.
  final Product product;

  /// Called when the user confirms deletion from report list.
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Card(
      child: ListTile(
        title: Text(
          product.name,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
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
              if (product.isNegativeStock)
                AppStatusChip(
                  icon: Icons.error_outline,
                  text: l10n.stockNegativeLabel,
                  tone: AppStatusChipTone.error,
                )
              else if (product.isLowStock)
                AppStatusChip(
                  icon: Icons.warning_amber_outlined,
                  text: l10n.stockLowLabel,
                  tone: AppStatusChipTone.error,
                ),
            ],
          ),
        ),
        trailing: IconButton(
          tooltip: l10n.productDelete,
          onPressed: onDelete,
          icon: const Icon(Icons.delete_outline),
        ),
      ),
    );
  }

  String _displayValue(double value) {
    final fixed = value.toStringAsFixed(3);
    return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
