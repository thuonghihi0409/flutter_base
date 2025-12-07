import 'package:flutter/material.dart';

import '../../../../core/style/app_colors_extension.dart';
import '../../../../core/style/app_text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../widgets/common_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      children: [
        PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: CommonAppBar(
            title: AppLocalizations.of(context)!.profileTab,
            automaticallyImplyLeading: false,
          ),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: colors.background),
            child: SafeArea(
              child: Center(
                child: Text(
                  AppLocalizations.of(context)!.profileTab,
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
