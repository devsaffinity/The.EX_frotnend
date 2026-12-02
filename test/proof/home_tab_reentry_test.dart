// Reproduces the phone bug: Home is empty after Schedule -> Home tab.
// Real app routes and screens; stand-in database with the live documents.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/data/firestore_service.dart';
import 'package:gathera/modules/home/home_controller.dart';
import 'package:gathera/routes/app_pages.dart';
import 'package:gathera/routes/app_routes.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:gathera/services/purchase_service.dart';
import 'package:gathera/services/theme_service.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart' show Package;

import 'support/fake_firestore.dart';

const String _dataDir = String.fromEnvironment('PROOF_DATA');
const String _icons = String.fromEnvironment('PROOF_ICONS');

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
  final RxBool isPremium = false.obs;
  @override
  final RxBool isReady = true.obs;
  @override
  Future<List<Package>> fetchPackages() async => <Package>[];
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

void main() {
  testWidgets('Home keeps its data after Schedule -> Home tab', (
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

    Get.put<FirestoreService>(FakeFirestoreService(_dataDir));
    Get.put<ThemeService>(_FakeTheme());
    Get.put<PurchaseService>(_FakePurchase());
    CommunityPathService.selectPath(1);
    addTearDown(Get.reset);

    tester.view.physicalSize = const Size(1170, 2532);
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

    await tester.pumpWidget(
      GetMaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppRoutes.home,
        getPages: AppPages.routes,
      ),
    );
    await settle();
    expect(find.text('Welcome Test'), findsOneWidget, reason: 'first Home');
    final HomeController first = Get.find<HomeController>();

    await tester.tap(find.text('Schedule').last);
    await settle(8);
    expect(find.text('Event Schedule'), findsWidgets);

    await tester.tap(find.text('Home').last);
    await settle(8);
    expect(
      find.text('Welcome Test'),
      findsOneWidget,
      reason: 'Home after returning by the tab',
    );
    expect(find.text('Welcome Sarah'), findsNothing);
    // The same, still-open controller: not a second one built and closed again.
    expect(identical(Get.find<HomeController>(), first), true);
    expect(first.isClosed, false);
  });
}
