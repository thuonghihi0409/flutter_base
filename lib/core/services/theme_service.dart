import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppThemeColor {
  blue, // Màu xanh mặc định (primary hiện tại)
  red, // Màu đỏ
  yellow, // Màu vàng
  pink, // Màu hồng
  purple, // Màu tím
}

enum BrightnessMode {
  light,
  dark,
  system,
}

class ThemeService extends ChangeNotifier {
  static const String _themeColorKey = 'app_theme_color';
  static const String _brightnessKey = 'app_brightness_mode';
  
  AppThemeColor _currentTheme = AppThemeColor.blue;
  BrightnessMode _brightnessMode = BrightnessMode.dark;

  AppThemeColor get currentTheme => _currentTheme;
  BrightnessMode get brightnessMode => _brightnessMode;
  
  Brightness get brightness {
    switch (_brightnessMode) {
      case BrightnessMode.light:
        return Brightness.light;
      case BrightnessMode.dark:
        return Brightness.dark;
      case BrightnessMode.system:
        // Will be handled by system
        return Brightness.dark; // Default
    }
  }

  bool get isDarkMode => brightness == Brightness.dark;
  bool get isLightMode => brightness == Brightness.light;

  // Định nghĩa các màu sắc chính cho từng theme
  static const Map<AppThemeColor, Color> _primaryColors = {
    AppThemeColor.blue: Color(0xFF5176C0), // Xanh (màu hiện tại)
    AppThemeColor.red: Color(0xFFE53E3E), // Đỏ
    AppThemeColor.yellow: Color(0xFFD69E2E), // Vàng
    AppThemeColor.pink: Color(0xFFED64A6), // Hồng
    AppThemeColor.purple: Color(0xFF805AD5), // Tím
  };

  // Định nghĩa các màu sắc phụ cho từng theme
  static const Map<AppThemeColor, Color> _primaryLightColors = {
    AppThemeColor.blue: Color(0xFF7292CF), // Xanh nhạt
    AppThemeColor.red: Color(0xFFFC8181), // Đỏ nhạt
    AppThemeColor.yellow: Color(0xFFF6E05E), // Vàng nhạt
    AppThemeColor.pink: Color(0xFFF687B3), // Hồng nhạt
    AppThemeColor.purple: Color(0xFF9F7AEA), // Tím nhạt
  };

  static const Map<AppThemeColor, Color> _primaryDarkColors = {
    AppThemeColor.blue: Color(0xFF2855AE), // Xanh đậm
    AppThemeColor.red: Color(0xFFC53030), // Đỏ đậm
    AppThemeColor.yellow: Color(0xFFB7791F), // Vàng đậm
    AppThemeColor.pink: Color(0xFFD53F8C), // Hồng đậm
    AppThemeColor.purple: Color(0xFF553C9A), // Tím đậm
  };

  static const Map<AppThemeColor, String> _themeNames = {
    AppThemeColor.blue: 'Xanh',
    AppThemeColor.red: 'Đỏ',
    AppThemeColor.yellow: 'Vàng',
    AppThemeColor.pink: 'Hồng',
    AppThemeColor.purple: 'Tím',
  };

  Color get primaryColor => _primaryColors[_currentTheme]!;
  Color get primaryLightColor => _primaryLightColors[_currentTheme]!;
  Color get primaryDarkColor => _primaryDarkColors[_currentTheme]!;
  String get themeName => _themeNames[_currentTheme]!;

  // Lấy danh sách tất cả theme colors
  List<AppThemeColor> get availableThemes => AppThemeColor.values;

  // Khởi tạo theme từ SharedPreferences
  Future<void> initializeTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_themeColorKey) ?? AppThemeColor.blue.index;
    _currentTheme = AppThemeColor.values[themeIndex];
    
    final brightnessIndex = prefs.getInt(_brightnessKey) ?? BrightnessMode.dark.index;
    _brightnessMode = BrightnessMode.values[brightnessIndex];
    
    notifyListeners();
  }

  // Thay đổi theme color
  Future<void> setTheme(AppThemeColor theme) async {
    if (_currentTheme != theme) {
      _currentTheme = theme;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_themeColorKey, theme.index);
      notifyListeners();
    }
  }

  // Thay đổi brightness mode
  Future<void> setBrightnessMode(BrightnessMode mode) async {
    if (_brightnessMode != mode) {
      _brightnessMode = mode;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_brightnessKey, mode.index);
      notifyListeners();
    }
  }
  
  // Toggle giữa light và dark
  Future<void> toggleBrightness() async {
    if (_brightnessMode == BrightnessMode.system) {
      await setBrightnessMode(BrightnessMode.dark);
    } else if (_brightnessMode == BrightnessMode.dark) {
      await setBrightnessMode(BrightnessMode.light);
    } else {
      await setBrightnessMode(BrightnessMode.dark);
    }
  }

  // Tạo gradient cho theme hiện tại
  LinearGradient get primaryGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryDarkColor, primaryLightColor],
  );

  // Tạo shadow color cho theme hiện tại
  Color get shadowColor => primaryColor.withOpacity(0.2);

  // Static method để lấy màu cho một theme cụ thể
  static Color getPrimaryColorForTheme(AppThemeColor theme) {
    return _primaryColors[theme]!;
  }
}
