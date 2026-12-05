import 'package:flutter/material.dart';
import 'package:road_safety_app/theme/app_colors.dart';
import 'package:road_safety_app/theme/app_text_styles.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.secondary,
      secondary: AppColors.secondary,
      onSecondary: AppColors.white,
      error: AppColors.accentRed,
      onError: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.darkInk,
      outline: AppColors.borderMedium,
      surfaceContainerHighest: AppColors.communitySurface,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTextStyles.fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.scaffoldLight,
      textTheme: _buildTextTheme(AppColors.darkInk, AppColors.mutedSlate),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.darkInk,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      dividerColor: AppColors.dividerLight,
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        side: const BorderSide(color: AppColors.nearBlack, width: 1.4),
        checkColor: const WidgetStatePropertyAll(AppColors.nearBlack),
        fillColor: const WidgetStatePropertyAll(AppColors.white),
      ),
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primary,
      onPrimary: AppColors.secondary,
      secondary: AppColors.accentYellow,
      onSecondary: AppColors.secondary,
      error: AppColors.accentRed,
      onError: AppColors.white,
      surface: AppColors.cardDark,
      onSurface: AppColors.white,
      outline: AppColors.borderDark,
      surfaceContainerHighest: AppColors.scaffoldDark,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: AppTextStyles.fontFamily,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.scaffoldDark,
      textTheme: _buildTextTheme(AppColors.white, AppColors.mutedLightText),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.cardDark,
        foregroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      dividerColor: AppColors.borderDark,
      checkboxTheme: CheckboxThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        side: const BorderSide(color: AppColors.white, width: 1.4),
        checkColor: const WidgetStatePropertyAll(AppColors.primary),
        fillColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
    );
  }

  static TextTheme _buildTextTheme(Color primaryText, Color secondaryText) {
    return TextTheme(
      displayLarge: AppTextStyles.brandHero.copyWith(color: primaryText),
      headlineLarge: AppTextStyles.pageTitle.copyWith(color: primaryText),
      headlineMedium: AppTextStyles.screenHeader,
      titleLarge: AppTextStyles.sectionTitle.copyWith(color: primaryText),
      titleMedium: AppTextStyles.cardTitle.copyWith(color: primaryText),
      bodyLarge: AppTextStyles.bodyMedium.copyWith(color: primaryText),
      bodyMedium: AppTextStyles.bodyRegular.copyWith(color: primaryText),
      bodySmall: AppTextStyles.bodySmall.copyWith(color: secondaryText),
      labelLarge: AppTextStyles.buttonText,
      labelSmall: AppTextStyles.caption.copyWith(color: secondaryText),
    ).apply(fontFamilyFallback: AppTextStyles.fontFamilyFallback);
  }
}
