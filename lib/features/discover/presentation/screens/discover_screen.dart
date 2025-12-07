import 'package:flutter/material.dart';

import '../../../../core/style/app_colors_extension.dart';
import '../../../../core/style/app_text_styles.dart';
import '../../../../widgets/common_widget.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      children: [
        const PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: CommonAppBar(
            title: 'Discover',
            automaticallyImplyLeading: false,
          ),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: colors.background),
            child: SafeArea(
              child: Center(
                child: Text(
                  'Discover',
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
