import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/domain/repositories/i_reports_repository.dart';
import 'package:nubiqta/features/reports/domain/services/report_stats_calculator.dart';
import 'package:nubiqta/features/reports/presentation/utils/report_stats_range_filter.dart';
import 'package:nubiqta/features/reports/presentation/widgets/reports_stats_panels.dart';
import 'package:nubiqta/l10n/l10n.dart';

/// Defines the ReportsStatsPage type.
class ReportsStatsPage extends StatefulWidget {
  /// Creates a ReportsStatsPage.
  const ReportsStatsPage({super.key});

  @override
  State<ReportsStatsPage> createState() => _ReportsStatsPageState();
}

class _ReportsStatsPageState extends State<ReportsStatsPage> {
  final _calculator = const ReportStatsCalculator();

  bool _loading = true;
  List<ReportRecord> _reports = const [];
  int? _currentReportId;
  int? _baselineReportId;
  bool _rangeMode = false;
  DateTime? _rangeStart;
  DateTime? _rangeEnd;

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
        title: Text(l10n.reportsStatsTitle),
        actions: [
          IconButton(
            onPressed: _loading
                ? null
                : () {
                    unawaited(_load());
                  },
            tooltip: MaterialLocalizations.of(
              context,
            ).refreshIndicatorSemanticLabel,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final l10n = context.l10n;
    final scopedReports = _scopedReports;

    if (_reports.length < 2) {
      return _buildInfoState(
        context,
        message: l10n.reportsStatsNeedTwoReportsMessage,
        showScopePanel: false,
      );
    }

    if (scopedReports.length < 2) {
      return _buildInfoState(
        context,
        message: l10n.reportsStatsNeedTwoReportsInRangeMessage,
        showScopePanel: true,
      );
    }

    final current = _rangeMode
        ? scopedReports.first
        : _selectedCurrentReportFrom(scopedReports);
    final baseline = _rangeMode
        ? scopedReports.last
        : _selectedBaselineReportFrom(scopedReports);
    if (current == null || baseline == null) {
      return Center(child: Text(l10n.errorGeneric));
    }

    final stats = _calculator.compare(current: current, baseline: baseline);

    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
      children: [
        ReportsStatsScopePanel(
          isRangeMode: _rangeMode,
          reportsInScope: scopedReports.length,
          rangeStart: _rangeStart,
          rangeEnd: _rangeEnd,
          onModeChanged: _onModeChanged,
          onPickRangeStart: () => unawaited(_pickRangeStart()),
          onPickRangeEnd: () => unawaited(_pickRangeEnd()),
          onClearRange: _clearRange,
        ),
        const SizedBox(height: 10),
        if (_rangeMode)
          ReportsStatsRangeInfoPanel(
            current: current,
            baseline: baseline,
          )
        else
          ReportsStatsSelectorPanel(
            reports: scopedReports,
            currentReportId: _currentReportId,
            baselineReportId: _baselineReportId,
            onCurrentChanged: _onCurrentReportChanged,
            onBaselineChanged: _onBaselineReportChanged,
          ),
        const SizedBox(height: 10),
        ReportsStatsDeltaPanel(stats: stats),
        const SizedBox(height: 10),
        ReportsStatsChangesPanel(stats: stats),
        const SizedBox(height: 10),
        ReportsStatsMinimumPanel(stats: stats),
      ],
    );
  }

  Future<void> _load() async {
    if (mounted) {
      setState(() => _loading = true);
    }

    final reports = await context.read<IReportsRepository>().list();
    if (!mounted) return;

    setState(() {
      _reports = reports;
      _syncSelectionForScope();
      _loading = false;
    });
  }

  Future<void> _pickRangeStart() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _rangeStart ?? _maxDateOnly,
      firstDate: _minDateOnly,
      lastDate: _maxDateOnly,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _rangeStart = picked;
      final end = _rangeEnd;
      if (end != null && picked.isAfter(end)) {
        _rangeEnd = picked;
      }
      _syncSelectionForScope();
    });
  }

  Future<void> _pickRangeEnd() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _rangeEnd ?? _maxDateOnly,
      firstDate: _minDateOnly,
      lastDate: _maxDateOnly,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _rangeEnd = picked;
      final start = _rangeStart;
      if (start != null && picked.isBefore(start)) {
        _rangeStart = picked;
      }
      _syncSelectionForScope();
    });
  }

  void _clearRange() {
    setState(() {
      _rangeStart = null;
      _rangeEnd = null;
      _syncSelectionForScope();
    });
  }

  void _onModeChanged(bool value) {
    if (_rangeMode == value) return;
    setState(() {
      _rangeMode = value;
      _syncSelectionForScope();
    });
  }

  void _onCurrentReportChanged(int? value) {
    if (value == null) return;

    var baselineId = _baselineReportId;
    if (value == baselineId) {
      baselineId = _firstDifferentReportId(value, inReports: _scopedReports);
    }

    setState(() {
      _currentReportId = value;
      _baselineReportId = baselineId;
    });
  }

  void _onBaselineReportChanged(int? value) {
    if (value == null) return;
    setState(() => _baselineReportId = value);
  }

  int? _firstDifferentReportId(
    int reportId, {
    required List<ReportRecord> inReports,
  }) {
    for (final report in inReports) {
      if (report.id != reportId) return report.id;
    }
    return null;
  }

  void _syncSelectionForScope() {
    final scoped = _scopedReports;
    if (scoped.isEmpty) {
      _currentReportId = null;
      _baselineReportId = null;
      return;
    }

    final scopedIds = scoped.map((item) => item.id).toSet();
    var nextCurrent = _currentReportId;
    var nextBaseline = _baselineReportId;

    if (nextCurrent == null || !scopedIds.contains(nextCurrent)) {
      nextCurrent = scoped.first.id;
    }

    if (nextBaseline == null || !scopedIds.contains(nextBaseline)) {
      nextBaseline = _firstDifferentReportId(nextCurrent, inReports: scoped);
    }

    if (nextBaseline == nextCurrent) {
      nextBaseline = _firstDifferentReportId(nextCurrent, inReports: scoped);
    }

    _currentReportId = nextCurrent;
    _baselineReportId = nextBaseline;
  }

  List<ReportRecord> get _scopedReports {
    if (!_rangeMode) return _reports;
    return filterReportsByRange(
      reports: _reports,
      startDate: _rangeStart,
      endDate: _rangeEnd,
    );
  }

  Widget _buildInfoState(
    BuildContext context, {
    required String message,
    required bool showScopePanel,
  }) {
    final scopedReports = _scopedReports;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 20),
      children: [
        if (showScopePanel) ...[
          ReportsStatsScopePanel(
            isRangeMode: _rangeMode,
            reportsInScope: scopedReports.length,
            rangeStart: _rangeStart,
            rangeEnd: _rangeEnd,
            onModeChanged: _onModeChanged,
            onPickRangeStart: () => unawaited(_pickRangeStart()),
            onPickRangeEnd: () => unawaited(_pickRangeEnd()),
            onClearRange: _clearRange,
          ),
          const SizedBox(height: 10),
        ],
        Card(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                const Icon(Icons.query_stats_outlined, size: 36),
                const SizedBox(height: 14),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  ReportRecord? _selectedCurrentReportFrom(List<ReportRecord> reports) {
    final id = _currentReportId;
    if (id == null) return null;
    return reports.where((item) => item.id == id).firstOrNull;
  }

  ReportRecord? _selectedBaselineReportFrom(List<ReportRecord> reports) {
    final id = _baselineReportId;
    if (id == null) return null;
    return reports.where((item) => item.id == id).firstOrNull;
  }

  DateTime get _minDateOnly {
    final min = _reports
        .map((item) => item.generatedAt)
        .reduce((a, b) => a.isBefore(b) ? a : b);
    return _dateOnly(min);
  }

  DateTime get _maxDateOnly {
    final max = _reports
        .map((item) => item.generatedAt)
        .reduce((a, b) => a.isAfter(b) ? a : b);
    return _dateOnly(max);
  }

  DateTime _dateOnly(DateTime value) {
    return DateTime(value.year, value.month, value.day);
  }
}

extension on Iterable<ReportRecord> {
  ReportRecord? get firstOrNull {
    if (isEmpty) return null;
    return first;
  }
}
