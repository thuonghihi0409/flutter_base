import 'package:demo/widgets/language_selector.dart';
import 'package:flutter/material.dart';

import '../../../../core/style/app_colors_extension.dart';
import '../../../../core/style/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/common_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      children: [
        PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: CommonAppBar(
            automaticallyImplyLeading: false,
            title: "",
            actions: [ThemeToggleButton(), LanguageSelector()],
          ),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: colors.background),
            child: SafeArea(
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!.homeTab,
                  style: AppTextStyles.headlineMedium.copyWith(
                    color: colors.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
