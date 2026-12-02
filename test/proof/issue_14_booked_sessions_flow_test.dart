// Proof for client issue 14: a session hearted on the Schedule must show up
// under Booked Sessions. Drives the REAL app screens with real taps:
//   Schedule -> tap a session's heart -> Profile tab -> "Booked Sessions".
// The database is a stand-in that remembers hearts (live THE.EX documents).
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/routes/app_pages.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/services/theme_service.dart';
import 'package:gathera/widgets/event_schedule_session_card.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart' show Package;

import 'support/fake_firestore.dart';

const String _dataDir = String.fromEnvironment('PROOF_DATA');
const String _outDir = String.fromEnvironment('PROOF_OUT');
const String _icons = String.fromEnvironment('PROOF_ICONS');

/// A database stand-in that remembers hearts and announces changes.
class _RememberingFs extends FakeFirestoreService {
  _RememberingFs(super.dir);
  final Map<String, Map<String, dynamic>> hearts =
      <String, Map<String, dynamic>>{};
  final StreamController<Map<String, Map<String, dynamic>>> _changes =
      StreamController<Map<String, Map<String, dynamic>>>.broadcast();

  @override
  Stream<Map<String, Map<String, dynamic>>> favoriteSessions() async* {
    yield Map<String, Map<String, dynamic>>.of(hearts);
    yield* _changes.stream;
  }

  @override
  Future<bool> toggleFavorite({
    required String sessionId,
    required Map<String, dynamic> data,
  }) async {
    final bool nowSaved = !hearts.containsKey(sessionId);
    if (nowSaved) {
      hearts[sessionId] = data;
    } else {
      hearts.remove(sessionId);
    }
    _changes.add(Map<String, Map<String, dynamic>>.of(hearts));
    return nowSaved;
  }
}

class _FakeTheme with FakeLifecycle implements ThemeService {
  @override
  final RxBool isDark = false.obs;
  @override
  void setDark(bool value) => isDark.value = value;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _FakePurchase with FakeLifecycle implements PurchaseService {
  @override
  final RxBool isPremium = true.obs;
  @override
  final RxBool isReady = true.obs;
  @override
  Future<List<Package>> fetchPackages() async => <Package>[];
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  testWidgets('issue 14: hearted session appears under Booked Sessions', (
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

    final _RememberingFs fs = _RememberingFs(_dataDir);
    Get.put<FirestoreService>(fs);
    Get.put<ThemeService>(_FakeTheme());
    Get.put<PurchaseService>(_FakePurchase());
    CommunityPathService.selectPath(0); // GAL.EX attendee
    addTearDown(Get.reset);

    final GlobalKey boundary = GlobalKey();
    tester.view.physicalSize = const Size(1170, 2532); // 390 x 844 @3x
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    Future<void> settle([int n = 6]) async {
      for (int i = 0; i < n; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 150)),
        );
        await tester.pump(const Duration(milliseconds: 150));
      }
    }

    Future<void> shot(String name) async {
      await tester.runAsync(() async {
        final RenderRepaintBoundary rb =
            boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final ui.Image img = await rb.toImage(pixelRatio: 1);
        final ByteData? bytes = await img.toByteData(
          format: ui.ImageByteFormat.png,
        );
        Directory(_outDir).createSync(recursive: true);
        File(
          '$_outDir/$name.png',
        ).writeAsBytesSync(bytes!.buffer.asUint8List());
      });
    }

    await tester.pumpWidget(
      GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppRoutes.eventSchedule,
        getPages: AppPages.routes,
        builder: (BuildContext context, Widget? child) =>
            RepaintBoundary(key: boundary, child: child),
      ),
    );
    await settle();

    // 1. On the Schedule (Day 2), heart "No Shame Carrying Kelli".
    await tester.tap(find.text('Day 2'));
    await settle(3);
    final Finder card = find.ancestor(
      of: find.text('No Shame Carrying Kelli'),
      matching: find.byType(EventScheduleSessionCard),
    );
    expect(card, findsOneWidget);
    await tester.tap(
      find.descendant(of: card, matching: find.byIcon(Icons.favorite_border)),
    );
    await settle(4);
    expect(fs.hearts.length, 1, reason: 'the heart must be saved');
    expect(
      find.descendant(of: card, matching: find.byIcon(Icons.favorite)),
      findsOneWidget,
    );
    await shot('flow1_schedule_heart');

    // 2. Profile tab.
    await tester.tap(find.text('Profile').last);
    await settle(8);
    expect(find.text(AppStrings.bookedSessions), findsOneWidget);
    await shot('flow2_profile_booked_sessions_row');

    // 3. Booked Sessions.
    await tester.tap(find.text(AppStrings.bookedSessions));
    await settle(8);
    expect(
      find.text('No Shame Carrying Kelli'),
      findsOneWidget,
      reason: 'the hearted session must be listed',
    );
    expect(
      find.textContaining('Opening Keynote'),
      findsNothing,
      reason: 'no demo sessions',
    );
    expect(find.text('Friday, December 11 · 11:00 AM'), findsOneWidget);
    await shot('flow3_booked_sessions');
  });
}
