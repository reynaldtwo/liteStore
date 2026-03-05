import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nubiqta/core/ui/atoms/app_metric_chip.dart';
import 'package:nubiqta/core/ui/atoms/app_section_card.dart';
import 'package:nubiqta/features/reports/domain/entities/report_comparison_stats.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Renders stats scope controls (manual compare vs date range mode).
class ReportsStatsScopePanel extends StatelessWidget {
  /// Creates a [ReportsStatsScopePanel].
  const ReportsStatsScopePanel({
    required this.isRangeMode,
    required this.reportsInScope,
    required this.rangeStart,
    required this.rangeEnd,
    required this.onModeChanged,
    required this.onPickRangeStart,
    required this.onPickRangeEnd,
    required this.onClearRange,
    super.key,
  });

  /// Whether range mode is enabled.
  final bool isRangeMode;

  /// Reports currently available in selected scope.
  final int reportsInScope;

  /// Selected range start date (inclusive).
  final DateTime? rangeStart;

  /// Selected range end date (inclusive).
  final DateTime? rangeEnd;

  /// Called when mode switches between compare and range.
  final ValueChanged<bool> onModeChanged;

  /// Called to pick range start date.
  final VoidCallback onPickRangeStart;

  /// Called to pick range end date.
  final VoidCallback onPickRangeEnd;

  /// Called to clear range values.
  final VoidCallback onClearRange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final formatter = DateFormat.yMd(locale.toLanguageTag());
    final fromLabel = rangeStart == null
        ? l10n.reportsStatsRangeNotSet
        : formatter.format(rangeStart!);
    final toLabel = rangeEnd == null
        ? l10n.reportsStatsRangeNotSet
        : formatter.format(rangeEnd!);

    return AppSectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SegmentedButton<bool>(
            segments: [
              ButtonSegment<bool>(
                value: false,
                label: Text(l10n.reportsStatsModeCompareLabel),
                icon: const Icon(Icons.swap_horiz),
              ),
              ButtonSegment<bool>(
                value: true,
                label: Text(l10n.reportsStatsModeRangeLabel),
                icon: const Icon(Icons.date_range_outlined),
              ),
            ],
            selected: {isRangeMode},
            onSelectionChanged: (selection) {
              onModeChanged(selection.first);
            },
          ),
          const SizedBox(height: 10),
          Text(
            l10n.reportsStatsReportsInScope(reportsInScope),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (isRangeMode) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: onPickRangeStart,
              icon: const Icon(Icons.event_outlined),
              label: Text('${l10n.reportsStatsRangeFromLabel}: $fromLabel'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: onPickRangeEnd,
              icon: const Icon(Icons.event_available_outlined),
              label: Text('${l10n.reportsStatsRangeToLabel}: $toLabel'),
            ),
            if (rangeStart != null || rangeEnd != null) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: onClearRange,
                child: Text(l10n.reportsStatsRangeClearAction),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

/// Renders selectors for current and baseline reports.
class ReportsStatsSelectorPanel extends StatelessWidget {
  /// Creates a [ReportsStatsSelectorPanel].
  const ReportsStatsSelectorPanel({
    required this.reports,
    required this.currentReportId,
    required this.baselineReportId,
    required this.onCurrentChanged,
    required this.onBaselineChanged,
    super.key,
  });

  /// Available report records.
  final List<ReportRecord> reports;

  /// Selected report id as current comparison target.
  final int? currentReportId;

  /// Selected report id as baseline comparison target.
  final int? baselineReportId;

  /// Callback for current selection changes.
  final ValueChanged<int?> onCurrentChanged;

  /// Callback for baseline selection changes.
  final ValueChanged<int?> onBaselineChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context);
    final formatter = DateFormat.yMd(locale.toLanguageTag()).add_jm();

    final currentItems = reports
        .map(
          (report) => DropdownMenuItem<int>(
            value: report.id,
            child: Text(formatter.format(report.generatedAt)),
          ),
        )
        .toList(growable: false);

    final baselineItems = reports
        .where((report) => report.id != currentReportId)
        .map(
          (report) => DropdownMenuItem<int>(
            value: report.id,
            child: Text(formatter.format(report.generatedAt)),
          ),
        )
        .toList(growable: false);

    return AppSectionCard(
      child: Column(
        children: [
          DropdownButtonFormField<int>(
            key: ValueKey(currentReportId),
            initialValue: currentReportId,
            decoration: InputDecoration(
              labelText: l10n.reportsStatsCurrentReportLabel,
            ),
            items: currentItems,
            onChanged: onCurrentChanged,
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<int>(
            key: ValueKey(baselineReportId),
            initialValue: baselineReportId,
            decoration: InputDecoration(
              labelText: l10n.reportsStatsBaselineReportLabel,
            ),
            items: baselineItems,
            onChanged: onBaselineChanged,
          ),
        ],
      ),
    );
  }
}

/// Explains which reports are auto-compared in range mode.
class ReportsStatsRangeInfoPanel extends StatelessWidget {
  /// Creates a [ReportsStatsRangeInfoPanel].
  const ReportsStatsRangeInfoPanel({
    required this.current,
    required this.baseline,
    super.key,
  });

  /// Newest report in selected range.
  final ReportRecord current;

  /// Oldest report in selected range.
  final ReportRecord baseline;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    final formatter = DateFormat.yMd(locale.toLanguageTag()).add_jm();
    final l10n = context.l10n;

    return AppSectionCard(
      child: Text(
        l10n.reportsStatsRangeAutoCompare(
          formatter.format(current.generatedAt),
          formatter.format(baseline.generatedAt),
        ),
      ),
    );
  }
}

/// Renders quantity/cost/sale deltas between two reports.
class ReportsStatsDeltaPanel extends StatelessWidget {
  /// Creates a [ReportsStatsDeltaPanel].
  const ReportsStatsDeltaPanel({required this.stats, super.key});

  /// Comparison payload to render.
  final ReportComparisonStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppSectionCard(
      title: l10n.reportsStatsDeltaTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _DeltaRow(
            label: l10n.reportsStatsProductsDeltaLabel,
            delta: stats.totalProductsDelta.toDouble(),
          ),
          _DeltaRow(
            label: l10n.reportsStatsQuantityDeltaLabel,
            delta: stats.totalQuantityDelta,
          ),
          _DeltaRow(
            label: l10n.reportsStatsCostDeltaLabel,
            delta: stats.totalCostDelta,
          ),
          _DeltaRow(
            label: l10n.reportsStatsSaleDeltaLabel,
            delta: stats.totalSaleDelta,
          ),
        ],
      ),
    );
  }
}

/// Renders movement statistics for products between reports.
class ReportsStatsChangesPanel extends StatelessWidget {
  /// Creates a [ReportsStatsChangesPanel].
  const ReportsStatsChangesPanel({required this.stats, super.key});

  /// Comparison payload to render.
  final ReportComparisonStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AppSectionCard(
      title: l10n.reportsStatsChangesTitle,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          AppMetricChip(
            label: l10n.reportsStatsProductsIncreased,
            value: stats.productsIncreased.toString(),
            icon: Icons.trending_up,
          ),
          AppMetricChip(
            label: l10n.reportsStatsProductsDecreased,
            value: stats.productsDecreased.toString(),
            icon: Icons.trending_down,
          ),
          AppMetricChip(
            label: l10n.reportsStatsProductsUnchanged,
            value: stats.productsUnchanged.toString(),
            icon: Icons.horizontal_rule,
          ),
          AppMetricChip(
            label: l10n.reportsStatsProductsAdded,
            value: stats.productsAdded.toString(),
            icon: Icons.add_box_outlined,
          ),
          AppMetricChip(
            label: l10n.reportsStatsProductsRemoved,
            value: stats.productsRemoved.toString(),
            icon: Icons.indeterminate_check_box_outlined,
          ),
        ],
      ),
    );
  }
}

/// Renders minimum stock compliance percentage for the selected report.
class ReportsStatsMinimumPanel extends StatelessWidget {
  /// Creates a [ReportsStatsMinimumPanel].
  const ReportsStatsMinimumPanel({required this.stats, super.key});

  /// Comparison payload to render.
  final ReportComparisonStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hasMinimumData = stats.productsWithMinimum > 0;
    final percentage = stats.minimumBreachPercentage;

    return AppSectionCard(
      title: l10n.reportsStatsMinimumTitle,
      child: !hasMinimumData
          ? Text(l10n.reportsStatsNoMinimumData)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${percentage.toStringAsFixed(1)}% '
                  '(${stats.productsBelowMinimum}/${stats.productsWithMinimum})',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: percentage > 50
                        ? const Color(0xFFDC2626) // red-600
                        : percentage > 20
                        ? const Color(0xFFD97706) // amber-600
                        : const Color(0xFF16A34A), // green-600
                  ),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    minHeight: 12,
                    value: (percentage / 100).clamp(0, 1),
                    backgroundColor: const Color(0xFFF1F5F9), // slate-100
                    valueColor: AlwaysStoppedAnimation<Color>(
                      percentage > 50
                          ? const Color(0xFFEF4444) // red-500
                          : percentage > 20
                          ? const Color(0xFFF59E0B) // amber-500
                          : const Color(0xFF22C55E), // green-500
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _DeltaRow extends StatelessWidget {
  const _DeltaRow({required this.label, required this.delta});

  final String label;
  final double delta;

  @override
  Widget build(BuildContext context) {
    final icon = delta > 0
        ? Icons.arrow_upward
        : delta < 0
        ? Icons.arrow_downward
        : Icons.horizontal_rule;
    final color = delta > 0
        ? const Color(0xFF16A34A) // green-600
        : delta < 0
        ? const Color(0xFFDC2626) // red-600
        : const Color(0xFF94A3B8); // slate-400

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            _displaySigned(delta),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  String _displaySigned(double value) {
    final normalized = value
        .toStringAsFixed(3)
        .replaceFirst(RegExp(r'\.?0+$'), '');
    if (value > 0) return '+$normalized';
    return normalized;
  }
}
