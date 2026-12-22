import 'package:flutter/material.dart';

/// Token desain terpusat mengikuti APP SHEET — Achromatic ledger (seed 457330982)
/// dan references/app-screens.md. Semua warna dan ukuran diambil dari sini.
class AppTokens {
  AppTokens._();

  // Ground & Surface (light only)
  static const Color ground = Color(0xFFF8F8F8);
  static const Color background = ground;
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFEEEEEE);
  static const Color raised = Color(0xFFEEEEEE);
  static const Color activeNavPill = Color(0xFFEEEEEE);

  // Borders & Rules (1px)
  static const Color border = Color(0xFFE6E6E6);
  static const Color rule = Color(0xFFF0F0F0);
  static const Color controlBorder = Color(0xFFD4D4D4);
  static const Color gridLine = Color(0xFFE5E5E5);

  // Text (semua >= 4.5:1 pada white dan #F8F8F8)
  static const Color textPrimary = Color(0xFF0A0A0A);
  static const Color textSecondary = Color(0xFF5F6368);
  static const Color textFaint = Color(0xFF6B6B6B);

  // Actions & Data Hue
  static const Color primary = Color(0xFF141414); // near-black primary button
  static const Color primaryLight = Color(0xFFEEEEEE);
  static const Color primaryDark = Color(0xFF0A0A0A);
  static const Color dataHue =
      Color(0xFF1D5FBF); // satu hue data utama (#1d5fbf)
  static const Color dataHueTint = Color(0xFFEAF1FB);

  // Semantic Status (pale pill + dark ink >= 4.5:1)
  static const Color positive = Color(0xFF247B50);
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

  static const Color neutralDeviation = Color(0xFF5F6368);
  static const Color neutralDeviationBg = Color(0xFFEEEEEE);

  // Typography (Geist)
  static const String fontFamily = 'Geist';
  static const double fsTitle = 24.0;
  static const double fsKpi = 28.0;
  static const double fsSection = 16.0;
  static const double fsBody = 14.0;
  static const double fsSmall = 12.0;
  static const double fsMin = 11.0;

  // Spacing (4px base)
  static const double spaceXs = 4.0;
  static const double spaceSm = 8.0;
  static const double spaceMd = 12.0;
  static const double spaceLg = 16.0;
  static const double spaceXl = 24.0;

  // Radius (tight bimodal: 8 / 6 / 4)
  static const double radiusSm = 4.0;
  static const double radiusControl = 6.0;
  static const double radiusMd = 8.0;
  static const double radiusLg = 8.0;

  // Touch & Control Heights
  static const double controlHeight = 38.0;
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
