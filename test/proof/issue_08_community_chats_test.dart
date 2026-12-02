// Proof harness for client issue 8 (community chats to clean up).
// Renders the REAL CommunityScreen for a GAL.EX or MAN.EX user (PROOF_TRACK).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/modules/community/community_controller.dart';
import 'package:gathera/modules/community/community_screen.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';

const String _outDir = String.fromEnvironment('PROOF_OUT');
const String _icons = String.fromEnvironment('PROOF_ICONS');
const String _name = String.fromEnvironment('PROOF_NAME');
const bool _dark = bool.fromEnvironment('PROOF_DARK');
const String _track = String.fromEnvironment(
  'PROOF_TRACK',
  defaultValue: 'gal',
);

void main() {
  testWidgets('issue 8: Community screen as $_track user sees it', (
    WidgetTester tester,
  ) async {
    final FontLoader loader = FontLoader('Outfit');
    for (final String f in <String>[
      'OutfitRegular',
      'OutfitMedium',
      'OutfitSemiBold',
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
    Get.put<CommunityController>(CommunityController());
    addTearDown(Get.reset);

    final GlobalKey boundary = GlobalKey();
    tester.view.physicalSize = const Size(1170, 3900); // 390 x 1300 @3x
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _dark ? AppTheme.dark : AppTheme.light,
        builder: (BuildContext context, Widget? child) => MediaQuery(
          // Lay out as on a 390 x 844 phone, on a taller canvas.
          data: MediaQuery.of(context).copyWith(size: const Size(390, 844)),
          child: child!,
        ),
        home: RepaintBoundary(key: boundary, child: const CommunityScreen()),
      ),
    );
    for (int i = 0; i < 6; i++) {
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
