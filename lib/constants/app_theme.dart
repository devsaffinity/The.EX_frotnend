import 'package:flutter/material.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_palette.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/services/community_path_service.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(Brightness.light, AppPalette.light);

  /// The dark theme for the signed-in user's track: burgundy and pink on the
  /// GAL.EX side, the app's standard dark colors for MAN.EX and while the
  /// track is not known yet.
  static ThemeData get dark => _build(
    Brightness.dark,
    CommunityPathService.isKnown && !CommunityPathService.isMensPath
        ? AppPalette.darkGalEx
        : AppPalette.dark,
  );

  static ThemeData _build(Brightness brightness, AppPalette palette) {
    final bool isDark = brightness == Brightness.dark;
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AppStrings.fontFamily,
      scaffoldBackgroundColor: palette.background,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      colorScheme: ColorScheme.fromSeed(
        seedColor: isDark ? palette.accent : AppColors.primary,
        brightness: brightness,
        primary: isDark ? palette.accent : AppColors.primary,
        surface: palette.surface,
      ),
      extensions: <ThemeExtension<dynamic>>[palette],
    );
  }
}
