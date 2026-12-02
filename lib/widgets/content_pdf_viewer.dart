import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:gathera/widgets/content_video_player.dart';
import 'package:printing/printing.dart';
import 'package:url_launcher/url_launcher.dart';

/// Shows the PDF attached to a content item as a document: the file is
/// downloaded from [url] and every page is drawn in the app, one under another.
class ContentPdfViewer extends StatefulWidget {
  final String url;

  /// Test hook: supplies the page images instead of downloading and
  /// rasterizing the PDF (tests have no PDF renderer). Null in the app.
  @visibleForTesting
  static Stream<Uint8List> Function(String url)? debugPageSource;

  /// File name shown above the document (optional).
  final String fileName;

  const ContentPdfViewer({super.key, required this.url, this.fileName = ''});

  @override
  State<ContentPdfViewer> createState() => _ContentPdfViewerState();
}

class _ContentPdfViewerState extends State<ContentPdfViewer> {
  final List<Uint8List> _pages = <Uint8List>[];
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _failed = false;
      _pages.clear();
    });
    try {
      // Pages arrive one at a time, so the first page shows straight away.
      final Stream<Uint8List> source =
          (ContentPdfViewer.debugPageSource ?? _downloadPages)(widget.url);
      await for (final Uint8List png in source) {
        if (!mounted) {
          return;
        }
        setState(() => _pages.add(png));
      }
      if (_pages.isEmpty) {
        throw const FormatException('no pages');
      }
      if (mounted) {
        setState(() => _loading = false);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loading = false;
          _failed = _pages.isEmpty;
        });
      }
    }
  }

  /// Downloads the PDF and draws each page as a PNG.
  static Stream<Uint8List> _downloadPages(String url) async* {
    final Response<List<int>> response = await Dio().get<List<int>>(
      url,
      options: Options(
        responseType: ResponseType.bytes,
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    final Uint8List bytes = Uint8List.fromList(response.data ?? <int>[]);
    if (bytes.isEmpty) {
      throw const FormatException('empty document');
    }
    await for (final PdfRaster page in Printing.raster(bytes, dpi: 130)) {
      yield await page.toPng();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) {
      return MediaErrorPanel(
        message: AppStrings.documentLoadFailed,
        url: widget.url,
        onRetry: _load,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (int i = 0; i < _pages.length; i++)
          Container(
            margin: EdgeInsets.only(bottom: context.hp(0.012)),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: context.palette.border),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.memory(
              _pages[i],
              fit: BoxFit.fitWidth,
              width: double.infinity,
              gaplessPlayback: true,
            ),
          ),
        if (_loading)
          Padding(
            padding: EdgeInsets.symmetric(vertical: context.hp(0.03)),
            child: const Center(
              child: SizedBox(
                width: 26,
                height: 26,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              ),
            ),
          ),
        if (!_loading && _pages.length > 1)
          AppTextWidget(
            '${_pages.length} ${AppStrings.pagesSuffix}',
            fontSize: context.sp(0.027),
            color: context.palette.textSecondary,
          ),
        Align(
          alignment: Alignment.centerLeft,
          child: TextButton.icon(
            onPressed: () => launchUrl(
              Uri.parse(widget.url),
              mode: LaunchMode.externalApplication,
            ),
            icon: const Icon(Icons.open_in_new_rounded, size: 18),
            label: const Text(AppStrings.openDocument),
          ),
        ),
      ],
    );
  }
}
