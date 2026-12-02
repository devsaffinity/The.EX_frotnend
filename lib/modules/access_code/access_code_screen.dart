import 'package:flutter/material.dart';
import 'package:gathera/constants/app_assets.dart';
import 'package:gathera/constants/app_colors.dart';
import 'package:gathera/constants/app_strings.dart';
import 'package:gathera/constants/brand_theme.dart';
import 'package:gathera/extension/extension.dart';
import 'package:gathera/widgets/app_text_widget.dart';
import 'package:get/get.dart';

import 'access_code_controller.dart';

/// First-login onboarding: a 3-page branded intro
/// (THE.EX → MAN.EX/GAL.EX → Welcome aboard). Gender/community is derived, not
/// chosen, so there is no selection here.
class AccessCodeScreen extends GetView<AccessCodeController> {
  const AccessCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: GetBuilder<AccessCodeController>(
        builder: (AccessCodeController c) {
          return PageView(
            controller: c.pageController,
            onPageChanged: c.onPageChanged,
            physics: const BouncingScrollPhysics(),
            children: <Widget>[
              const _TheExIntroPage(),
              _BrandIntroPage(key: ValueKey<bool>(BrandTheme.current().isMen)),
              _WelcomeAboardPage(
                key: ValueKey<bool>(BrandTheme.current().isMen),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Page 1 — Welcome to THE.EX (what the platform is)
// ---------------------------------------------------------------------------
class _TheExIntroPage extends GetView<AccessCodeController> {
  const _TheExIntroPage();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.theExCream,
        image: DecorationImage(
          image: AssetImage(AppAssets.bgTheEx),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            AppColors.theExCream.withValues(alpha: 0.34),
            BlendMode.srcOver,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: context.symmetricPadding(horizontal: 0.07, vertical: 0.02),
          child: Column(
            children: <Widget>[
              Expanded(
                child: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints c) =>
                      SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: c.maxHeight),
                          child: IntrinsicHeight(
                            child: Column(
                              children: <Widget>[
                                SizedBox(height: context.hp(0.02)),
                                Image.asset(
                                  AppAssets.theExLogo,
                                  height: context.hp(0.09),
                                  fit: BoxFit.contain,
                                ),
                                SizedBox(height: context.hp(0.014)),
                                AppTextWidget(
                                  AppStrings.theExTagline,
                                  fontSize: context.sp(0.028),
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.theExNavy,
                                  textAlign: TextAlign.center,
                                  letterSpacing: 1.2,
                                ),
                                const Spacer(flex: 3),
                                AppTextWidget(
                                  AppStrings.welcomeToPrefix,
                                  fontSize: context.sp(0.06),
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.theExNavy,
                                  textAlign: TextAlign.center,
                                ),
                                _twoToneBrand(
                                  context,
                                  'THE',
                                  '.EX',
                                  AppColors.theExNavy,
                                  AppColors.theExRose,
                                  context.sp(0.09),
                                ),
                                SizedBox(height: context.hp(0.024)),
                                AppTextWidget(
                                  AppStrings.theExAbout,
                                  fontSize: context.sp(0.036),
                                  color: AppColors.theExNavy,
                                  textAlign: TextAlign.center,
                                  height: 1.5,
                                ),
                                const Spacer(flex: 4),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Expanded(
                                      child: _Pillar(
                                        icon: Icons.groups_rounded,
                                        label: AppStrings.pillarPeople,
                                        sub: AppStrings.pillarPeopleSub,
                                        circleColor: AppColors.theExRose,
                                        iconColor: AppColors.white,
                                        labelColor: AppColors.theExNavy,
                                      ),
                                    ),
                                    Expanded(
                                      child: _Pillar(
                                        icon: Icons.menu_book_rounded,
                                        label: AppStrings.pillarPurpose,
                                        sub: AppStrings.pillarPurposeSub,
                                        circleColor: AppColors.theExNavy,
                                        iconColor: AppColors.white,
                                        labelColor: AppColors.theExNavy,
                                      ),
                                    ),
                                    Expanded(
                                      child: _Pillar(
                                        icon: Icons.trending_up_rounded,
                                        label: AppStrings.pillarProcess,
                                        sub: AppStrings.pillarProcessSub,
                                        circleColor: AppColors.subscriptionGold,
                                        iconColor: AppColors.white,
                                        labelColor: AppColors.theExNavy,
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(flex: 1),
                              ],
                            ),
                          ),
                        ),
                      ),
                ),
              ),
              SizedBox(height: context.hp(0.012)),
              _GetStartedButton(
                color: AppColors.theExNavy,
                textColor: AppColors.white,
                onTap: controller.next,
              ),
              SizedBox(height: context.hp(0.01)),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Page 2 — Welcome to MAN.EX / GAL.EX (the user's community)
// ---------------------------------------------------------------------------
class _BrandIntroPage extends GetView<AccessCodeController> {
  const _BrandIntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    final BrandTheme brand = BrandTheme.current();
    final String prefix = brand.name.split('.').first; // MAN / GAL
    return Container(
      decoration: BoxDecoration(
        color: brand.bgDeep,
        image: DecorationImage(
          image: AssetImage(brand.background),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: <Widget>[
          // Lift the plate's styled header so the tagline reads on it, fading
          // out before the panel so the panel keeps its depth. Sits under the
          // content so it never washes out the type itself.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: <Color>[
                    AppColors.white.withValues(alpha: 0.28),
                    AppColors.white.withValues(alpha: 0.28),
                    Colors.transparent,
                  ],
                  stops: const <double>[0.0, 0.18, 0.38],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: context.symmetricPadding(
                horizontal: 0.07,
                vertical: 0.02,
              ),
              child: Column(
                children: <Widget>[
                  // Spread the three groups over the page the way the design
                  // does — lockup on the header, heading and copy on the panel,
                  // pillars just above the button — instead of stacking them at
                  // the top. The weighted spacers keep the heading clear of the
                  // plate's light header. Scrolls when the screen is too short.
                  Expanded(
                    child: LayoutBuilder(
                      builder: (BuildContext context, BoxConstraints c) =>
                          SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: c.maxHeight,
                              ),
                              child: IntrinsicHeight(
                                child: Column(
                                  children: <Widget>[
                                    SizedBox(height: context.hp(0.02)),
                                    Image.asset(
                                      brand.logo,
                                      height: context.hp(0.09),
                                      fit: BoxFit.contain,
                                    ),
                                    SizedBox(height: context.hp(0.016)),
                                    AppTextWidget(
                                      brand.tagline,
                                      fontSize: context.sp(0.028),
                                      fontWeight: FontWeight.w600,
                                      color: brand.taglineOnHeader,
                                      textAlign: TextAlign.center,
                                      letterSpacing: 1.2,
                                    ),
                                    // Both plates carry their panel well down
                                    // the frame — MAN.EX's navy on a diagonal,
                                    // GAL.EX's burgundy below a pale satin
                                    // fold. Measured against each plate, the
                                    // heading drops onto the panel instead of
                                    // straddling the edge above it.
                                    SizedBox(
                                      height: context.hp(
                                        brand.isMen ? 0.215 : 0.23,
                                      ),
                                    ),
                                    AppTextWidget(
                                      AppStrings.welcomeToPrefix,
                                      fontSize: context.sp(0.06),
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.white,
                                      textAlign: TextAlign.center,
                                    ),
                                    _twoToneBrand(
                                      context,
                                      prefix,
                                      '.EX',
                                      brand.accent,
                                      AppColors.white,
                                      context.sp(0.095),
                                    ),
                                    SizedBox(height: context.hp(0.024)),
                                    AppTextWidget(
                                      brand.about,
                                      fontSize: context.sp(0.036),
                                      color: AppColors.white,
                                      textAlign: TextAlign.center,
                                      height: 1.5,
                                    ),
                                    const Spacer(flex: 4),
                                    Row(
                                      children: brand.pillars
                                          .map(
                                            (BrandPillar p) => Expanded(
                                              child: _Pillar(
                                                icon: p.icon,
                                                label: p.label,
                                                circleColor: brand.accent
                                                    .withValues(alpha: 0.15),
                                                iconColor: brand.accent,
                                                labelColor: AppColors.white,
                                                outlined: true,
                                                outlineColor: brand.accent,
                                              ),
                                            ),
                                          )
                                          .toList(),
                                    ),
                                    const Spacer(flex: 1),
                                  ],
                                ),
                              ),
                            ),
                          ),
                    ),
                  ),
                  SizedBox(height: context.hp(0.012)),
                  _GetStartedButton(
                    color: brand.buttonColor,
                    textColor: brand.buttonTextColor,
                    onTap: controller.next,
                  ),
                  SizedBox(height: context.hp(0.01)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Page 3 — Welcome aboard (feature preview), themed per community
// ---------------------------------------------------------------------------
class _WelcomeAboardPage extends GetView<AccessCodeController> {
  const _WelcomeAboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final BrandTheme brand = BrandTheme.current(dark: context.palette.isDark);
    return Container(
      decoration: BoxDecoration(
        color: brand.previewBg,
        image: DecorationImage(
          image: AssetImage(brand.previewBackground),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: <Widget>[
          // MAN.EX reuses the intro plate, whose panel starts lower than this
          // screen's copy does — white type would land on the light header.
          // Bring the panel up to just under the logo, as the client's design
          // has it. GAL.EX has its own pale plate and needs no help.
          // MAN.EX's plate puts a dark book top-left, exactly where the mark
          // now sits, so lift that band enough for the wordmark to read.
          if (brand.isMen)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(-0.75, -0.92),
                    radius: 0.62,
                    colors: <Color>[
                      AppColors.white.withValues(alpha: 0.88),
                      AppColors.white.withValues(alpha: 0.55),
                      Colors.transparent,
                    ],
                    stops: const <double>[0.0, 0.45, 1.0],
                  ),
                ),
              ),
            ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: brand.usesDarkPlate
                    // Lift the dark panel (navy for MAN.EX, burgundy for GAL.EX
                    // in dark mode) to just under the logo so the white
                    // heading never lands on the plate's light header.
                    ? LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          Colors.transparent,
                          Colors.transparent,
                          brand.previewBg.withValues(alpha: 0.97),
                          brand.previewBg,
                        ],
                        // The GAL.EX heading sits higher than MAN.EX's, so its
                        // burgundy panel starts a little earlier.
                        stops: brand.isMen
                            ? const <double>[0.0, 0.14, 0.26, 0.45]
                            : const <double>[0.0, 0.11, 0.185, 0.40],
                      )
                    // GAL.EX keeps its pale plate, but the roses behind the
                    // heading are busy enough to swallow the burgundy type.
                    : LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          AppColors.white.withValues(alpha: 0.55),
                          AppColors.white.withValues(alpha: 0.40),
                          Colors.transparent,
                        ],
                        stops: const <double>[0.0, 0.22, 0.38],
                      ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: context.symmetricPadding(
                horizontal: 0.055,
                vertical: 0.02,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: context.hp(0.01)),
                  Image.asset(
                    brand.logo,
                    height: context.hp(0.095),
                    fit: BoxFit.contain,
                  ),
                  SizedBox(height: context.hp(0.018)),
                  AppTextWidget(
                    controller.firstName.isEmpty
                        ? '${AppStrings.welcomeAboard}!'
                        : '${AppStrings.welcomeAboard}, ${controller.firstName}!',
                    fontSize: context.sp(0.058),
                    fontWeight: FontWeight.w700,
                    color: brand.previewTitle,
                  ),
                  SizedBox(height: context.hp(0.006)),
                  AppTextWidget(
                    '${AppStrings.welcomePreviewInsidePrefix} ${brand.name}',
                    fontSize: context.sp(0.034),
                    color: brand.previewSubtitle,
                  ),
                  SizedBox(height: context.hp(0.024)),
                  // Spread the cards across the space between the subtitle
                  // and the button, as the design does, rather than stacking
                  // them at the top and leaving a dead band above the button.
                  // Still scrolls on short screens.
                  Expanded(
                    child: LayoutBuilder(
                      builder: (BuildContext context, BoxConstraints c) =>
                          SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                minHeight: c.maxHeight,
                              ),
                              child: IntrinsicHeight(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: <Widget>[
                                    _PreviewCard(
                                      brand: brand,
                                      icon: Icons.campaign_rounded,
                                      title:
                                          AppStrings.previewAnnouncementsTitle,
                                      body: AppStrings.previewAnnouncementsBody,
                                    ),
                                    _PreviewCard(
                                      brand: brand,
                                      icon: Icons.groups_rounded,
                                      title: AppStrings.previewCommunityTitle,
                                      body: AppStrings.previewCommunityBody,
                                    ),
                                    _PreviewCard(
                                      brand: brand,
                                      icon: Icons.menu_book_rounded,
                                      title: AppStrings.previewContentTitle,
                                      body: AppStrings.previewContentBody,
                                    ),
                                    _PreviewCard(
                                      brand: brand,
                                      icon: Icons.event_rounded,
                                      title: AppStrings.previewScheduleTitle,
                                      body: AppStrings.previewScheduleBody,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                    ),
                  ),
                  SizedBox(height: context.hp(0.016)),
                  Obx(
                    () => _GetStartedButton(
                      color: brand.buttonColor,
                      textColor: brand.buttonTextColor,
                      busy: controller.isSaving.value,
                      onTap: controller.finish,
                    ),
                  ),
                  SizedBox(height: context.hp(0.006)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared pieces
// ---------------------------------------------------------------------------
Widget _twoToneBrand(
  BuildContext context,
  String first,
  String second,
  Color firstColor,
  Color secondColor,
  double size,
) {
  return Text.rich(
    TextSpan(
      children: <TextSpan>[
        TextSpan(
          text: first,
          style: TextStyle(color: firstColor),
        ),
        TextSpan(
          text: second,
          style: TextStyle(color: secondColor),
        ),
      ],
      style: TextStyle(
        fontFamily: AppStrings.fontFamily,
        fontSize: size,
        fontWeight: FontWeight.w800,
        height: 1.05,
      ),
    ),
    textAlign: TextAlign.center,
  );
}

class _Pillar extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? sub;
  final Color circleColor;
  final Color iconColor;
  final Color labelColor;
  final bool outlined;
  final Color? outlineColor;

  const _Pillar({
    required this.icon,
    required this.label,
    required this.circleColor,
    required this.iconColor,
    required this.labelColor,
    this.sub,
    this.outlined = false,
    this.outlineColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          width: context.wp(0.14),
          height: context.wp(0.14),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: circleColor,
            border: outlined && outlineColor != null
                ? Border.all(color: outlineColor!, width: 1.4)
                : null,
          ),
          child: Icon(icon, color: iconColor, size: context.wp(0.07)),
        ),
        SizedBox(height: context.hp(0.008)),
        AppTextWidget(
          label,
          fontSize: context.sp(0.03),
          fontWeight: FontWeight.w700,
          color: labelColor,
          textAlign: TextAlign.center,
          letterSpacing: 1,
        ),
        if (sub != null) ...<Widget>[
          SizedBox(height: context.hp(0.002)),
          AppTextWidget(
            sub!,
            fontSize: context.sp(0.022),
            fontWeight: FontWeight.w500,
            color: labelColor.withValues(alpha: 0.8),
            textAlign: TextAlign.center,
            height: 1.2,
          ),
        ],
      ],
    );
  }
}

class _PreviewCard extends StatelessWidget {
  final BrandTheme brand;
  final IconData icon;
  final String title;
  final String body;

  const _PreviewCard({
    required this.brand,
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: context.hp(0.005)),
      padding: context.symmetricPadding(horizontal: 0.04, vertical: 0.026),
      decoration: BoxDecoration(
        color: brand.previewCard,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: context.wp(0.13),
            height: context.wp(0.13),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: brand.previewCardIconBg,
            ),
            child: Icon(
              icon,
              color: brand.previewCardIcon,
              size: context.wp(0.065),
            ),
          ),
          SizedBox(width: context.wp(0.035)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                AppTextWidget(
                  title,
                  fontSize: context.sp(0.042),
                  fontWeight: FontWeight.w700,
                  color: brand.previewCardTitle,
                ),
                SizedBox(height: context.hp(0.004)),
                AppTextWidget(
                  body,
                  fontSize: context.sp(0.03),
                  color: brand.previewCardBody,
                  height: 1.3,
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: brand.previewCardTitle,
            size: context.wp(0.06),
          ),
        ],
      ),
    );
  }
}

class _GetStartedButton extends StatelessWidget {
  final Color color;
  final Color textColor;
  final bool busy;
  final VoidCallback onTap;

  const _GetStartedButton({
    required this.color,
    required this.textColor,
    required this.onTap,
    this.busy = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: context.hp(0.066),
      child: ElevatedButton(
        onPressed: busy ? null : onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          disabledBackgroundColor: color.withValues(alpha: 0.6),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
        ),
        child: busy
            ? SizedBox(
                width: context.wp(0.05),
                height: context.wp(0.05),
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  AppTextWidget(
                    AppStrings.getStarted,
                    fontSize: context.sp(0.041),
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                  SizedBox(width: context.wp(0.02)),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: textColor,
                    size: context.wp(0.05),
                  ),
                ],
              ),
      ),
    );
  }
}
