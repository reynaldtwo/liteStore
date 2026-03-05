import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nubiqta/features/inventory/domain/entities/product.dart';
import 'package:nubiqta/features/reports/domain/entities/report_record.dart';
import 'package:nubiqta/features/reports/presentation/utils/report_snapshot_decoder.dart';
import 'package:nubiqta/l10n/l10n.dart';
import 'package:pdf/widgets.dart' as pw;

/// Row rendered inside report PDF table.
class ReportPdfRow {
  /// Creates a [ReportPdfRow].
  const ReportPdfRow({
    required this.name,
    required this.quantity,
    required this.costPrice,
    required this.salePrice,
  });

  /// Product name.
  final String name;

  /// Product quantity.
  final double quantity;

  /// Product cost price.
  final double costPrice;

  /// Product sale price.
  final double salePrice;
}

/// Builds PDF bytes for the current inventory report.
Future<Uint8List> buildReportsPdf({
  required AppLocalizations l10n,
  required Locale locale,
  required List<Product> products,
  required DateTime generatedAt,
}) {
  final rows = products
      .map(
        (product) => ReportPdfRow(
          name: product.name,
          quantity: product.quantity,
          costPrice: product.costPrice,
          salePrice: product.salePrice,
        ),
      )
      .toList(growable: false);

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

  return _buildReportPdfDocument(
    l10n: l10n,
    locale: locale,
    generatedAt: generatedAt,
    rows: rows,
    totalProducts: products.length,
    totalQuantity: totalQuantity,
    totalCost: totalCost,
    totalSale: totalSale,
  );
}

/// Builds PDF bytes for a saved report record.
Future<Uint8List> buildSavedReportPdf({
  required AppLocalizations l10n,
  required Locale locale,
  required ReportRecord report,
}) {
  final snapshotItems = decodeReportSnapshot(report.productsSnapshot);
  final rows = snapshotItems
      .map(
        (item) => ReportPdfRow(
          name: item.name,
          quantity: item.quantity,
          costPrice: item.costPrice,
          salePrice: item.salePrice,
        ),
      )
      .toList(growable: false);

  return _buildReportPdfDocument(
    l10n: l10n,
    locale: locale,
    generatedAt: report.generatedAt,
    rows: rows,
    totalProducts: report.totalProducts,
    totalQuantity: report.totalQuantity,
    totalCost: report.totalCost,
    totalSale: report.totalSale,
  );
}

/// Encodes products snapshot for DB report records.
String encodeProductsSnapshot(List<Product> products) {
  final payload = products
      .map(
        (product) => {
          'id': product.id,
          'name': product.name,
          'quantity': product.quantity,
          'costPrice': product.costPrice,
          'salePrice': product.salePrice,
          'minimumStock': product.minimumStock,
          'imagePath': product.imagePath,
          'createdAt': product.createdAt.millisecondsSinceEpoch,
          'updatedAt': product.updatedAt.millisecondsSinceEpoch,
        },
      )
      .toList(growable: false);

  return jsonEncode(payload);
}

Future<Uint8List> _buildReportPdfDocument({
  required AppLocalizations l10n,
  required Locale locale,
  required DateTime generatedAt,
  required List<ReportPdfRow> rows,
  required int totalProducts,
  required double totalQuantity,
  required double totalCost,
  required double totalSale,
}) {
  final formatter = DateFormat.yMd(locale.toLanguageTag()).add_jm();

  final document = pw.Document()
    ..addPage(
      pw.MultiPage(
        build: (context) {
          return [
            pw.Text(
              l10n.reportsPdfTitle,
              style: pw.TextStyle(
                fontSize: 18,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 6),
            pw.Text(
              '${l10n.reportsGeneratedAtLabel}: ${formatter.format(generatedAt)}',
            ),
            pw.SizedBox(height: 12),
            pw.TableHelper.fromTextArray(
              headers: [
                l10n.reportsColumnName,
                l10n.reportsColumnQuantity,
                l10n.reportsColumnCost,
                l10n.reportsColumnSale,
              ],
              data: rows
                  .map(
                    (row) => [
                      row.name,
                      _displayValue(row.quantity),
                      _displayValue(row.costPrice),
                      _displayValue(row.salePrice),
                    ],
                  )
                  .toList(growable: false),
              headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 12),
            pw.Text('${l10n.reportsTotalProductsLabel}: $totalProducts'),
            pw.Text(
              '${l10n.reportsTotalQuantityLabel}: ${_displayValue(totalQuantity)}',
            ),
            pw.Text(
              '${l10n.reportsTotalCostLabel}: ${_displayValue(totalCost)}',
            ),
            pw.Text(
              '${l10n.reportsTotalSaleLabel}: ${_displayValue(totalSale)}',
            ),
          ];
        },
      ),
    );

  return document.save();
}

String _displayValue(double value) {
  final fixed = value.toStringAsFixed(3);
  return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
}
