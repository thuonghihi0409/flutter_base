import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/providers/theme_provider.dart';
import '../core/services/theme_service.dart';

class ThemeSelector extends StatelessWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return PopupMenuButton<BrightnessMode>(
          icon: Icon(
            themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            color: Theme.of(context).colorScheme.onSurface,
          ),
          onSelected: (BrightnessMode mode) {
            themeProvider.setBrightnessMode(mode);
          },
          itemBuilder: (BuildContext context) => [
            PopupMenuItem<BrightnessMode>(
              value: BrightnessMode.light,
              child: Row(
                children: [
                  Icon(
                    Icons.light_mode,
                    size: 30,
                    color: themeProvider.brightnessMode == BrightnessMode.light
                        ? Theme.of(context).colorScheme.primary
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Text('Sáng'),
                ],
              ),
            ),
            PopupMenuItem<BrightnessMode>(
              value: BrightnessMode.dark,
              child: Row(
                children: [
                  Icon(
                    Icons.dark_mode,
                    size: 20,
                    color: themeProvider.brightnessMode == BrightnessMode.dark
                        ? Theme.of(context).colorScheme.primary
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Text('Tối'),
                ],
              ),
            ),
            PopupMenuItem<BrightnessMode>(
              value: BrightnessMode.system,
              child: Row(
                children: [
                  Icon(
                    Icons.brightness_auto,
                    size: 20,
                    color: themeProvider.brightnessMode == BrightnessMode.system
                        ? Theme.of(context).colorScheme.primary
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Text('Theo hệ thống'),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Simple toggle button for theme switching
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return IconButton(
          icon: Icon(
            themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
          ),
          onPressed: () {
            themeProvider.toggleBrightness();
          },
          tooltip: themeProvider.isDarkMode
              ? 'Chuyển sang chế độ sáng'
              : 'Chuyển sang chế độ tối',
        );
      },
    );
  }
}
