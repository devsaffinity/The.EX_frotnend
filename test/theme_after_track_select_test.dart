import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/services/community_path_service.dart';
import 'package:get/get.dart';

/// Regression: learning the user's track (splash / login) used to replace the
/// light theme with the dark one, so the app turned dark even with the Dark
/// Mode switch off. Seen on a phone: switch off, screens dark.
Widget _app(ThemeMode mode, void Function(BuildContext) onBuild) {
  return GetMaterialApp(
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    themeMode: mode,
    home: Builder(
      builder: (BuildContext context) {
        onBuild(context);
        return const SizedBox();
      },
    ),
  );
}

void main() {
  testWidgets('switch off: selecting a track keeps the app in light mode', (
    WidgetTester tester,
  ) async {
    Brightness? seen;
    await tester.pumpWidget(
      _app(ThemeMode.light, (BuildContext c) => seen = Theme.of(c).brightness),
    );
    CommunityPathService.selectPath(0);
    await tester.pumpAndSettle(); // theme changes animate
    expect(seen, Brightness.light);
  });

  testWidgets('switch on, track learned after start: GAL.EX then MAN.EX', (
    WidgetTester tester,
  ) async {
    AppPalette? seen;
    await tester.pumpWidget(
      _app(
        ThemeMode.dark,
        (BuildContext c) => seen = Theme.of(c).extension<AppPalette>(),
      ),
    );
    CommunityPathService.selectPath(0);
    await tester.pumpAndSettle();
    expect(seen!.accent, AppPalette.darkGalEx.accent);
    // Logging out and in as the other track, in the same session.
    CommunityPathService.selectPath(1);
    await tester.pumpAndSettle();
    expect(seen!.accent, AppPalette.dark.accent);
  });

  testWidgets('switch on: GAL.EX gets its burgundy-and-pink dark palette', (
    WidgetTester tester,
  ) async {
    AppPalette? seen;
    await tester.pumpWidget(
      _app(
        ThemeMode.dark,
        (BuildContext c) => seen = Theme.of(c).extension<AppPalette>(),
      ),
    );
    CommunityPathService.selectPath(0);
    await tester.pumpAndSettle(); // theme changes animate
    expect(seen!.isDark, true);
    expect(seen!.accent, AppPalette.darkGalEx.accent);
  });

  testWidgets('switch on: MAN.EX keeps the standard dark palette', (
    WidgetTester tester,
  ) async {
    AppPalette? seen;
    await tester.pumpWidget(
      _app(
        ThemeMode.dark,
        (BuildContext c) => seen = Theme.of(c).extension<AppPalette>(),
      ),
    );
    CommunityPathService.selectPath(1);
    await tester.pumpAndSettle(); // theme changes animate
    expect(seen!.isDark, true);
    expect(seen!.accent, AppPalette.dark.accent);
  });
}
