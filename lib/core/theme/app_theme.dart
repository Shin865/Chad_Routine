import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_tokens.dart';

class AppTheme {
  AppTheme._();

  static const TextStyle tabularNumberStyle = TextStyle(
    fontFamily: AppTokens.fontFamily,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  static ThemeData get light {
    const colorScheme = ColorScheme.light(
      primary: AppTokens.primary,
      onPrimary: AppTokens.surface,
      secondary: AppTokens.dataHue,
      onSecondary: AppTokens.surface,
      surface: AppTokens.surface,
      onSurface: AppTokens.textPrimary,
      error: AppTokens.negative,
      onError: AppTokens.surface,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTokens.fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppTokens.ground,
      extensions: const [AppColorsExtension.light],
      appBarTheme: const AppBarTheme(
        backgroundColor: AppTokens.ground,
        foregroundColor: AppTokens.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: AppTokens.ground,
          statusBarIconBrightness: Brightness.dark,
          systemNavigationBarColor: AppTokens.surface,
          systemNavigationBarIconBrightness: Brightness.dark,
        ),
        titleTextStyle: TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsTitle,
          fontWeight: FontWeight.w600,
          color: AppTokens.textPrimary,
        ),
      ),
      cardTheme: CardTheme(
        color: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          side: const BorderSide(color: AppTokens.border, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: const DividerThemeData(
        color: AppTokens.rule,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppTokens.surface,
        isDense: true,
        hintStyle: const TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsBody,
          color: AppTokens.textFaint,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          borderSide:
              const BorderSide(color: AppTokens.controlBorder, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          borderSide:
              const BorderSide(color: AppTokens.controlBorder, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          borderSide: const BorderSide(color: AppTokens.primary, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppTokens.primary,
          foregroundColor: AppTokens.surface,
          minimumSize: const Size(AppTokens.minTouchTarget, 44),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          ),
          textStyle: const TextStyle(
            fontFamily: AppTokens.fontFamily,
            fontSize: AppTokens.fsBody,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppTokens.textPrimary,
          backgroundColor: AppTokens.surface,
          minimumSize: const Size(AppTokens.minTouchTarget, 44),
          side: const BorderSide(color: AppTokens.controlBorder, width: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          ),
          textStyle: const TextStyle(
            fontFamily: AppTokens.fontFamily,
            fontSize: AppTokens.fsBody,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppTokens.textPrimary,
          minimumSize: const Size(44, 44),
          textStyle: const TextStyle(
            fontFamily: AppTokens.fontFamily,
            fontSize: AppTokens.fsBody,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppTokens.surface,
        selectedColor: AppTokens.raised,
        side: const BorderSide(color: AppTokens.controlBorder, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        ),
        labelStyle: const TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsSmall,
          color: AppTokens.textPrimary,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        indicatorColor: AppTokens.activeNavPill,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 18,
            color: selected ? AppTokens.textPrimary : AppTokens.textSecondary,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: AppTokens.fontFamily,
            fontSize: AppTokens.fsSmall,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? AppTokens.textPrimary : AppTokens.textSecondary,
          );
        }),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      tabBarTheme: const TabBarTheme(
        labelColor: AppTokens.textPrimary,
        unselectedLabelColor: AppTokens.textSecondary,
        indicatorColor: AppTokens.primary,
        dividerColor: AppTokens.border,
      ),
    );
  }
}
