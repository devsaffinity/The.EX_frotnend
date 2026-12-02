// Proof harness for client issue 10 (content detail pages blank).
//
// Renders the REAL ContentDetailScreen for one live Content Library item.
//  - PROOF_MODE=before: the item as the old app built it (no file fields).
//  - PROOF_MODE=after : the item as it is now (video / PDF attached).
// Tests have no video decoder or PDF renderer, so two stand-ins are used and
// both come from the real files: the video area shows a frame captured from the
// real video (PROOF_FRAME), and the PDF pages are drawn from the real PDF's own
// drawing instructions (test/proof/support/pdf_page_renderer.dart).
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/models/content_doc.dart';
import 'package:gathera/modules/content_detail/content_detail_controller.dart';
import 'package:gathera/modules/content_detail/content_detail_screen.dart';
import 'package:gathera/widgets/content_pdf_viewer.dart';
import 'package:get/get.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:video_player_platform_interface/video_player_platform_interface.dart';

import 'support/pdf_page_renderer.dart';

const String _items = String.fromEnvironment('PROOF_ITEMS');
const String _item = String.fromEnvironment('PROOF_ITEM');
const String _mode = String.fromEnvironment('PROOF_MODE');
const String _outDir = String.fromEnvironment('PROOF_OUT');
const String _name = String.fromEnvironment('PROOF_NAME');
const String _icons = String.fromEnvironment('PROOF_ICONS');
const String _frame = String.fromEnvironment('PROOF_FRAME');
const String _pdfDir = String.fromEnvironment('PROOF_PDFDIR');
const int _height = int.fromEnvironment('PROOF_HEIGHT', defaultValue: 900);
const int _videoSeconds = int.fromEnvironment(
  'PROOF_VIDEO_SECONDS',
  defaultValue: 3879,
); // 1:04:39

class _ProofController extends ContentDetailController {
  _ProofController(ContentDoc item) : super(item: item);

  @override
  Stream<bool> watchSaved(String id) => const Stream<bool>.empty();

  @override
  Future<ContentDoc?> fetchContent(String id) async => null; // no refresh
}

/// Stands in for the phone's video engine: reports the real length and shows
/// a frame taken from the real file.
class _FakeVideoPlatform extends VideoPlayerPlatform
    with MockPlatformInterfaceMixin {
  _FakeVideoPlatform(this.frame);
  final Uint8List frame;

  @override
  Future<void> init() async {}
  @override
  Future<void> dispose(int playerId) async {}
  @override
  Future<int?> create(DataSource dataSource) async => 1;
  @override
  Future<int?> createWithOptions(VideoCreationOptions options) async => 1;
  @override
  Stream<VideoEvent> videoEventsFor(int playerId) => Stream<VideoEvent>.value(
    VideoEvent(
      eventType: VideoEventType.initialized,
      duration: const Duration(seconds: _videoSeconds),
      size: const Size(1280, 720),
    ),
  );
  @override
  Future<void> setLooping(int playerId, bool looping) async {}
  @override
  Future<void> play(int playerId) async {}
  @override
  Future<void> pause(int playerId) async {}
  @override
  Future<void> setVolume(int playerId, double volume) async {}
  @override
  Future<void> seekTo(int playerId, Duration position) async {}
  @override
  Future<void> setPlaybackSpeed(int playerId, double speed) async {}
  @override
  Future<Duration> getPosition(int playerId) async => Duration.zero;
  @override
  Widget buildView(int playerId) => Image.memory(frame, fit: BoxFit.cover);
  @override
  Widget buildViewWithOptions(VideoViewOptions options) =>
      buildView(options.playerId);
  @override
  Future<void> setMixWithOthers(bool mixWithOthers) async {}
}

void main() {
  testWidgets('issue 10: content detail, $_item, $_mode', (
    WidgetTester tester,
  ) async {
    final FontLoader loader = FontLoader('Outfit');
    for (final String f in <String>[
      'OutfitRegular',
      'OutfitMedium',
      'OutfitSemiBold',
      'OutfitBold',
    ]) {
      loader.addFont(
        Future<ByteData>.value(
          ByteData.view(File('assets/fonts/$f.ttf').readAsBytesSync().buffer),
        ),
      );
    }
    await loader.load();
    await (FontLoader('MaterialIcons')..addFont(
          Future<ByteData>.value(
            ByteData.view(File(_icons).readAsBytesSync().buffer),
          ),
        ))
        .load();

    final Map<String, dynamic> m =
        (jsonDecode(File(_items).readAsStringSync()) as List<dynamic>)
                .firstWhere(
                  (dynamic e) => (e as Map<String, dynamic>)['id'] == _item,
                )
            as Map<String, dynamic>;
    final bool after = _mode == 'after';
    int size(String k) => int.tryParse('${m[k]}') ?? 0;
    final ContentDoc doc = ContentDoc(
      id: m['id'] as String,
      title: m['title'] as String,
      speaker: m['speaker'] as String,
      speakerId: '',
      category: m['category'] as String,
      description: (m['description'] as String?) ?? '',
      createdAt: null,
      status: m['status'] as String,
      contentType: after ? m['contentType'] as String : '',
      videoUrl: after ? m['videoUrl'] as String : '',
      videoFileName: after ? m['videoFileName'] as String : '',
      videoFileSize: after ? size('videoFileSize') : 0,
      pdfUrl: after ? m['pdfSource'] as String : '',
      fileName: after ? m['fileName'] as String : '',
      fileSize: after ? size('fileSize') : 0,
    );

    if (doc.hasVideo) {
      VideoPlayerPlatform.instance = _FakeVideoPlatform(
        File(_frame).readAsBytesSync(),
      );
    }
    List<Uint8List> pages = <Uint8List>[];
    await tester.runAsync(() async {
      if (doc.hasPdf) {
        pages = await renderPdfFile('$_pdfDir/${doc.id}.pdf');
      }
    });
    ContentPdfViewer.debugPageSource = (String url) =>
        Stream<Uint8List>.fromIterable(pages);
    addTearDown(() => ContentPdfViewer.debugPageSource = null);

    Get.put<ContentDetailController>(_ProofController(doc));
    addTearDown(Get.reset);

    final GlobalKey boundary = GlobalKey();
    tester.view.physicalSize = Size(1170, _height * 3.0);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        builder: (BuildContext context, Widget? child) => MediaQuery(
          // Lay out as on a 390 x 844 phone, on a taller canvas.
          data: MediaQuery.of(context).copyWith(size: const Size(390, 844)),
          child: child!,
        ),
        home: RepaintBoundary(
          key: boundary,
          child: const ContentDetailScreen(),
        ),
      ),
    );
    for (int i = 0; i < 8; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pump();
    }
    await tester.runAsync(() async {
      final RenderRepaintBoundary rb =
          boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final ui.Image img = await rb.toImage(pixelRatio: 1);
      final ByteData? bytes = await img.toByteData(
        format: ui.ImageByteFormat.png,
      );
      Directory(_outDir).createSync(recursive: true);
      File('$_outDir/$_name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  });
}
