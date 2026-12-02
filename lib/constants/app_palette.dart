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

  /// When set, pastel fills turned dark by [tint] are pulled toward this hue
  /// (GAL.EX: rose / burgundy) so they match the track instead of keeping
  /// their own (olive from cream, navy from pale blue).
  final double? tintHue;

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
    this.tintHue,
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
    // Pastel fills turn navy, not olive: this is the MAN.EX / standard dark.
    tintHue: 228,
  );

  /// Dark mode on the GAL.EX side: burgundy-black surfaces with pink accents
  /// (the women's track colors, see `TrackTheme`).
  static const AppPalette darkGalEx = AppPalette(
    isDark: true,
    background: Color(0xFF140A0E),
    surface: Color(0xFF1F1117),
    surfaceSoft: Color(0xFF2B1920),
    card: Color(0xFF241319),
    cardSelected: Color(0xFF35202A),
    softFill: Color(0xFF3A1F2B),
    textPrimary: Color(0xFFF5ECEF),
    textSecondary: Color(0xFFB7A2AA),
    border: Color(0xFF3A242C),
    divider: Color(0xFF2E1C23),
    accent: Color(0xFFF2B8C6),
    onAccent: Color(0xFF3A0B19),
    navy: Color(0xFFF2B8C6),
    navyFill: Color(0xFF7A1B35),
    primary: Color(0xFFEFA9BC),
    primaryFill: Color(0xFF8A2442),
    navInactive: Color(0xFF7A6169),
    shadow: Color(0x66000000),
    tintHue: 345,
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
    double hue = hsl.hue;
    final double? target = tintHue;
    if (target != null) {
      // Move most of the way toward the track hue along the shorter arc.
      final double delta = ((target - hue + 540) % 360) - 180;
      hue = (hue + delta * 0.9) % 360;
    }
    return hsl
        .withHue(hue)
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
    double? tintHue,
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
      tintHue: tintHue ?? this.tintHue,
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
      tintHue: t < 0.5 ? tintHue : other.tintHue,
    );
  }
}
