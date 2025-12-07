import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../widgets/common_widget.dart';

class MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: navigationShell,
      bottomNavigationBar: RepaintBoundary(
        child: CommonBottomNavigationBar(
          key: const ValueKey('main_bottom_nav'),
          currentIndex: navigationShell.currentIndex,
          onTap: (index) {
            navigationShell.goBranch(
              index,
              // If the user is already on that branch, pop to the first route
              // of that branch
              initialLocation: index == navigationShell.currentIndex,
            );
          },
        ),
      ),
    );
  }
}
