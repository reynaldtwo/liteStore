import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:nubiqta/l10n/l10n.dart';
import 'package:printing/printing.dart';

/// Displays a PDF preview inside the app with native back navigation.
class ReportPdfPreviewPage extends StatelessWidget {
  /// Creates a [ReportPdfPreviewPage].
  const ReportPdfPreviewPage({
    required this.bytes,
    super.key,
  });

  /// PDF file bytes to preview.
  final Uint8List bytes;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.reportsPdfTitle),
      ),
      body: PdfPreview(
        build: (_) async => bytes,
        canDebug: false,
        canChangePageFormat: false,
        canChangeOrientation: false,
      ),
    );
  }
}
