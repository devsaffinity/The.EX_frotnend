import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF3C459B);
  static const Color bg_color = Color(0xFF1D2F43);
  static const Color textPrimary = Color(0xFF2B2D33);
  static const Color textSecondary = Color(0xFF6C7280);
  static const Color white = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE9EAF3);
  static const Color whiteSoft = Color(0xFFF6F7FB);
  static const Color cardBackground = Color(0xFFF7F8FF);
  static const Color selectedCardBackground = Color(0xFFF3F4FF);
  static const Color overlay = Color(0x80000000);
  static const Color pink = Color(0xFFE91E63);
  static const Color blueAccent = Color(0xFF1DA1F2);
  static const Color scaffoldBackground = Color(0xFFFFFFFF);
  static const Color softBlue = Color(0xFFDDE2FF);
  static const Color softText = Color(0xFF858CAA);
  static const Color divider = Color(0xFFF0F1F7);
  static const Color greenAccent = Color(0xFF70D36B);
  static const Color warning = Color(0xFFFFC857);
  static const Color softCoral = Color(0xFFEB8181);
  static const Color dustyRose = Color(0xFFD88C8C);
  static const Color softCoralBackground = Color(0xFFFFF4F4);
  static const Color softSkyBackground = Color(0xFFF1F9FF);
  static const Color skyBlue = Color(0xFF3A86C6);
  static const Color softGreenBackground = Color(0xFFE8FFF0);
  static const Color successGreen = Color(0xFF22C55E);
  static const Color softYellowBackground = Color(0xFFFFF8E2);
  static const Color warmYellowBorder = Color(0xFFE2B637);
  static const Color warmYellow = Color(0xFFE0A600);
  static const Color softYellowSurface = Color(0xFFFFFDF4);
  static const Color softSkyBorder = Color(0xFFC5DDF7);
  static const Color softCoralBorder = Color(0xFFF4D4D4);
  static const Color authButtonStart = Color(0xFFFA6A68);
  static const Color authButtonEnd = Color(0xFFC64E4C);
  static const Color actionNavy = Color(0xFF1D2F43);
  static const Color subscriptionGradientEnd = Color(0xFFFFE6E6);
  static const Color subscriptionGold = Color(0xFFC9A84C);
  static const Color softCream = Color(0xFFFCFAF3);

  // ---- Brand palettes (onboarding: THE.EX / MAN.EX / GAL.EX) --------------
  // MAN.EX — navy + gold.
  static const Color manExBg = Color(0xFF0E1B33);
  static const Color manExBgDeep = Color(0xFF0A1428);
  static const Color manExGold = Color(0xFFC9A84C);

  /// Darker gold for the tagline, which sits on the plate's light header
  /// where [manExGold] has too little contrast.
  static const Color manExGoldDeep = Color(0xFF8A6A1C);
  static const Color manExCard = Color(0xFFF7F1E1);
  // GAL.EX — maroon + pink.
  static const Color galExBg = Color(0xFF5E1226);
  static const Color galExBgDeep = Color(0xFF470D1D);
  static const Color galExPink = Color(0xFFF2B8C6);
  static const Color galExCard = Color(0xFFFBE9EE);
  // THE.EX — cream + navy + rose (the "what is THE.EX" section).
  static const Color theExCream = Color(0xFFF2ECE3);
  static const Color theExNavy = Color(0xFF12233F);
  static const Color theExRose = Color(0xFFC98A86);
  static const LinearGradient authButtonGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: <Color>[authButtonStart, authButtonEnd],
  );
  static const LinearGradient subscriptionGradient = LinearGradient(
    begin: Alignment(-0.32, -0.95),
    end: Alignment(1.0, 1.25),
    colors: <Color>[dustyRose, subscriptionGradientEnd],
  );
}
