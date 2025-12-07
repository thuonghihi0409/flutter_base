import 'package:flutter/material.dart';

import '../services/theme_service.dart';

class ThemeProvider extends ChangeNotifier {
  final ThemeService _themeService;

  ThemeProvider({ThemeService? themeService})
      : _themeService = themeService ?? ThemeService();

  AppThemeColor get currentTheme => _themeService.currentTheme;
  BrightnessMode get brightnessMode => _themeService.brightnessMode;
  Brightness get brightness => _themeService.brightness;
  bool get isDarkMode => _themeService.isDarkMode;
  bool get isLightMode => _themeService.isLightMode;
  
  Color get primaryColor => _themeService.primaryColor;
  Color get primaryLightColor => _themeService.primaryLightColor;
  Color get primaryDarkColor => _themeService.primaryDarkColor;
  String get themeName => _themeService.themeName;
  List<AppThemeColor> get availableThemes => _themeService.availableThemes;
  LinearGradient get primaryGradient => _themeService.primaryGradient;
  Color get shadowColor => _themeService.shadowColor;

  // Khởi tạo theme
  Future<void> initializeTheme() async {
    await _themeService.initializeTheme();
    _themeService.addListener(_onThemeChanged);
  }

  // Thay đổi theme color
  Future<void> setTheme(AppThemeColor theme) async {
    await _themeService.setTheme(theme);
  }

  // Thay đổi brightness mode
  Future<void> setBrightnessMode(BrightnessMode mode) async {
    await _themeService.setBrightnessMode(mode);
  }
  
  // Toggle brightness
  Future<void> toggleBrightness() async {
    await _themeService.toggleBrightness();
  }

  // Lắng nghe thay đổi theme
  void _onThemeChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    _themeService.removeListener(_onThemeChanged);
    super.dispose();
  }
}
