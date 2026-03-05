import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/core/feedback/ui_feedback.dart';
import 'package:nubiqta/core/ui/atoms/app_empty_state_card.dart';
import 'package:nubiqta/core/ui/atoms/app_metric_chip.dart';
import 'package:nubiqta/core/ui/atoms/app_section_card.dart';
import 'package:nubiqta/core/ui/atoms/app_status_chip.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/presentation/pages/report_pdf_preview_page.dart';
import 'package:nubiqta/features/reports/presentation/utils/report_snapshot_decoder.dart';
import 'package:nubiqta/features/reports/presentation/utils/reports_pdf_builder.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Displays a saved report snapshot in read-only mode.
class ReportSavedDetailPage extends StatefulWidget {
  /// Creates a [ReportSavedDetailPage].
  const ReportSavedDetailPage({required this.report, super.key});

  /// Selected report row.
  final ReportRecord report;

  @override
  State<ReportSavedDetailPage> createState() => _ReportSavedDetailPageState();
}

class _ReportSavedDetailPageState extends State<ReportSavedDetailPage> {
  bool _exporting = false;

  @override
  Widget build(BuildContext context) {
    final items = decodeReportSnapshot(widget.report.productsSnapshot);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.reportsSavedDetailTitle),
        actions: [
          IconButton(
            onPressed: _exporting ? null : () => unawaited(_exportPdf()),
            tooltip: context.l10n.reportsExportTooltip,
            icon: _exporting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.picture_as_pdf_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
        children: [
          _ReportHeader(report: widget.report),
          const SizedBox(height: 10),
          if (items.isEmpty)
            AppEmptyStateCard(
              icon: Icons.visibility_off_outlined,
              message: context.l10n.reportsSavedDetailEmpty,
            )
          else
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _SnapshotProductCard(item: item),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _exportPdf() async {
    if (_exporting) return;
    setState(() => _exporting = true);

    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final haptic = context.read<IHapticService>();

    try {
      final bytes = await buildSavedReportPdf(
        l10n: l10n,
        locale: locale,
        report: widget.report,
      );
      if (!mounted) return;

      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => ReportPdfPreviewPage(bytes: bytes),
        ),
      );
      if (!mounted) return;

      showAppSnackBar(
        context,
        message: l10n.reportsExportSuccess,
        style: AppFeedbackStyle.success,
      );
      await haptic.success();
    } on Exception {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: l10n.errorGeneric,
        style: AppFeedbackStyle.error,
      );
      await haptic.error();
    } finally {
      if (mounted) {
        setState(() => _exporting = false);
      }
    }
  }
}

class _ReportHeader extends StatelessWidget {
  const _ReportHeader({required this.report});

  final ReportRecord report;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final formatter = DateFormat.yMd(locale.toLanguageTag()).add_jm();
    final l10n = context.l10n;

    return AppSectionCard(
      title: l10n.reportsSummaryTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l10n.reportsGeneratedAtLabel}: '
            '${formatter.format(report.generatedAt)}',
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AppMetricChip(
                icon: Icons.inventory_2_outlined,
                label: l10n.reportsTotalProductsLabel,
                value: report.totalProducts.toString(),
              ),
              AppMetricChip(
                icon: Icons.layers_outlined,
                label: l10n.reportsTotalQuantityLabel,
                value: _displayValue(report.totalQuantity),
              ),
              AppMetricChip(
                icon: Icons.payments_outlined,
                label: l10n.reportsTotalCostLabel,
                value: _displayValue(report.totalCost),
              ),
              AppMetricChip(
                icon: Icons.sell_outlined,
                label: l10n.reportsTotalSaleLabel,
                value: _displayValue(report.totalSale),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SnapshotProductCard extends StatelessWidget {
  const _SnapshotProductCard({required this.item});

  final ReportSnapshotItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.name,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AppMetricChip(
                icon: Icons.layers_outlined,
                label: l10n.productQuantityPrefix,
                value: _displayValue(item.quantity),
              ),
              AppMetricChip(
                icon: Icons.payments_outlined,
                label: l10n.productCostPrefix,
                value: _displayValue(item.costPrice),
              ),
              AppMetricChip(
                icon: Icons.sell_outlined,
                label: l10n.productSalePrefix,
                value: _displayValue(item.salePrice),
              ),
              if (item.minimumStock != null)
                AppMetricChip(
                  icon: Icons.flag_outlined,
                  label: l10n.productMinimumPrefix,
                  value: _displayValue(item.minimumStock!),
                ),
              if (item.isNegativeStock)
                AppStatusChip(
                  icon: Icons.error_outline,
                  text: l10n.stockNegativeLabel,
                  tone: AppStatusChipTone.error,
                )
              else if (item.isLowStock)
                AppStatusChip(
                  icon: Icons.warning_amber_outlined,
                  text: l10n.stockLowLabel,
                  tone: AppStatusChipTone.error,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

String _displayValue(double value) {
  final fixed = value.toStringAsFixed(3);
  return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
}
