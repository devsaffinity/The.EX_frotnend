import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_theme.dart';
import 'package:gathera/services/community_path_service.dart';

AppPalette _dark() => AppTheme.dark.extension<AppPalette>()!;

void main() {
  // Order matters: the track is global state that is only ever set once known.
  test('before the track is known, dark mode uses the neutral colors', () {
    expect(CommunityPathService.isKnown, false);
    expect(_dark().accent, AppPalette.dark.accent);
  });

  test('GAL.EX dark mode is burgundy and pink', () {
    CommunityPathService.selectPath(0);
    final AppPalette p = _dark();
    expect(p.isDark, true);
    expect(p.accent, const Color(0xFFF2B8C6)); // pink
    expect(p.navyFill, const Color(0xFF7A1B35)); // burgundy button / badge fill
    expect(p.background, AppPalette.darkGalEx.background);
  });

  test('MAN.EX keeps the standard dark colors', () {
    CommunityPathService.selectPath(1);
    expect(_dark().accent, AppPalette.dark.accent);
  });

  test('light mode is the same for both tracks', () {
    CommunityPathService.selectPath(0);
    final Color galLight = AppTheme.light.extension<AppPalette>()!.background;
    CommunityPathService.selectPath(1);
    expect(AppTheme.light.extension<AppPalette>()!.background, galLight);
  });
}
