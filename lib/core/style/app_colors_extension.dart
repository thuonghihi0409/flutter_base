import 'package:flutter/material.dart';
import 'app_colors.dart';

extension AppColorsExtension on BuildContext {
  /// Get colors based on current theme brightness
  AppThemeColors get appColors {
    final brightness = Theme.of(this).brightness;
    return AppThemeColors(brightness: brightness);
  }
}

class AppThemeColors {
  final Brightness brightness;

  AppThemeColors({required this.brightness});

  bool get isDark => brightness == Brightness.dark;
  bool get isLight => brightness == Brightness.light;

  // Background colors
  Color get background => isDark ? AppColors.background : AppColors.white;
  Color get surface => isDark ? AppColors.surfaceDark : AppColors.white;
  Color get surfaceDark => AppColors.surfaceDark;
  Color get surfaceVariant =>
      isDark ? AppColors.surfaceVariantDark : AppColors.gray50;

  // Text colors
  Color get onBackground =>
      isDark ? AppColors.onBackground : AppColors.textPrimary;
  Color get onSurface => isDark ? AppColors.onBackground : AppColors.textPrimary;
  Color get textPrimary =>
      isDark ? AppColors.onBackground : AppColors.textPrimary;
  Color get textSecondary =>
      isDark ? AppColors.gray400 : AppColors.textSecondary;
  Color get textTertiary =>
      isDark ? AppColors.gray500 : AppColors.textTertiary;
  Color get textDisabled =>
      isDark ? AppColors.gray600 : AppColors.textDisabled;

  // Border colors
  Color get border => isDark ? AppColors.gray700 : AppColors.gray300;
  Color get borderVariant => isDark ? AppColors.gray600 : AppColors.gray200;
  Color get outline => isDark ? AppColors.gray600 : AppColors.gray300;

  // Input colors
  Color get inputBackground =>
      isDark ? AppColors.white.withOpacity(0.05) : AppColors.gray50;
  Color get inputBorder => isDark ? Colors.transparent : AppColors.gray300;
  Color get inputBorderFocus => AppColors.primary;

  // Card colors
  Color get cardBackground => isDark ? AppColors.surfaceDark : AppColors.white;
  Color get cardBorder =>
      isDark ? AppColors.gray700 : AppColors.gray200;

  // Divider colors
  Color get divider => isDark ? AppColors.gray700 : AppColors.gray200;

  // Shadow colors
  Color get shadow => isDark ? AppColors.shadowDark : AppColors.shadowLight;

  // Keep static colors that don't change with theme
  Color get primary => AppColors.primary;
  Color get primaryLight => AppColors.primaryLight;
  Color get primaryDark => AppColors.primaryDark;
  Color get error => AppColors.error;
  Color get errorLight => AppColors.errorLight;
  Color get errorDark => AppColors.errorDark;
  Color get success => AppColors.success;
  Color get warning => AppColors.warning;
  Color get info => AppColors.info;
  Color get white => AppColors.white;
  Color get black => AppColors.black;
}

