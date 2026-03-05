import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubiqta/core/feedback/haptic_service.dart';
import 'package:nubiqta/core/feedback/ui_feedback.dart';
import 'package:nubiqta/core/ui/atoms/app_empty_state_card.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/inventory/domain/errors/inventory_exception.dart';
import 'package:nubiqta/features/inventory/domain/repositories/i_inventory_repository.dart';
import 'package:nubiqta/features/inventory/presentation/utils/inventory_error_localizer.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/domain/repositories/i_reports_repository.dart';
import 'package:nubiqta/features/reports/presentation/pages/report_pdf_preview_page.dart';
import 'package:nubiqta/features/reports/presentation/pages/report_saved_detail_page.dart';
import 'package:nubiqta/features/reports/presentation/pages/reports_stats_page.dart';
import 'package:nubiqta/features/reports/presentation/utils/reports_pdf_builder.dart';
import 'package:nubiqta/features/reports/presentation/widgets/reports_panels.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the ReportsPage type.
class ReportsPage extends StatefulWidget {
  /// Creates a ReportsPage.
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  bool _loading = true;
  bool _exporting = false;
  List<Product> _items = const [];
  List<ReportRecord> _savedReports = const [];

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.reportsTitle),
        actions: [
          IconButton(
            onPressed: _loading
                ? null
                : () {
                    unawaited(_load());
                  },
            icon: const Icon(Icons.refresh),
            tooltip: MaterialLocalizations.of(
              context,
            ).refreshIndicatorSemanticLabel,
          ),
          IconButton(
            onPressed: _loading || _savedReports.length < 2
                ? null
                : () => unawaited(_openStats()),
            tooltip: l10n.reportsStatsOpenTooltip,
            icon: const Icon(Icons.query_stats_outlined),
          ),
          IconButton(
            onPressed: _loading || _exporting || _items.isEmpty
                ? null
                : () => unawaited(_exportPdf()),
            tooltip: l10n.reportsExportTooltip,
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
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final l10n = context.l10n;

    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_items.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
        children: [
          ReportsSavedHistoryPanel(
            savedReports: _savedReports,
            onReportTap: (report) => unawaited(_openSavedReport(report)),
            onReportExport: (report) =>
                unawaited(_exportSavedReportPdf(report)),
          ),
          const SizedBox(height: 10),
          AppEmptyStateCard(
            icon: Icons.summarize_outlined,
            message: l10n.reportsEmptyMessage,
          ),
        ],
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
        itemCount: _items.length + 3,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          if (index == 0) {
            return ReportsSummaryPanel(products: _items);
          }
          if (index == 1) {
            return const ReportReadOnlyBanner();
          }
          if (index == 2) {
            return ReportsSavedHistoryPanel(
              savedReports: _savedReports,
              onReportTap: (report) => unawaited(_openSavedReport(report)),
              onReportExport: (report) =>
                  unawaited(_exportSavedReportPdf(report)),
            );
          }

          final product = _items[index - 3];
          return ReportProductCard(
            product: product,
            onDelete: () => unawaited(_confirmDelete(product)),
          );
        },
      ),
    );
  }

  Future<void> _load() async {
    if (mounted) {
      setState(() => _loading = true);
    }

    try {
      final itemsFuture = context.read<IInventoryRepository>().list();
      final reportsFuture = context.read<IReportsRepository>().list();
      final items = await itemsFuture;
      final savedReports = await reportsFuture;
      if (!mounted) return;
      setState(() {
        _items = items;
        _savedReports = savedReports;
        _loading = false;
      });
    } on Exception {
      if (!mounted) return;
      setState(() => _loading = false);
      showAppSnackBar(
        context,
        message: context.l10n.errorInventoryLoad,
        style: AppFeedbackStyle.error,
      );
      await context.read<IHapticService>().error();
    }
  }

  Future<void> _openStats() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => const ReportsStatsPage(),
      ),
    );
    if (!mounted) return;
    await _reloadSavedReports();
  }

  Future<void> _openSavedReport(ReportRecord report) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => ReportSavedDetailPage(report: report),
      ),
    );
  }

  Future<void> _confirmDelete(Product product) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.reportsDeleteConfirmTitle),
          content: Text(l10n.reportsDeleteConfirmBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.actionCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.actionDelete),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;
    await _deleteProduct(product);
  }

  Future<void> _deleteProduct(Product product) async {
    try {
      await context.read<IInventoryRepository>().delete(product.id);
      if (!mounted) return;

      setState(() {
        _items = _items.where((item) => item.id != product.id).toList();
      });

      showAppSnackBar(
        context,
        message: inventoryFeedbackMessage(context, 'product_deleted'),
        style: AppFeedbackStyle.success,
      );
      await context.read<IHapticService>().success();
    } on InventoryException catch (error) {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: inventoryFeedbackMessage(context, error.code),
        style: AppFeedbackStyle.error,
      );
      await context.read<IHapticService>().error();
    } on Exception {
      if (!mounted) return;
      showAppSnackBar(
        context,
        message: context.l10n.errorGeneric,
        style: AppFeedbackStyle.error,
      );
      await context.read<IHapticService>().error();
    }
  }

  Future<void> _exportPdf() async {
    if (_exporting || _items.isEmpty) return;
    setState(() => _exporting = true);

    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final reportsRepository = context.read<IReportsRepository>();
    final haptic = context.read<IHapticService>();

    try {
      final now = DateTime.now();
      final totalQuantity = _items.fold<double>(
        0,
        (sum, item) => sum + item.quantity,
      );
      final totalCost = _items.fold<double>(
        0,
        (sum, item) => sum + item.costPrice,
      );
      final totalSale = _items.fold<double>(
        0,
        (sum, item) => sum + item.salePrice,
      );
      final snapshot = encodeProductsSnapshot(_items);

      await reportsRepository.save(
        ReportDraft(
          generatedAt: now,
          totalProducts: _items.length,
          totalQuantity: totalQuantity,
          totalCost: totalCost,
          totalSale: totalSale,
          productsSnapshot: snapshot,
        ),
      );
      await _reloadSavedReports();

      final bytes = await buildReportsPdf(
        l10n: l10n,
        locale: locale,
        products: _items,
        generatedAt: now,
      );
      await _openPdfPreview(bytes);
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

  Future<void> _reloadSavedReports() async {
    final reports = await context.read<IReportsRepository>().list();
    if (!mounted) return;
    setState(() => _savedReports = reports);
  }

  Future<void> _openPdfPreview(Uint8List bytes) async {
    if (!mounted) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => ReportPdfPreviewPage(bytes: bytes),
      ),
    );
  }

  Future<void> _exportSavedReportPdf(ReportRecord report) async {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final haptic = context.read<IHapticService>();

    try {
      final bytes = await buildSavedReportPdf(
        l10n: l10n,
        locale: locale,
        report: report,
      );
      await _openPdfPreview(bytes);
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
    }
  }
}
