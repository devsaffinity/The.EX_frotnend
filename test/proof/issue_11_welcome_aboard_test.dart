// Proof harness for client issue 11 (GAL.EX side has no dark mode).
// Renders the REAL onboarding "Welcome aboard" page (AccessCodeScreen, page 3)
// for a GAL.EX or MAN.EX user (PROOF_TRACK), in light or dark mode (PROOF_DARK).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/modules/access_code/access_code_controller.dart';
import 'package:gathera/modules/access_code/access_code_screen.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';

const String _outDir = String.fromEnvironment('PROOF_OUT');
const String _icons = String.fromEnvironment('PROOF_ICONS');
const String _name = String.fromEnvironment('PROOF_NAME');
const String _track = String.fromEnvironment(
  'PROOF_TRACK',
  defaultValue: 'gal',
);
const bool _dark = bool.fromEnvironment('PROOF_DARK');

class _Controller extends AccessCodeController {
  @override
  // ignore: must_call_super
  void onInit() {} // no Firestore; the track is set by the test
}

void main() {
  testWidgets('issue 11: welcome aboard, $_track, dark=$_dark', (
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

    CommunityPathService.selectPath(_track == 'man' ? 1 : 0);
    final _Controller c =
        Get.put<AccessCodeController>(_Controller()) as _Controller;
    addTearDown(Get.reset);

    final GlobalKey boundary = GlobalKey();
    tester.view.physicalSize = const Size(1170, 2532); // 390 x 844 @3x
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _dark ? AppTheme.dark : AppTheme.light,
        home: RepaintBoundary(key: boundary, child: const AccessCodeScreen()),
      ),
    );
    c.pageController.jumpToPage(2);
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
