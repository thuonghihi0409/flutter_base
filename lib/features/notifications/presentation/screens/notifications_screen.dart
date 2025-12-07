import 'package:demo/l10n/app_localizations.dart';
import 'package:demo/widgets/language_selector.dart';
import 'package:flutter/material.dart';

import '../../../../core/style/app_colors_extension.dart';
import '../../../../core/style/app_text_styles.dart';
import '../../../../widgets/common_widget.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      children: [
        PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: CommonAppBar(
            automaticallyImplyLeading: false,
            title: AppLocalizations.of(context)!.notificationsTitle,
          ),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: colors.background),
            child: SafeArea(
              child: Center(
                child: Text(
                  'Notifications',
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
