import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../core/style/app_colors_extension.dart';
import '../core/style/app_text_styles.dart';
import '../l10n/app_localizations.dart';

class CommonBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTap;
  final VoidCallback? onCenterButtonTap;

  const CommonBottomNavigationBar({
    super.key,
    required this.currentIndex,
    this.onTap,
    this.onCenterButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          // boxShadow: [
          //   BoxShadow(
          //     color: colors.shadow,
          //     blurRadius: 20,
          //     offset: const Offset(0, -4),
          //     spreadRadius: 0,
          //   ),
          // ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border(
                top: BorderSide(
                  color: colors.border.withOpacity(0.5),
                  width: 0.5,
                ),
              ),
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                height: 70.h,
                child: Row(
                  children: [
                    // Home Button (Index 0)
                    Expanded(
                      child: _NavItem(
                        icon: Icons.home_outlined,
                        label: AppLocalizations.of(context)!.homeTab,
                        isSelected: currentIndex == 0,
                        onTap: () => _handleTap(context, 0),
                      ),
                    ),

                    // Discover Button (Index 1)
                    Expanded(
                      child: _NavItem(
                        icon: Icons.explore_outlined,
                        label: 'Discover',
                        isSelected: currentIndex == 1,
                        onTap: () => _handleTap(context, 1),
                      ),
                    ),

                    // Notifications Button (Index 2)
                    Expanded(
                      child: _NavItem(
                        icon: Icons.notifications_outlined,
                        label: 'Notifications',
                        isSelected: currentIndex == 2,
                        onTap: () => _handleTap(context, 2),
                      ),
                    ),

                    // Profile Button (Index 3)
                    Expanded(
                      child: _NavItem(
                        icon: Icons.person_outline,
                        label: AppLocalizations.of(context)!.profileTab,
                        isSelected: currentIndex == 3,
                        onTap: () => _handleTap(context, 3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleTap(BuildContext context, int index) {
    if (onTap != null) {
      onTap!(index);
    } else {
      switch (index) {
        case 0:
          // Home
          context.go('/home');
          break;
        case 1:
          // Discover
          context.go('/discover');
          break;
        case 2:
          // Notifications
          context.go('/notifications');
          break;
        case 3:
          // Profile
          context.go('/profile');
          break;
      }
    }
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(5.w),
              decoration: BoxDecoration(
                color: isSelected
                    ? colors.primary.withOpacity(0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                icon,
                size: 24.sp,
                color: isSelected ? colors.primary : colors.textTertiary,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                fontSize: 11.sp,
                color: isSelected ? colors.primary : colors.textTertiary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
