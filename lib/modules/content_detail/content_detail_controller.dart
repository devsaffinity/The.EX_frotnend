import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ContentDetailController extends GetxController {
  late final ContentDoc content;

  final RxBool isSaved = false.obs;
  final RxBool isDownloading = false.obs;
  StreamSubscription<bool>? _savedSub;

  @override
  void onInit() {
    super.onInit();
    content = Get.arguments as ContentDoc;
    _savedSub = FirestoreService.to
        .isContentSaved(content.id)
        .listen((bool v) => isSaved.value = v);
  }

  Future<void> toggleSave() async {
    final bool nowSaved = await FirestoreService.to.toggleSaveContent(content);
    _toast(nowSaved ? 'Saved to your library.' : 'Removed from saved.');
  }

  Future<void> downloadPdf() async {
    if (isDownloading.value) {
      return;
    }
    isDownloading.value = true;
    try {
      final pw.Document doc = pw.Document();
      doc.addPage(
        pw.MultiPage(
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.all(36),
          build: (pw.Context ctx) => <pw.Widget>[
            pw.Text(
              content.title,
              style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold),
            ),
            if (content.speaker.isNotEmpty) ...<pw.Widget>[
              pw.SizedBox(height: 6),
              pw.Text(
                'By ${content.speaker}',
                style: pw.TextStyle(fontSize: 12, color: PdfColors.grey700),
              ),
            ],
            if (content.category.isNotEmpty) ...<pw.Widget>[
              pw.SizedBox(height: 2),
              pw.Text(
                content.category,
                style: pw.TextStyle(fontSize: 11, color: PdfColors.grey500),
              ),
            ],
            pw.SizedBox(height: 18),
            pw.Text(
              content.description,
              style: const pw.TextStyle(fontSize: 12, lineSpacing: 5),
              textAlign: pw.TextAlign.justify,
            ),
          ],
        ),
      );
      final Uint8List bytes = await doc.save();
      await Printing.sharePdf(bytes: bytes, filename: '${_safeName()}.pdf');
    } catch (_) {
      _toast('Could not generate PDF.', error: true);
    } finally {
      if (!isClosed) {
        isDownloading.value = false;
      }
    }
  }

  String _safeName() {
    final String slug = content.title
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
    return slug.isEmpty ? 'content' : slug;
  }

  void _toast(String message, {bool error = false}) {
    Get.snackbar(
      error ? 'Error' : 'Content',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: error ? AppColors.softCoral : AppPalette.current.navyFill,
      colorText: AppColors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  void onClose() {
    _savedSub?.cancel();
    super.onClose();
  }
}
