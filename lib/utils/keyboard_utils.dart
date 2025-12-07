import 'package:flutter/material.dart';

import '../widgets/custom_toast.dart';

/// Utility class for keyboard and popup management
class KeyboardUtils {
  /// Dismiss keyboard by unfocusing the current focus node
  static void dismissKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  /// Dismiss keyboard and close all popups
  static void dismissAll(BuildContext context) {
    // Dismiss keyboard
    FocusScope.of(context).unfocus();

    // Close any open bottom sheets
    if (Scaffold.of(context).isDrawerOpen) {
      Navigator.of(context).pop();
    }

    if (Scaffold.of(context).isEndDrawerOpen) {
      Navigator.of(context).pop();
    }
  }

  /// Check if keyboard is currently visible
  static bool isKeyboardVisible(BuildContext context) {
    return MediaQuery.of(context).viewInsets.bottom > 0;
  }

  /// Get keyboard height
  static double getKeyboardHeight(BuildContext context) {
    return MediaQuery.of(context).viewInsets.bottom;
  }

  /// Hide keyboard and show a toast message
  static void hideKeyboardAndShowSnackBar(
    BuildContext context,
    String message, {
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 2),
  }) {
    dismissKeyboard(context);
    var toastType = ToastType.warning;
    if (backgroundColor != null) {
      if (backgroundColor.computeLuminance() > 0.5) {
        toastType = ToastType.success;
      } else {
        toastType = ToastType.error;
      }
    }
    CustomToast.show(
      context,
      message: message,
      type: toastType,
      duration: duration,
    );
  }
}

/// Extension for easy keyboard dismissal
extension KeyboardDismissExtension on BuildContext {
  /// Dismiss keyboard
  void dismissKeyboard() {
    KeyboardUtils.dismissKeyboard(this);
  }

  /// Dismiss keyboard and all popups
  void dismissAll() {
    KeyboardUtils.dismissAll(this);
  }

  /// Check if keyboard is visible
  bool get isKeyboardVisible => KeyboardUtils.isKeyboardVisible(this);

  /// Get keyboard height
  double get keyboardHeight => KeyboardUtils.getKeyboardHeight(this);
}
