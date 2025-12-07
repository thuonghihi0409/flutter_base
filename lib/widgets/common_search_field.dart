import 'package:demo/core/style/app_colors_extension.dart';
import 'package:demo/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class CommonSearchField extends StatelessWidget {
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final EdgeInsetsGeometry? contentPadding;
  final double? height;
  final bool enabled;

  const CommonSearchField({
    super.key,
    this.hintText,
    this.onChanged,
    this.controller,
    this.contentPadding,
    this.height = 45,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return SizedBox(
      height: height,
      child: TextField(
        controller: controller,
        enabled: enabled,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText ?? AppLocalizations.of(context)!.searchHint,
          hintStyle: TextStyle(color: colors.textTertiary, fontSize: 14),
          border: InputBorder.none,
          filled: true,
          fillColor: colors.surfaceVariant,
          contentPadding:
              contentPadding ??
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          prefixIcon: Icon(Icons.search, color: colors.onSurface, size: 20),
        ),
        style: TextStyle(color: colors.onSurface),
      ),
    );
  }
}
