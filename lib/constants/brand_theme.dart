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

  const BrandTheme(this.isMen);

  /// Resolves from the community path the user was placed in.
  factory BrandTheme.current() => BrandTheme(CommunityPathService.isMensPath);

  String get name => isMen ? AppStrings.brandManEx : AppStrings.brandGalEx;
  String get tagline => isMen ? AppStrings.manExTagline : AppStrings.galExTagline;
  String get about => isMen ? AppStrings.manExAbout : AppStrings.galExAbout;
  String get logo => isMen ? AppAssets.manExLogo : AppAssets.galExLogo;

  /// Photographic backdrop for the brand pages.
  String get background => isMen ? AppAssets.bgManEx : AppAssets.bgGalEx;

  /// Tint laid over [background] on the dark brand intro. Heavy enough that
  /// white body copy stays legible over the photograph.
  Color get introScrim => (isMen ? AppColors.manExBg : AppColors.galExBg)
      .withValues(alpha: 0.80);

  /// Tint laid over [background] on the welcome-aboard page, which uses the
  /// lighter preview ground.
  Color get previewScrim => previewBg.withValues(alpha: 0.86);

  // Dark brand background (used on the "Welcome to MAN.EX/GAL.EX" intro).
  Color get bg => isMen ? AppColors.manExBg : AppColors.galExBg;
  Color get bgDeep => isMen ? AppColors.manExBgDeep : AppColors.galExBgDeep;
  Color get accent => isMen ? AppColors.manExGold : AppColors.galExPink;

  // Welcome-aboard preview screen background + cards.
  Color get previewBg => isMen ? AppColors.manExBg : AppColors.galExCard;
  Color get previewCard => isMen ? AppColors.manExCard : AppColors.white;
  Color get previewCardIconBg => isMen ? AppColors.manExBg : AppColors.galExBg;
  Color get previewCardIcon => isMen ? AppColors.manExGold : AppColors.galExPink;
  Color get previewTitle => isMen ? AppColors.white : AppColors.galExBg;
  Color get previewSubtitle =>
      isMen ? AppColors.white : AppColors.galExBg;
  Color get previewCardTitle =>
      isMen ? AppColors.textPrimary : AppColors.galExBg;

  // Button styling: on dark brand bg the button is the accent; text is dark.
  Color get buttonColor => accent;
  Color get buttonTextColor => isMen ? AppColors.manExBgDeep : AppColors.galExBg;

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
