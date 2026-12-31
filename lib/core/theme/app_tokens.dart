import 'package:flutter/material.dart';

/// Token desain terpusat mengikuti APP SHEET `true-black-flat` (seed 1012955843)
/// dengan tata letak referensi gelap-lime, mematuhi taste-skill app-screens.md §9.3:
/// - Tema GELAP NETRAL TUNGGAL (tanpa navy/slate/teal tint).
/// - Permukaan datar (elevation 0), naik nada satu tingkat + border 1 dp.
/// - SATU hue data: lime `#B6F26D` KHUSUS untuk data (cincin, batang terbaru,
///   angka kunci, indikator 'sekarang'). BUKAN untuk tombol utama, chip aktif, atau nav bar.
class AppTokens {
  AppTokens._();

  // Pure neutral dark ground & surfaces
  static const Color ground = Color(0xFF0D0D0D);
  static const Color background = ground;
  static const Color surface = Color(0xFF151515);
  static const Color surfaceVariant = Color(0xFF1E1E1E);
  static const Color raised = Color(0xFF1E1E1E);
  static const Color activeNavPill = Color(0xFF262626);

  // Borders & Rules (1 dp)
  static const Color border = Color(0xFF2A2A2A);
  static const Color rule = Color(0xFF222222);
  static const Color controlBorder = Color(0xFF3A3A3A);
  static const Color gridLine = Color(0xFF242424);

  // Text (semua >= 4.5:1 di atas #0D0D0D & #151515)
  static const Color textPrimary = Color(0xFFF2F2F2);
  static const Color textSecondary = Color(0xFFA8A8A8);
  static const Color textFaint = Color(0xFF949494);

  // Inverted primary button (putih keabuan + teks gelap) & ONE data hue (lime)
  static const Color primary = Color(0xFFF2F2F2);
  static const Color primaryInk = Color(0xFF0D0D0D);
  static const Color primaryLight = Color(0xFF262626);
  static const Color primaryDark = Color(0xFFF2F2F2);
  static const Color dataHue = Color(0xFFB6F26D); // lime KHUSUS data
  static const Color dataHueTint = Color(0xFF1E2912); // pale dark tint utk pill

  // Semantic Status (pale dark pill + high-contrast text >= 4.5:1)
  static const Color positive = Color(0xFFB6F26D);
  static const Color success = positive;
  static const Color successBg = Color(0xFF1E2912);
  static const Color successInk = Color(0xFFB6F26D);

  static const Color negative = Color(0xFFF06A70);
  static const Color danger = negative;
  static const Color dangerBg = Color(0xFF2C1719);
  static const Color dangerInk = Color(0xFFF59AA0);

  static const Color warning = Color(0xFFE5B34B);
  static const Color warningBg = Color(0xFF2A2210);
  static const Color warningBorder = Color(0xFF4A3B18);

  static const Color info = dataHue;
  static const Color infoBg = dataHueTint;

  static const Color neutralDeviation = Color(0xFFA8A8A8);
  static const Color neutralDeviationBg = Color(0xFF242424);

  // Typography (Geist lokal, tabular figures)
  static const String fontFamily = 'Geist';
  static const double fsTitle = 24.0;
  static const double fsKpi = 30.0;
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
  static const double radiusSm = 6.0;
  static const double radiusControl = 10.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;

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

  static const dark = AppColorsExtension(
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
