// Proof harness for client issue 16: renders the REAL TicketPurchaseScreen for an
// attendee whose saved event is the old, deleted event (as 36 live users have).
//  - PROOF_MODE=before: the event the app used to pick (the saved id as-is).
//  - PROOF_MODE=after : the event the app picks now (EventDoc.currentId).
// The database stand-in filters tickets the way the real query does:
// eventId == picked event AND status == Published. Live documents.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/data/models/event_doc.dart';
import 'package:gathera/data/models/ticket_doc.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_binding.dart';
import 'package:gathera/modules/ticket_purchase/ticket_purchase_screen.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';

import 'support/fake_firestore.dart';

const String _dataDir = String.fromEnvironment('PROOF_DATA');
const String _outDir = String.fromEnvironment('PROOF_OUT');
const String _icons = String.fromEnvironment('PROOF_ICONS');
const String _name = String.fromEnvironment('PROOF_NAME');
const String _mode = String.fromEnvironment('PROOF_MODE');

/// The id the live users have saved: an event that no longer exists.
const String _staleSavedEvent = 'AhwxfPzUDEu1tONlyYZi';

class _QueryFs extends FakeFirestoreService {
  _QueryFs(super.dir);

  @override
  Future<String> activeEventId() async => _mode == 'before'
      ? _staleSavedEvent // old behaviour: trust the saved id
      : EventDoc.currentId(_staleSavedEvent, eventDocs);

  @override
  Stream<List<TicketDoc>> tickets(String eventId) =>
      Stream<List<TicketDoc>>.value(
        eventId.isEmpty
            ? <TicketDoc>[]
            : ticketDocs
                  .where((TicketDoc t) => t.eventId == eventId && t.isPublished)
                  .toList(),
      );
}

void main() {
  testWidgets('issue 16: tickets page, $_mode', (WidgetTester tester) async {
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

    Get.put<FirestoreService>(_QueryFs(_dataDir));
    TicketPurchaseBinding().dependencies();
    CommunityPathService.selectPath(0);
    addTearDown(Get.reset);

    final GlobalKey boundary = GlobalKey();
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: RepaintBoundary(
          key: boundary,
          child: const TicketPurchaseScreen(),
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
    if (_mode == 'after') {
      expect(find.text('General Ticket'), findsOneWidget);
    } else {
      expect(find.text('General Ticket'), findsNothing);
    }
  });
}
