import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'app_spacing.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppLightColors.scaffoldBg,
        colorScheme: const ColorScheme.light(
          primary: AppLightColors.water,
          secondary: AppLightColors.earth,
          surface: AppLightColors.cardBg,
          error: AppLightColors.error,
          onPrimary: AppLightColors.textOnAccent,
          onSecondary: AppLightColors.textOnAccent,
          onSurface: AppLightColors.textPrimary,
          onError: AppLightColors.textOnAccent,
        ),
        textTheme: AppTypography.textTheme,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppLightColors.scaffoldBg,
          foregroundColor: AppLightColors.textPrimary,
          elevation: 0,
          scrolledUnderElevation: 0.5,
          centerTitle: false,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppLightColors.textPrimary,
          ),
        ),
        cardTheme: CardThemeData(
          color: AppLightColors.cardBg,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.cardBorderRadius),
          ),
          margin: EdgeInsets.zero,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppLightColors.bottomNavBg,
          selectedItemColor: AppLightColors.water,
          unselectedItemColor: AppLightColors.textTertiary,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedLabelStyle: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: TextStyle(fontSize: 11),
        ),
        dividerColor: AppLightColors.divider,
        tabBarTheme: const TabBarThemeData(
          labelColor: AppLightColors.water,
          unselectedLabelColor: AppLightColors.textTertiary,
          indicatorColor: AppLightColors.water,
          dividerColor: Colors.transparent,
          labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          unselectedLabelStyle: TextStyle(fontSize: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppLightColors.water,
            foregroundColor: AppLightColors.textOnAccent,
            elevation: 0,
            minimumSize: const Size(double.infinity, AppSpacing.buttonHeight),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppLightColors.cardBgAlt,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppLightColors.divider),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppLightColors.divider),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppLightColors.water, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppLightColors.error),
          ),
          labelStyle: const TextStyle(color: AppLightColors.textSecondary),
          hintStyle: const TextStyle(color: AppLightColors.textTertiary),
        ),
      );

  static ThemeData dark() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppDarkColors.scaffoldBg,
        colorScheme: const ColorScheme.dark(
          primary: AppDarkColors.water,
          secondary: AppDarkColors.earth,
          surface: AppDarkColors.cardBg,
          error: AppDarkColors.error,
          onPrimary: AppDarkColors.textOnAccent,
          onSecondary: AppDarkColors.textOnAccent,
          onSurface: AppDarkColors.textPrimary,
          onError: AppDarkColors.textPrimary,
        ),
        textTheme: AppTypography.textTheme.apply(
          bodyColor: AppDarkColors.textPrimary,
          displayColor: AppDarkColors.textPrimary,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppDarkColors.scaffoldBg,
          foregroundColor: AppDarkColors.textPrimary,
          elevation: 0,
          scrolledUnderElevation: 0.5,
          centerTitle: false,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppDarkColors.textPrimary,
          ),
        ),
        cardTheme: CardThemeData(
          color: AppDarkColors.cardBg,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.cardBorderRadius),
          ),
          margin: EdgeInsets.zero,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppDarkColors.bottomNavBg,
          selectedItemColor: AppDarkColors.water,
          unselectedItemColor: AppDarkColors.textTertiary,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedLabelStyle: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: TextStyle(fontSize: 11),
        ),
        dividerColor: AppDarkColors.divider,
        tabBarTheme: const TabBarThemeData(
          labelColor: AppDarkColors.water,
          unselectedLabelColor: AppDarkColors.textTertiary,
          indicatorColor: AppDarkColors.water,
          dividerColor: Colors.transparent,
          labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          unselectedLabelStyle: TextStyle(fontSize: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppDarkColors.water,
            foregroundColor: AppDarkColors.textOnAccent,
            elevation: 0,
            minimumSize: const Size(double.infinity, AppSpacing.buttonHeight),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppDarkColors.cardBgAlt,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppDarkColors.divider),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppDarkColors.divider),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
                const BorderSide(color: AppDarkColors.water, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppDarkColors.error),
          ),
          labelStyle: const TextStyle(color: AppDarkColors.textSecondary),
          hintStyle: const TextStyle(color: AppDarkColors.textTertiary),
        ),
      );
}
