import 'package:flutter/material.dart';

/// Token desain terpusat mengikuti APP SHEET `achromatic-ledger` (seed 277111305)
/// TEMA TERANG TUNGGAL — bersih, mudah dibaca, tanpa warna mencolok di krom:
/// - Ground `#F8F8F8`, Surface `#FFFFFF`, Border 1 dp `#E8E8E8`
/// - Tombol utama charcoal pekat `#171B1C` dengan label putih
/// - SATU hue data hijau segar dalam `#1E6B45` (kontras >= 6.0:1 di putih & ground)
class AppTokens {
  AppTokens._();

  // Ground & Surface (satu tema terang saja)
  static const Color ground = Color(0xFFF8F8F8);
  static const Color background = ground;
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFEEEEEE);
  static const Color raised = Color(0xFFEEEEEE);
  static const Color activeNavPill = Color(0xFFEEEEEE);

  // Borders & Rules (1 dp)
  static const Color border = Color(0xFFE8E8E8);
  static const Color rule = Color(0xFFF0F0F0);
  static const Color controlBorder = Color(0xFFD4D4D4);
  static const Color gridLine = Color(0xFFEAEAEA);

  // Text (kontras >= 4.5:1 pada white dan #F8F8F8)
  static const Color textPrimary = Color(0xFF111111);
  static const Color textSecondary = Color(0xFF555555);
  static const Color textFaint = Color(0xFF666666);

  // Actions (charcoal pekat) & One Data Hue (hijau segar dalam)
  static const Color primary = Color(0xFF171B1C);
  static const Color primaryInk = Color(0xFFFFFFFF);
  static const Color primaryLight = Color(0xFFEEEEEE);
  static const Color primaryDark = Color(0xFF111111);
  static const Color dataHue = Color(0xFF1E6B45);
  static const Color dataHueTint = Color(0xFFE6F2EC);

  // Semantic Status (pale pill + dark ink >= 4.5:1)
  static const Color positive = Color(0xFF1E6B45);
  static const Color success = positive;
  static const Color successBg = Color(0xFFDCFAE5);
  static const Color successInk = Color(0xFF04250E);

  static const Color negative = Color(0xFFC4242A);
  static const Color danger = negative;
  static const Color dangerBg = Color(0xFFFFEDEA);
  static const Color dangerInk = Color(0xFF831C1E);

  static const Color warning = Color(0xFF92400E);
  static const Color warningBg = Color(0xFFFFFBEB);
  static const Color warningBorder = Color(0xFFFDE68A);

  static const Color info = dataHue;
  static const Color infoBg = dataHueTint;

  static const Color neutralDeviation = Color(0xFF555555);
  static const Color neutralDeviationBg = Color(0xFFEEEEEE);

  // Typography (Geist lokal, tabular figures)
  static const String fontFamily = 'Geist';
  static const double fsTitle = 22.0;
  static const double fsKpi = 28.0;
  static const double fsSection = 16.0;
  static const double fsBody = 14.0;
  static const double fsSmall = 12.0;
  static const double fsMin = 11.0;

  // Spacing (basis 4 dp, rapat)
  static const double spaceXs = 4.0;
  static const double spaceSm = 8.0;
  static const double spaceMd = 12.0;
  static const double spaceLg = 16.0;
  static const double spaceXl = 24.0;

  // Radius
  static const double radiusSm = 4.0;
  static const double radiusControl = 6.0;
  static const double radiusMd = 8.0;
  static const double radiusLg = 12.0;

  // Touch & Control Heights
  static const double controlHeight = 44.0;
  static const double minTouchTarget = 48.0;
}

@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  final Color ground;
  final Color surface;
  final Color raised;
  final Color border;
  final Color rule;
  final Color textPrimary;
  final Color textMuted;
  final Color dataHue;
  final Color positive;
  final Color negative;

  const AppColorsExtension({
    required this.ground,
    required this.surface,
    required this.raised,
    required this.border,
    required this.rule,
    required this.textPrimary,
    required this.textMuted,
    required this.dataHue,
    required this.positive,
    required this.negative,
  });

  static const light = AppColorsExtension(
    ground: AppTokens.ground,
    surface: AppTokens.surface,
    raised: AppTokens.raised,
    border: AppTokens.border,
    rule: AppTokens.rule,
    textPrimary: AppTokens.textPrimary,
    textMuted: AppTokens.textSecondary,
    dataHue: AppTokens.dataHue,
    positive: AppTokens.positive,
    negative: AppTokens.negative,
  );

  @override
  AppColorsExtension copyWith({
    Color? ground,
    Color? surface,
    Color? raised,
    Color? border,
    Color? rule,
    Color? textPrimary,
    Color? textMuted,
    Color? dataHue,
    Color? positive,
    Color? negative,
  }) {
    return AppColorsExtension(
      ground: ground ?? this.ground,
      surface: surface ?? this.surface,
      raised: raised ?? this.raised,
      border: border ?? this.border,
      rule: rule ?? this.rule,
      textPrimary: textPrimary ?? this.textPrimary,
      textMuted: textMuted ?? this.textMuted,
      dataHue: dataHue ?? this.dataHue,
      positive: positive ?? this.positive,
      negative: negative ?? this.negative,
    );
  }

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      ground: Color.lerp(ground, other.ground, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      raised: Color.lerp(raised, other.raised, t)!,
      border: Color.lerp(border, other.border, t)!,
      rule: Color.lerp(rule, other.rule, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      dataHue: Color.lerp(dataHue, other.dataHue, t)!,
      positive: Color.lerp(positive, other.positive, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
    );
  }
}
