import 'package:flutter/material.dart';

import '../style/app_theme_data.dart';
import '../services/theme_service.dart';

class AppTheme {
  final ThemeService themeService;

  AppTheme(this.themeService);

  AppThemeData get themeData => AppThemeData(themeService);

  ThemeData get light => themeData.lightTheme;
  ThemeData get dark => themeData.darkTheme;
}
