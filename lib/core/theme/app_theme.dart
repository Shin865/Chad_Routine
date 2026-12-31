import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_tokens.dart';

class AppTheme {
  AppTheme._();

  static const TextStyle tabularNumberStyle = TextStyle(
    fontFamily: AppTokens.fontFamily,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  /// Satu-satunya tema aplikasi: GELAP NETRAL (`true-black-flat` + data hue lime).
  static ThemeData get dark {
    const colorScheme = ColorScheme.dark(
      primary: AppTokens.primary,
      onPrimary: AppTokens.primaryInk,
      secondary: AppTokens.activeNavPill,
      onSecondary: AppTokens.textPrimary,
      surface: AppTokens.surface,
      onSurface: AppTokens.textPrimary,
      error: AppTokens.negative,
      onError: AppTokens.primaryInk,
      outline: AppTokens.border,
      surfaceTint: Colors.transparent,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: AppTokens.fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppTokens.ground,
      canvasColor: AppTokens.ground,
      dividerColor: AppTokens.border,
      splashColor: AppTokens.textPrimary.withAlpha(20),
      highlightColor: AppTokens.textPrimary.withAlpha(10),
      extensions: const [AppColorsExtension.dark],
      textTheme: const TextTheme(
        titleLarge: TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsTitle,
          fontWeight: FontWeight.w600,
          color: AppTokens.textPrimary,
        ),
        titleMedium: TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsSection,
          fontWeight: FontWeight.w600,
          color: AppTokens.textPrimary,
        ),
        bodyMedium: TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsBody,
          color: AppTokens.textPrimary,
          height: 1.4,
        ),
        bodySmall: TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsSmall,
          color: AppTokens.textSecondary,
        ),
        labelSmall: TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsMin,
          color: AppTokens.textFaint,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppTokens.ground,
        foregroundColor: AppTokens.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
          systemNavigationBarColor: AppTokens.ground,
          systemNavigationBarIconBrightness: Brightness.light,
          systemNavigationBarDividerColor: Colors.transparent,
        ),
        titleTextStyle: TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppTokens.textPrimary,
        ),
      ),
      cardTheme: CardTheme(
        color: AppTokens.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusMd),
          side: const BorderSide(color: AppTokens.border, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppTokens.border,
        thickness: 1,
        space: 1,
      ),
      dialogTheme: DialogTheme(
        backgroundColor: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusLg),
          side: const BorderSide(color: AppTokens.border, width: 1),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppTokens.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        showDragHandle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppTokens.radiusLg),
          ),
          side: BorderSide(color: AppTokens.border, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppTokens.ground,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 64,
        indicatorColor: AppTokens.activeNavPill,
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
        ),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: AppTokens.fontFamily,
            fontSize: AppTokens.fsSmall,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? AppTokens.textPrimary : AppTokens.textSecondary,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 22,
            color: selected ? AppTokens.textPrimary : AppTokens.textSecondary,
          );
        }),
      ),
      tabBarTheme: const TabBarTheme(
        labelColor: AppTokens.textPrimary,
        unselectedLabelColor: AppTokens.textSecondary,
        indicatorColor: AppTokens.textPrimary,
        dividerColor: AppTokens.border,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppTokens.surface,
        selectedColor: AppTokens.activeNavPill,
        disabledColor: AppTokens.ground,
        surfaceTintColor: Colors.transparent,
        side: const BorderSide(color: AppTokens.border, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        ),
        labelStyle: const TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsSmall,
          color: AppTokens.textPrimary,
        ),
        secondaryLabelStyle: const TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsSmall,
          fontWeight: FontWeight.w600,
          color: AppTokens.textPrimary,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppTokens.primary,
          foregroundColor: AppTokens.primaryInk,
          elevation: 0,
          minimumSize: const Size(0, AppTokens.controlHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          ),
          textStyle: const TextStyle(
            fontFamily: AppTokens.fontFamily,
            fontSize: AppTokens.fsBody,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppTokens.textPrimary,
          side: const BorderSide(color: AppTokens.controlBorder, width: 1),
          elevation: 0,
          minimumSize: const Size(0, AppTokens.controlHeight),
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
          textStyle: const TextStyle(
            fontFamily: AppTokens.fontFamily,
            fontSize: AppTokens.fsBody,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppTokens.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
        hintStyle: const TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsBody,
          color: AppTokens.textFaint,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          borderSide: const BorderSide(color: AppTokens.border, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          borderSide: const BorderSide(color: AppTokens.border, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          borderSide:
              const BorderSide(color: AppTokens.textPrimary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          borderSide: const BorderSide(color: AppTokens.negative, width: 1),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppTokens.raised,
        contentTextStyle: const TextStyle(
          fontFamily: AppTokens.fontFamily,
          fontSize: AppTokens.fsBody,
          color: AppTokens.textPrimary,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTokens.radiusControl),
          side: const BorderSide(color: AppTokens.border),
        ),
        behavior: SnackBarBehavior.floating,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppTokens.dataHue,
        linearTrackColor: AppTokens.rule,
      ),
    );
  }
}
