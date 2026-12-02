import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/services/community_path_service.dart';

/// A single pillar shown on the brand intro (e.g. BUILD / GROW / LEAD).
class BrandPillar {
  final IconData icon;
  final String label;
  const BrandPillar(this.icon, this.label);
}

/// Per-community branding (MAN.EX for men, GAL.EX for women) used across the
/// onboarding intro and welcome-aboard screens.
class BrandTheme {
  final bool isMen;

  /// Dark mode is on. MAN.EX's pages are navy already; GAL.EX's welcome-aboard
  /// page is pale marble in light mode and burgundy in dark mode.
  final bool dark;

  const BrandTheme(this.isMen, {this.dark = false});

  /// Resolves from the community path the user was placed in.
  factory BrandTheme.current({bool dark = false}) =>
      BrandTheme(CommunityPathService.isMensPath, dark: dark);

  /// The welcome-aboard page sits on a dark panel: always for MAN.EX, and for
  /// GAL.EX in dark mode.
  bool get usesDarkPlate => isMen || dark;

  String get name => isMen ? AppStrings.brandManEx : AppStrings.brandGalEx;
  String get tagline =>
      isMen ? AppStrings.manExTagline : AppStrings.galExTagline;
  String get about => isMen ? AppStrings.manExAbout : AppStrings.galExAbout;
  String get logo => isMen ? AppAssets.manExLogo : AppAssets.galExLogo;

  /// Backdrop for the "Welcome to MAN.EX / GAL.EX" intro. These are the
  /// client's own plates: a light styled header over the brand-coloured panel
  /// the body copy sits on, so they need no scrim.
  String get background => isMen ? AppAssets.bgManEx : AppAssets.bgGalEx;

  /// Backdrop for the welcome-aboard page. MAN.EX reuses the navy plate;
  /// GAL.EX uses the pale marble one its design calls for.
  String get previewBackground => isMen
      ? AppAssets.bgManEx
      : (dark ? AppAssets.bgGalEx : AppAssets.bgGalExLight);

  /// Gap between the tagline and the heading on the brand intro. The two
  /// plates break from header to panel at slightly different heights, so this
  /// is what keeps the white heading off the light styled header.
  double get headingTopGap => isMen ? 0.125 : 0.175;

  /// Tagline colour on the brand intro. It sits on the plate's light styled
  /// header, so the light accent has too little contrast there.
  Color get taglineOnHeader =>
      isMen ? AppColors.manExGoldDeep : AppColors.galExBg;

  // Dark brand background (used on the "Welcome to MAN.EX/GAL.EX" intro).
  Color get bg => isMen ? AppColors.manExBg : AppColors.galExBg;
  Color get bgDeep => isMen ? AppColors.manExBgDeep : AppColors.galExBgDeep;
  Color get accent => isMen ? AppColors.manExGold : AppColors.galExPink;

  // Welcome-aboard preview screen background + cards.
  Color get previewBg => isMen
      ? AppColors.manExBg
      : (dark ? AppColors.galExBg : AppColors.galExCard);
  Color get previewCard => isMen
      ? AppColors.manExCard
      : (dark ? const Color(0xFF2F0F1B) : AppColors.white);
  Color get previewCardIconBg => isMen ? AppColors.manExBg : AppColors.galExBg;
  Color get previewCardIcon =>
      isMen ? AppColors.manExGold : AppColors.galExPink;
  Color get previewTitle => isMen || dark ? AppColors.white : AppColors.galExBg;
  Color get previewSubtitle => isMen
      ? AppColors.white
      : (dark ? AppColors.galExCard : AppColors.galExBg);
  Color get previewCardTitle => isMen
      ? AppColors.textPrimary
      : (dark ? AppColors.white : AppColors.galExBg);

  /// Body text on a preview card.
  Color get previewCardBody => isMen
      ? AppColors.textSecondary
      : (dark ? const Color(0xFFD9BEC7) : AppColors.textSecondary);

  // Button styling: on dark brand bg the button is the accent; text is dark.
  Color get buttonColor => accent;
  Color get buttonTextColor =>
      isMen ? AppColors.manExBgDeep : AppColors.galExBg;

  List<BrandPillar> get pillars => isMen
      ? const <BrandPillar>[
          BrandPillar(Icons.fitness_center_rounded, AppStrings.pillarBuild),
          BrandPillar(Icons.terrain_rounded, AppStrings.pillarGrow),
          BrandPillar(Icons.groups_rounded, AppStrings.pillarLead),
        ]
      : const <BrandPillar>[
          BrandPillar(Icons.favorite_border_rounded, AppStrings.pillarHeal),
          BrandPillar(Icons.local_florist_rounded, AppStrings.pillarGrow),
          BrandPillar(Icons.spa_rounded, AppStrings.pillarBloom),
        ];
}
