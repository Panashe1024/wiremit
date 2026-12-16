import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';
import '../constants/app_typography.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: AppTypography.fontFamily,
      scaffoldBackgroundColor: AppColors.lightBackground,

      colorScheme: const ColorScheme.light(
        primary: AppColors.lightPrimary,
        onPrimary: AppColors.white,
        secondary: AppColors.vibrantOrange,
        onSecondary: AppColors.black,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightTextPrimary,
        onSurfaceVariant: AppColors.lightTextSecondary,
        outline: AppColors.lightBorder,
        error: AppColors.lightError,
      ),

      textTheme: _textTheme(
        AppColors.lightTextPrimary,
        AppColors.lightTextSecondary,
      ),

      iconTheme: const IconThemeData(
        color: AppColors.lightTextPrimary,
        size: AppDimensions.iconSize,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: AppTypography.fontFamily,
      scaffoldBackgroundColor: AppColors.darkBackground,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkPrimary,
        onPrimary: AppColors.darkBackground,
        secondary: AppColors.vibrantOrange,
        onSecondary: AppColors.black,
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkTextPrimary,
        onSurfaceVariant: AppColors.darkTextSecondary,
        outline: AppColors.darkBorder,
        error: AppColors.darkError,
      ),

      textTheme: _textTheme(
        AppColors.darkTextPrimary,
        AppColors.darkTextSecondary,
      ),

      iconTheme: const IconThemeData(
        color: AppColors.darkTextPrimary,
        size: AppDimensions.iconSize,
      ),
    );
  }

  static TextTheme _textTheme(
    Color primary,
    Color secondary,
  ) {
    return TextTheme(
      displayLarge: AppTypography.display.copyWith(
        color: primary,
      ),
      titleLarge: AppTypography.title.copyWith(
        color: primary,
      ),
      titleMedium: AppTypography.heading.copyWith(
        color: primary,
      ),
      bodyMedium: AppTypography.body.copyWith(
        color: primary,
      ),
      bodySmall: AppTypography.caption.copyWith(
        color: secondary,
      ),
      labelLarge: AppTypography.button.copyWith(
        color: primary,
      ),
    );
  }
}