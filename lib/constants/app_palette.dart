import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gathera/constants/app_colors.dart';

/// Theme-aware colors, read through `context.palette`.
///
/// The light palette deliberately reuses the existing [AppColors] values so
/// every screen looks identical in light mode. Tokens come in two flavours
/// where one [AppColors] constant served two roles:
///  * `navy` / `primary` are used for text, icons and borders and turn light
///    in dark mode so they stay readable on dark surfaces.
///  * `navyFill` / `primaryFill` are used for buttons and badges that carry
///    white content, so they stay a saturated mid-tone in dark mode.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final bool isDark;

  /// Scaffold / page background.
  final Color background;

  /// Cards, dialogs, bottom bar.
  final Color surface;

  /// Subtle fills: avatar placeholders, chips, icon circles.
  final Color surfaceSoft;

  /// Slightly tinted card fills.
  final Color card;
  final Color cardSelected;

  /// Soft blue chip / badge fill.
  final Color softFill;

  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color divider;

  /// Brand accent used for active icons, primary buttons and switches.
  final Color accent;

  /// Content drawn on top of [accent].
  final Color onAccent;

  /// Navy / indigo used as text, icon and border color.
  final Color navy;

  /// Navy used as a button or badge fill (carries white content).
  final Color navyFill;

  /// Primary brand color as text, icon and border color.
  final Color primary;

  /// Primary brand color as a fill (carries white content).
  final Color primaryFill;

  /// Inactive bottom-nav icon and label.
  final Color navInactive;

  /// Drop shadow under raised surfaces.
  final Color shadow;

  const AppPalette({
    required this.isDark,
    required this.background,
    required this.surface,
    required this.surfaceSoft,
    required this.card,
    required this.cardSelected,
    required this.softFill,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.divider,
    required this.accent,
    required this.onAccent,
    required this.navy,
    required this.navyFill,
    required this.primary,
    required this.primaryFill,
    required this.navInactive,
    required this.shadow,
  });

  static const AppPalette light = AppPalette(
    isDark: false,
    background: AppColors.white,
    surface: AppColors.white,
    surfaceSoft: AppColors.whiteSoft,
    card: AppColors.cardBackground,
    cardSelected: AppColors.selectedCardBackground,
    softFill: AppColors.softBlue,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    border: AppColors.border,
    divider: AppColors.divider,
    accent: AppColors.actionNavy,
    onAccent: AppColors.white,
    navy: AppColors.actionNavy,
    navyFill: AppColors.actionNavy,
    primary: AppColors.primary,
    primaryFill: AppColors.primary,
    navInactive: Color(0xFFC8CCD2),
    shadow: Color(0x0F101840),
  );

  static const AppPalette dark = AppPalette(
    isDark: true,
    background: Color(0xFF10131A),
    surface: Color(0xFF1A1E28),
    surfaceSoft: Color(0xFF252A38),
    card: Color(0xFF1E2330),
    cardSelected: Color(0xFF282F44),
    softFill: Color(0xFF2A3050),
    textPrimary: Color(0xFFECEEF5),
    textSecondary: Color(0xFF9AA1B5),
    border: Color(0xFF2C3242),
    divider: Color(0xFF262B39),
    accent: Color(0xFF9BA7FF),
    onAccent: Color(0xFF10131A),
    navy: Color(0xFF9BA7FF),
    navyFill: Color(0xFF3A4590),
    primary: Color(0xFF8E9BFF),
    primaryFill: Color(0xFF3C459B),
    navInactive: Color(0xFF5E6578),
    shadow: Color(0x66000000),
  );

  /// Palette of the active theme, for code that has no BuildContext (controllers).
  static AppPalette get current =>
      Get.theme.extension<AppPalette>() ?? AppPalette.light;

  /// Maps a light, pastel fill to a dark tinted equivalent that keeps its hue.
  /// In light mode the color is returned unchanged.
  Color tint(Color lightColor) {
    if (!isDark) {
      return lightColor;
    }
    final HSLColor hsl = HSLColor.fromColor(lightColor);
    return hsl
        .withLightness(0.19)
        .withSaturation((hsl.saturation * 0.55).clamp(0.0, 0.35))
        .toColor()
        .withValues(alpha: lightColor.a);
  }

  @override
  AppPalette copyWith({
    bool? isDark,
    Color? background,
    Color? surface,
    Color? surfaceSoft,
    Color? card,
    Color? cardSelected,
    Color? softFill,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
    Color? divider,
    Color? accent,
    Color? onAccent,
    Color? navy,
    Color? navyFill,
    Color? primary,
    Color? primaryFill,
    Color? navInactive,
    Color? shadow,
  }) {
    return AppPalette(
      isDark: isDark ?? this.isDark,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceSoft: surfaceSoft ?? this.surfaceSoft,
      card: card ?? this.card,
      cardSelected: cardSelected ?? this.cardSelected,
      softFill: softFill ?? this.softFill,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      navy: navy ?? this.navy,
      navyFill: navyFill ?? this.navyFill,
      primary: primary ?? this.primary,
      primaryFill: primaryFill ?? this.primaryFill,
      navInactive: navInactive ?? this.navInactive,
      shadow: shadow ?? this.shadow,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) {
      return this;
    }
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      isDark: t < 0.5 ? isDark : other.isDark,
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      surfaceSoft: mix(surfaceSoft, other.surfaceSoft),
      card: mix(card, other.card),
      cardSelected: mix(cardSelected, other.cardSelected),
      softFill: mix(softFill, other.softFill),
      textPrimary: mix(textPrimary, other.textPrimary),
      textSecondary: mix(textSecondary, other.textSecondary),
      border: mix(border, other.border),
      divider: mix(divider, other.divider),
      accent: mix(accent, other.accent),
      onAccent: mix(onAccent, other.onAccent),
      navy: mix(navy, other.navy),
      navyFill: mix(navyFill, other.navyFill),
      primary: mix(primary, other.primary),
      primaryFill: mix(primaryFill, other.primaryFill),
      navInactive: mix(navInactive, other.navInactive),
      shadow: mix(shadow, other.shadow),
    );
  }
}
