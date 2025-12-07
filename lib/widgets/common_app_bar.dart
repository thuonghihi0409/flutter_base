import 'package:demo/core/style/app_colors_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool automaticallyImplyLeading;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? elevation;
  final VoidCallback? onBackPressed;
  final bool centerTitle;
  final Widget? flexibleSpace;
  final String? subtitle;
  final Widget? trailingWidget;

  const CommonAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
    this.automaticallyImplyLeading = true,
    this.backgroundColor,
    this.foregroundColor,
    this.elevation,
    this.onBackPressed,
    this.centerTitle = true,
    this.flexibleSpace,
    this.subtitle,
    this.trailingWidget,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.appColors;

    return AppBar(
      title: subtitle != null
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: centerTitle
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: foregroundColor ?? colors.onSurface,
                  ),
                ),
                Text(
                  subtitle!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: (foregroundColor ?? colors.onSurface).withOpacity(
                      0.7,
                    ),
                  ),
                ),
              ],
            )
          : Text(
              title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: foregroundColor ?? colors.onSurface,
              ),
            ),
      leading:
          leading ??
          (automaticallyImplyLeading ? _buildLeadingButton(context) : null),
      actions: trailingWidget != null ? [trailingWidget!] : actions,
      backgroundColor: backgroundColor ?? colors.background,
      foregroundColor: foregroundColor ?? colors.onSurface,
      elevation: elevation ?? 0,
      centerTitle: centerTitle,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      iconTheme: IconThemeData(color: colors.onSurface),
      flexibleSpace: flexibleSpace,
    );
  }

  Widget _buildLeadingButton(BuildContext context) {
    final colors = context.appColors;
    return IconButton(
      onPressed: onBackPressed ?? () => context.pop(),
      icon: Icon(Icons.arrow_back_ios, color: colors.onSurface, size: 20.w),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (subtitle != null ? 20 : 0));
}
